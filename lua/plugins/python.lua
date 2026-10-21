return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      basedpyright = {
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "standard", -- Pyright's default; "basic" is quieter still
            },
          },
        },
      },
    },
  },
}
