return {
  "isovector/cornelis",
  name = "cornelis",
  ft = "agda",
  build = 'PATH="$HOME/.local/opt/nvim-0.11/bin:$PATH" stack install',
  dependencies = { "neovimhaskell/nvim-hs.vim", "kana/vim-textobj-user" },
  version = "*",
  init = function()
    vim.g.cornelis_use_global_binary = 1
  end,
  config = function()
    -- Set up buffer-local keymaps when opening an Agda file
    vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
      pattern = { "*.agda", "*.lagda*" },
      callback = function()
        local opts = { buffer = true, silent = true }
        vim.keymap.set("n", "<localleader>l", "<cmd>CornelisLoad<CR>", opts)
        vim.keymap.set("n", "<localleader>r", "<cmd>CornelisRefine<CR>", opts)
        vim.keymap.set("n", "<localleader>c", "<cmd>CornelisMakeCase<CR>", opts)
        vim.keymap.set("n", "<localleader>,", "<cmd>CornelisTypeContext<CR>", opts)
        vim.keymap.set("n", "<localleader>.", "<cmd>CornelisTypeContextInfer<CR>", opts)
        vim.keymap.set("n", "<localleader>s", "<cmd>CornelisSolve<CR>", opts)
        vim.keymap.set("n", "<localleader>a", "<cmd>CornelisAuto<CR>", opts)
        vim.keymap.set("n", "gd", "<cmd>CornelisGoToDefinition<CR>", opts)
        vim.keymap.set("n", "[/", "<cmd>CornelisPrevGoal<CR>", opts)
        vim.keymap.set("n", "]/", "<cmd>CornelisNextGoal<CR>", opts)
        vim.keymap.set("n", "<C-A>", "<cmd>CornelisInc<CR>", opts)
        vim.keymap.set("n", "<C-X>", "<cmd>CornelisDec<CR>", opts)
      end,
    })

    -- Automatically close info windows when quitting an Agda buffer
    vim.api.nvim_create_autocmd("QuitPre", {
      pattern = { "*.agda", "*.lagda*" },
      command = "CornelisCloseInfoWindows",
    })
  end,
}
