local is_remote = #vim.api.nvim_list_uis() == 0
local LATEX_DPI = 350 -- dvipng density for the `latex` backend

-- Custom `ratex-render` invocation (the backend actually in use; `dpi` only
-- affects the `latex` fallback). The built-in call hardcodes 10px padding on
-- every side, which wastes a third of each one-row inline image. Afterwards
-- the PNG height is normalized:
--   * inline: pad to one full line (40px font + 1px padding each side) so
--     every formula up to paren height shrinks by the same factor; a lone
--     variable would otherwise show unscaled and far bigger than the rest.
--   * block: pad to just over a multiple of the renderer's 40px reference row.
--     It floors height/40 to a row count and fits the image into that, so a
--     116px block (2.9 rows) was squeezed into 2 rows and drawn ~30% smaller.
local RATEX_ROW_PX = 40
local function render_ratex(snippet, o, done)
  local line = snippet:gsub("%s*\n%s*", " ")
  if o.inline then
    line = line:gsub("^%$(.*)%$$", "%1")
  end
  local dir = ("%s/tmp/custom-ratex-%d"):format(o.cache_dir, vim.uv.hrtime())
  vim.fn.mkdir(dir, "p")
  vim.fn.writefile({ line }, dir .. "/input.txt")
  local cmd = {
    "ratex-render",
    "--input", dir .. "/input.txt",
    "--output-dir", dir,
    "--color", o.foreground_color,
    "--background-color", o.background_color,
    "--padding", o.inline and "1" or "10",
  }
  if o.inline then
    table.insert(cmd, "--inline")
  end
  vim.system(cmd, {}, vim.schedule_wrap(function(r)
    local png = dir .. "/0001.png"
    if r.code ~= 0 or not vim.uv.fs_stat(png) then
      return done(nil, ("ratex-render exited with %d: %s"):format(r.code, vim.trim(r.stderr or "")))
    end
    local height = o.inline and ("%%[fx:max(h,%d)]"):format(RATEX_ROW_PX + 2)
      or ("%%[fx:ceil(h/%d)*%d+1]"):format(RATEX_ROW_PX, RATEX_ROW_PX)
    local bg = o.background_color == "transparent" and "none" or o.background_color
    local p = vim.system({
      "magick", png,
      "-set", "option:hh", height,
      "-background", bg, "-gravity", "center", "-extent", "%wx%[hh]",
      png,
    }):wait()
    if p.code ~= 0 then
      return done(nil, "magick padding failed: " .. vim.trim(p.stderr or ""))
    end
    done(png)
  end))
end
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
      -- Inline images after treesitter-concealed markup were misplaced.
      init = function()
        require("util.image_ts_conceal").install()
      end,
      -- Plain setup. neorg-math-renderer handles sizing, letterboxing,
      -- recoloring and @math block row reservation itself.
      opts = {
        backend = "kitty",
        processor = "magick_cli",
        integrations = {},
      },
    },
    {
      "brglng/neorg-math-renderer",
    },
  },

  opts = {
    load = {
      ["core.defaults"] = {
        config = {
          -- Never let the core renderer load alongside this one
          disable = { "core.latex.renderer" },
        },
      },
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
      ["external.math-renderer"] = {
        config = {
          render_on_enter = true, -- defaults to false in this module
          debounce_ms = 200,
          conceal = true,
          dpi = LATEX_DPI,
          scale = 1, -- max inline height in rows; taller formulas get downscaled
          position = "below", -- @math block image goes under the source
          ratex = render_ratex,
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
}
