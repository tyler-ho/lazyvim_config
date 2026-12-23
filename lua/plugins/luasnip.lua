return {
  "L3MON4D3/LuaSnip",
  opts = { enable_autosnippets = true, update_events = "TextChanged,TextChangedI" },
  config = function(_, opts)
    require("luasnip").setup(opts)
    require("luasnip.loaders.from_lua").lazy_load({
      paths = { vim.fn.stdpath("config") .. "/snippets" },
      -- libuv: also hot-reload when snippet files change outside Neovim
      fs_event_providers = { autocmd = true, libuv = true },
    })
  end,
}
