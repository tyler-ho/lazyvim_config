-- Get the system architecture and OS type dynamically
local handle = io.popen("uname -m 2>/dev/null")
local arch = handle and handle:read("*a"):gsub("%s+", "") or ""
if handle then
  handle:close()
end

local is_arm_linux = (arch == "aarch64" or arch == "arm64")

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- On ARM Linux, instruct Mason to completely ignore clangd
        -- and use the system package manager's binary instead.
        clangd = is_arm_linux and { mason = false } or {},
      },
    },
  },
}
