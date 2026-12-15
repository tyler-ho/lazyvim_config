return {
  "subnut/nvim-ghost.nvim",
  cmd = "GhostTextStart",
  init = function()
    vim.g.nvim_ghost_autostart = 0
  end,
  config = function()
    -- Optional: set filetype per site
    local group = vim.api.nvim_create_augroup("nvim_ghost_user_autocommands", { clear = false })
    vim.api.nvim_create_autocmd("User", {
      group = group,
      pattern = "*overleaf.com",
      command = "setfiletype tex",
    })
    vim.api.nvim_create_autocmd("User", {
      group = group,
      pattern = "claude.ai",
      callback = function()
        vim.bo.filetype = "markdown"
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
      end,
    })
  end,
}
