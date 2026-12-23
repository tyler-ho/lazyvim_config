return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "tex-fmt" } },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        norg = { "injected" },
        tex = { "tex-fmt" },
      },
      formatters = {
        injected = {
          options = {
            ignore_errors = true,
            -- map the treesitter "latex" injection to tex-fmt explicitly
            lang_to_formatters = { latex = { "tex-fmt" } },
          },
        },
        ["tex-fmt"] = {
          -- don't hard-wrap long display equations
          prepend_args = { "--nowrap" },
        },
      },
    },
  },
}
