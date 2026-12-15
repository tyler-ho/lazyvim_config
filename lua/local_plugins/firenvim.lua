local in_firenvim = vim.g.started_by_firenvim == true

-- ── Site rules: the only place you edit ─────────────────────────────
-- Keys are plain domains. Subdomains match too (www.overleaf.com → overleaf.com),
-- and the most specific domain wins. Each rule is merged over `defaults`.
-- Inside a rule:
--   • keys listed in `browser_keys` go to Firenvim's localSettings
--   • `filetype` and `setup(buf)` are handled by the BufEnter autocmd
--   • any other key is a buffer/window option, set with vim.opt_local
local defaults = {
  -- browser side
  takeover = "never",
  -- neovim side
  filetype = "markdown",
  wrap = true,
  linebreak = true,
}

local sites = {
  ["overleaf.com"] = { filetype = "tex" },
  ["leetcode.com"] = { filetype = "python", wrap = false },
  ["github.com"] = { takeover = "always", spell = true },
  ["mail.google.com"] = {
    spell = true,
    setup = function(buf)
      vim.keymap.set("n", "<leader>s", "<cmd>wq<cr>", { buffer = buf, desc = "Send" })
    end,
  },
}

-- Settings the browser extension reads. (`filename` is deliberately left out:
-- the autocmd depends on the default filename starting with the hostname.)
local browser_keys = { takeover = true, cmdline = true, content = true, selector = true }

-- ── Plumbing: you shouldn't need to touch anything below ────────────

-- Keep only the browser keys (browser = true) or only the rest (browser = false)
local function pick(rule, browser)
  local out = {}
  for k, v in pairs(rule) do
    if (browser_keys[k] == true) == browser then
      out[k] = v
    end
  end
  return out
end

-- Browser side: turn `sites` into Firenvim's URL-regex table
local function local_settings()
  local base = pick(defaults, true)
  local ls = { [".*"] = vim.tbl_extend("force", base, { priority = 0 }) }
  for domain, rule in pairs(sites) do
    local browser = pick(rule, true)
    if next(browser) then
      local escaped = (domain:gsub("%.", "\\."))
      local _, dots = domain:gsub("%.", "")
      -- e.g. ^https?://([^/]+\.)?overleaf\.com(:\d+)?/
      local pattern = "^https?://([^/]+\\.)?" .. escaped .. "(:\\d+)?/"
      -- More labels = more specific = higher priority
      ls[pattern] = vim.tbl_extend("force", base, browser, { priority = dots + 1 })
    end
  end
  return ls
end

-- Neovim side: full host → most specific matching rule
local function rule_for(host)
  while host do
    if sites[host] then
      return sites[host]
    end
    host = host:match("^[^.]+%.(.+)$")
  end
  return {}
end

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
    callback = function(args)
      local buf = args.buf
      if vim.bo[buf].buftype ~= "" or vim.b[buf].firenvim_configured then
        return
      end
      vim.b[buf].firenvim_configured = true

      local file = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":t")
      local host = file:match("^([^_]+)_")
      local rule = pick(vim.tbl_extend("force", defaults, rule_for(host)), false)

      -- Filetype first, so ftplugins can't clobber the options set after it
      vim.bo[buf].filetype = rule.filetype
      for opt, value in pairs(rule) do
        if opt ~= "filetype" and opt ~= "setup" then
          vim.opt_local[opt] = value
        end
      end
      if rule.setup then
        rule.setup(buf)
      end
      pcall(vim.treesitter.start, buf)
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
      vim.g.firenvim_config = { localSettings = local_settings() }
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
