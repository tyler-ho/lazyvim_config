-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.root_spec = { "cwd" }

vim.g.lazyvim_python_lsp = "basedpyright"

vim.opt.clipboard = "unnamedplus"

-- remote-nvim's headless server has SSH_CONNECTION but no SSH_TTY
if require("util.env").is_ssh() then
  local osc52 = require("vim.ui.clipboard.osc52")
  -- The remote-nvim UI runs in a local :terminal, which can't answer OSC 52
  -- reads, so the local nvim pushes its clipboard into g:local_clipboard
  local function copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
      vim.g.local_clipboard = { lines, regtype }
      send(lines)
    end
  end
  local function paste(reg)
    local fallback = osc52.paste(reg)
    return function()
      return vim.g.local_clipboard or fallback()
    end
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = copy("+"), ["*"] = copy("*") },
    paste = { ["+"] = paste("+"), ["*"] = paste("*") },
  }
end

vim.api.nvim_create_user_command("LspRestart", function()
  local restarted = {}

  for _, client in ipairs(vim.lsp.get_clients()) do
    if not restarted[client.name] then
      restarted[client.name] = true
      vim.cmd("lsp restart " .. client.name)
    end
  end
end, {})
