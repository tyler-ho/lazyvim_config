local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

local not_ssh = function()
  return not require("util.env").is_ssh()
end

local function has_lua(dir)
  for name, type in vim.fs.dir(dir) do
    if (type == "file" or type == "link") and name:match("%.lua") then
      return true
    end
  end
  return false
end
-- one import for `mod` plus one for every subdirectory under it (any depth),
-- all sharing the same cond.
local function import_tree(mod, cond)
  local specs = {}
  local root = vim.fn.stdpath("config") .. "/lua/" .. mod:gsub("%.", "/")
  if has_lua(root) then
    specs[#specs + 1] = { import = mod, cond = cond }
  end
  for path, type in vim.fs.dir(root, { depth = math.huge }) do
    if type == "directory" and has_lua(root .. "/" .. path) then
      specs[#specs + 1] = { import = mod .. "." .. path:gsub("/", "."), cond = cond }
    end
  end
  return specs
end

require("lazy").setup({
  spec = {
    -- add LazyVim and import its plugins
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    -- import/override with your plugins
    { import = "plugins" },
    import_tree("local_plugins", not_ssh),
  },
  defaults = {
    -- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
    -- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
    lazy = false,
    -- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
    -- have outdated releases, which may break your Neovim install.
    version = false, -- always use the latest git commit
    -- version = "*", -- try installing the latest stable version for plugins that support semver
  },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = {
    enabled = true, -- check for plugin updates periodically
    notify = false, -- notify on update
  }, -- automatically check for plugin updates
  performance = {
    rtp = {
      -- disable some rtp plugins
      disabled_plugins = {
        "gzip",
        -- "matchit",
        -- "matchparen",
        -- "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
