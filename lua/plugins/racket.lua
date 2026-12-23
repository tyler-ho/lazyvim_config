-- Racket is local-only: skip the LSP config and parser install when SSH-ing
if require("util.env").is_ssh() then
  return {}
end

return {
  { "neovim/nvim-lspconfig", opts = { servers = { racket_langserver = { mason = false } } } },
  { "nvim-treesitter", opts = { ensure_installed = { "racket" } } },
}
