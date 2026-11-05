local is_remote = #vim.api.nvim_list_uis() == 0
return {
  "nvim-neorg/neorg",
  lazy = false, -- Disable lazy loading as some `lazy.nvim` distributions set `lazy = true` by default
  cond = not is_remote, -- Skip installing/loading this plugin if on remote server
  version = "*", -- Pin Neorg to the latest stable release
  config = true,
  dependencies = {
    "nvim-neorg/tree-sitter-norg",
    "nvim-neorg/tree-sitter-norg-meta",
    { "benlubas/neorg-interim-ls", build = false },
    {
      "3rd/image.nvim",
      opts = {
        backend = "kitty",
        processor = "magick_cli",
        integrations = {},
      },
      config = function(_, opts)
        local image = require("image")
        image.setup(opts)
        -- Insert blank virtual lines under multi-row formulas so they push the text below down
        local rows_ns = vim.api.nvim_create_namespace("norg-latex-rows")
        local function reserve_rows(img, rows)
          local mark
          local render, clear = img.render, img.clear
          img.render = function(self, ...)
            local result = render(self, ...)
            if self.buffer and vim.api.nvim_buf_is_valid(self.buffer) then
              local lines = {}
              for _ = 1, rows - 1 do
                lines[#lines + 1] = { { "" } }
              end
              local is_new = mark == nil
              mark = vim.api.nvim_buf_set_extmark(
                self.buffer,
                rows_ns,
                self.geometry.y,
                0,
                { id = mark, virt_lines = lines }
              )
              -- Lines below just moved; redraw the other formulas so they follow
              if is_new then
                vim.schedule(function()
                  for _, other in ipairs(image.get_images({ buffer = self.buffer })) do
                    if other ~= self then
                      other:render()
                    end
                  end
                end)
              end
            end
            return result
          end
          img.clear = function(self, shallow)
            if not shallow and mark and self.buffer and vim.api.nvim_buf_is_valid(self.buffer) then
              pcall(vim.api.nvim_buf_del_extmark, self.buffer, rows_ns, mark)
              mark = nil
            end
            return clear(self, shallow)
          end
        end
        local from_file = image.from_file
        image.from_file = function(path, o)
          local rows = 1
          if o and o.buffer then
            -- Neorg picks the window after an async delay; correct it if it's wrong
            if o.window and vim.api.nvim_win_is_valid(o.window) and vim.api.nvim_win_get_buf(o.window) ~= o.buffer then
              local win = vim.fn.bufwinid(o.buffer)
              if win ~= -1 then
                o.window = win
              end
            end
            -- Neorg's inline LaTeX: draw on the anchor row, consistent scale, more rows for tall formulas
            if o.inline and not o.with_virtual_padding and vim.bo[o.buffer].filetype == "norg" then
              o.render_offset_top = -1
              local size = require("norg_latex_size")
              path = size.recolor(path, size.context_color(o.buffer, o.y, o.x))
              path = size.pad_to_line(path)
              local _, h = size.png_size(path)
              if h then
                rows = size.rows_for(h)
                o.height = rows
              end
            end
          end
          local img = from_file(path, o)
          if img and rows > 1 then
            reserve_rows(img, rows)
          end
          return img
        end
      end,
    },
  },

  opts = {
    load = {
      ["core.defaults"] = {},
      ["core.concealer"] = {},
      ["core.summary"] = {},
      ["core.completion"] = {
        config = {
          engine = { module_name = "external.lsp-completion" },
        },
        sources = {
          { name = "neorg" },
        },
      },
      ["core.latex.renderer"] = {
        config = {
          render_on_enter = true,
          debounce_ms = 200,
          conceal = true,
          min_length = 1,
        },
      },
      ["core.dirman"] = {
        config = {
          workspaces = {
            notes = "~/notes",
          },
          default_workspace = "notes",
        },
      },
      ["external.interim-ls"] = {
        config = {
          completion_provider = {
            enable = true,
            documentation = true,
          },
        },
      },
    },
  },
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "NeorgStarted",
      callback = function()
        local img_api = require("neorg.core").modules.get_module("core.integrations.image") --[[@as table]]
        if not img_api then
          return
        end
        local original_image_size = img_api.image_size
        img_api.image_size = function(image, limit)
          local term = require("image.utils.term").get_size()
          if not term then
            return original_image_size(image, limit)
          end
          -- Same rows rule as the from_file wrapper, so gaps match what's drawn
          local height = require("norg_latex_size").rows_for(image.image_height)
          local aspect = image.image_width / image.image_height
          local width = math.ceil(height * term.cell_height * aspect / term.cell_width)
          return { width = width, height = height }
        end
      end,
    })
  end,
}
