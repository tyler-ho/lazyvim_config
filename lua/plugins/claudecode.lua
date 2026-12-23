-- The claudecode extra (lazyvim.json) is local-only: skip it when SSH-ing
return {
  "coder/claudecode.nvim",
  cond = not require("util.env").is_ssh(),
}
