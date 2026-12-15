local in_firenvim = vim.g.started_by_firenvim == true

if in_firenvim then
  vim.api.nvim_create_autocmd("UIEnter", {
    callback = function()
      local client = vim.api.nvim_get_chan_info(vim.v.event.chan).client
      if not (client and client.name == "Firenvim") then
        return
      end

      -- Font and UI chrome first, so Firenvim's refit happens now...
      vim.o.guifont = "JetBrainsMono Nerd Font:h24"
      vim.o.showtabline = 0
      vim.o.cmdheight = 0
      vim.o.ruler = false
      vim.o.showmode = false
      -- vim.o.laststatus = 0
      -- vim.o.signcolumn = "no"
      -- vim.o.number = false
      -- vim.o.relativenumber = false

      -- ...then the size, after the refit has landed
      local function grow()
        if vim.o.lines < 15 then
          vim.o.lines = 15
        end
      end
      vim.defer_fn(grow, 300)
      vim.defer_fn(grow, 1000)

      -- Manual fallback, since a hand-run resize always sticks
      vim.keymap.set("n", "<leader>z", "<cmd>set lines=15<cr>", { desc = "Grow Firenvim frame" })
    end,
  })
  vim.api.nvim_create_autocmd("BufEnter", {
    pattern = { "claude.ai_*.txt", "chatgpt.com_*.txt", "*overleaf.com_*.txt" },
    callback = function(args)
      local name = vim.api.nvim_buf_get_name(args.buf)
      vim.bo.filetype = name:match("overleaf%.com_") and "tex" or "markdown"
      vim.opt_local.wrap = true
      vim.opt_local.linebreak = true
      -- Start highlighting directly; falls back to regex syntax if no parser
      pcall(vim.treesitter.start, args.buf)
    end,
  })
end

local specs = {
  {
    "glacambre/firenvim",
    lazy = not in_firenvim,
    build = function()
      require("lazy").load({ plugins = { "firenvim" }, wait = true })
      vim.fn["firenvim#install"](0)
    end,
    init = function()
      vim.g.firenvim_config = {
        localSettings = { [".*"] = { takeover = "never" } },
      }
    end,
  },
}

for _, name in ipairs({
  "folke/noice.nvim",
  "3rd/image.nvim",
  "akinsho/bufferline.nvim",
  "nvimdev/dashboard-nvim",
  "nvim-lualine/lualine.nvim",
}) do
  table.insert(specs, { name, optional = true, cond = not in_firenvim })
end

return specs
