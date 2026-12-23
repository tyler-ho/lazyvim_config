-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "norg",
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en_us"
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.list = false
    -- Smooth scrolling fires WinScrolled every frame, and the math renderer
    -- redraws every LaTeX image on each one
    vim.b.snacks_animate_scroll = false
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "md",
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en_us"
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.textwidth = 80
    vim.opt_local.formatoptions:append("t")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "norg",
  callback = function(ev)
    for _, k in ipairs({ "(", "[", "{", '"' }) do
      vim.keymap.set("i", k, k, { buffer = ev.buf })
    end
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*/leetcode/*", -- matches your leetcode storage directory
  callback = function()
    vim.opt_local.foldenable = true
    vim.opt_local.foldmethod = "manual"
    vim.cmd("silent! Leet fold")
  end,
})

-- Push the local clipboard into remote-nvim sessions (read by the OSC 52
-- clipboard in options.lua), since OSC 52 reads can't cross the :terminal
local function push_clipboard()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    local chan = vim.bo[buf].buftype == "terminal" and vim.bo[buf].channel or 0
    local argv = chan > 0 and vim.api.nvim_get_chan_info(chan).argv or {}
    local port = table.concat(argv, " "):match("%-%-server localhost:(%d+) %-%-remote%-ui")
    if port then
      local ok, ch = pcall(vim.fn.sockconnect, "tcp", "localhost:" .. port, { rpc = true })
      if ok and ch > 0 then
        pcall(vim.rpcrequest, ch, "nvim_set_var", "local_clipboard", {
          vim.fn.getreg("+", 1, true),
          vim.fn.getregtype("+"),
        })
        vim.fn.chanclose(ch)
      end
    end
  end
end

if not require("util.env").is_ssh() then
  vim.api.nvim_create_autocmd({ "FocusGained", "TermEnter" }, { callback = push_clipboard })
end
