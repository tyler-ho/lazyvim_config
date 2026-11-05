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
      -- Plain setup. neorg-math-renderer handles sizing, letterboxing,
      -- recoloring and @math block row reservation itself.
      opts = {
        backend = "kitty",
        processor = "magick_cli",
        integrations = {},
      },
    },
    { "brglng/neorg-math-renderer" },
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
          scale = 1, -- max inline height in rows; taller formulas get downscaled
          position = "below", -- @math block image goes under the source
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
