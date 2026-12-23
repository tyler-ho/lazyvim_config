return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
    dependencies = {
      {
        -- see the image.nvim readme for more information about configuring this plugin
        "3rd/image.nvim",
        opts = {
          backend = "kitty", -- whatever backend you would like to use
          max_width = 100,
          max_height = 12,
          max_height_window_percentage = math.huge,
          max_width_window_percentage = math.huge,
          window_overlap_clear_enabled = true, -- toggles images when windows are overlapped
          window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
        },
      },

      {
        "quarto-dev/quarto-nvim",
        dependencies = {
          "jmbuhr/otter.nvim",
          "nvim-treesitter/nvim-treesitter",
        },
        opts = {
          lspFeatures = {
            enabled = true,
            chunks = "all",
            languages = { "r", "python", "julia", "bash", "html" },
            diagnostics = {
              enabled = true,
              triggers = { "BufWritePost" },
            },
            completion = {
              enabled = true,
            },
          },
          codeRunner = {
            enabled = true,
            default_method = "molten", -- Links Quarto runner commands to Molten
          },
        },
        keys = {
          {
            "<localleader>rc",
            function()
              require("quarto.runner").run_cell()
            end,
            desc = "Run cell",
          },
          {
            "<localleader>ra",
            function()
              require("quarto.runner").run_above()
            end,
            desc = "Run cell and above",
          },
          {
            "<localleader>rA",
            function()
              require("quarto.runner").run_all()
            end,
            desc = "Run all cells",
          },
          {
            "<localleader>rl",
            function()
              require("quarto.runner").run_line()
            end,
            desc = "Run line",
          },
          {
            "<localleader>r",
            function()
              require("quarto.runner").run_range()
            end,
            mode = "v",
            desc = "Run visual range",
          },
        },
      },
      -- {
      --   "quarto-dev/quarto-nvim",
      --   dependencies = {
      --     "jmbuhr/otter.nvim",
      --     "nvim-treesitter/nvim-treesitter",
      --   },
      --   init = function()
      --     local quarto = require("quarto")
      --     quarto.setup({
      --       lspFeatures = {
      --         -- NOTE: put whatever languages you want here:
      --         languages = { "r", "python", "rust" },
      --         chunks = "all",
      --         diagnostics = {
      --           enabled = true,
      --           triggers = { "BufWritePost" },
      --         },
      --         completion = {
      --           enabled = true,
      --         },
      --       },
      --       keymap = {
      --         -- NOTE: setup your own keymaps:
      --         hover = "H",
      --         definition = "gd",
      --         rename = "<leader>rn",
      --         references = "gr",
      --         format = "<leader>gf",
      --       },
      --       codeRunner = {
      --         enabled = true,
      --         default_method = "molten",
      --       },
      --     })
      --     local runner = require("quarto.runner")
      --     vim.keymap.set("n", "<localleader>rc", runner.run_cell, { desc = "run cell", silent = true })
      --     vim.keymap.set("n", "<localleader>ra", runner.run_above, { desc = "run cell and above", silent = true })
      --     vim.keymap.set("n", "<localleader>rA", runner.run_all, { desc = "run all cells", silent = true })
      --     vim.keymap.set("n", "<localleader>rl", runner.run_line, { desc = "run line", silent = true })
      --     vim.keymap.set("v", "<localleader>r", runner.run_range, { desc = "run visual range", silent = true })
      --     vim.keymap.set("n", "<localleader>RA", function()
      --       runner.run_all(true)
      --     end, { desc = "run all cells of all languages", silent = true })
      --   end,
      -- },
    },
    build = ":UpdateRemotePlugins",
    init = function()
      -- these are examples, not defaults. Please see the readme
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_lines_off_by_1 = true
      vim.g.python3_host_prog = "/opt/anaconda3/bin/python"
      vim.keymap.set("n", "<localleader>mi", ":MoltenInit<CR>", { silent = true, desc = "Initialize the plugin" })
      vim.keymap.set(
        "n",
        "<localleader>e",
        ":MoltenEvaluateOperator<CR>",
        { silent = true, desc = "run operator selection" }
      )
      vim.keymap.set("n", "<localleader>rl", ":MoltenEvaluateLine<CR>", { silent = true, desc = "evaluate line" })
      vim.keymap.set("n", "<localleader>rr", ":MoltenReevaluateCell<CR>", { silent = true, desc = "re-evaluate cell" })
      vim.keymap.set(
        "v",
        "<localleader>r",
        ":<C-u>MoltenEvaluateVisual<CR>gv",
        { silent = true, desc = "evaluate visual selection" }
      )
      vim.keymap.set(
        "n",
        "<localleader>e",
        ":MoltenEvaluateOperator<CR>",
        { desc = "evaluate operator", silent = true }
      )
      vim.keymap.set(
        "n",
        "<localleader>os",
        ":noautocmd MoltenEnterOutput<CR>",
        { desc = "open output window", silent = true }
      )
      vim.keymap.set("n", "<localleader>rr", ":MoltenReevaluateCell<CR>", { desc = "re-eval cell", silent = true })
      vim.keymap.set(
        "v",
        "<localleader>r",
        ":<C-u>MoltenEvaluateVisual<CR>gv",
        { desc = "execute visual selection", silent = true }
      )
      vim.keymap.set("n", "<localleader>oh", ":MoltenHideOutput<CR>", { desc = "close output window", silent = true })
      vim.keymap.set("n", "<localleader>md", ":MoltenDelete<CR>", { desc = "delete Molten cell", silent = true })

      -- if you work with html outputs:
      vim.keymap.set(
        "n",
        "<localleader>mx",
        ":MoltenOpenInBrowser<CR>",
        { desc = "open output in browser", silent = true }
      )
    end,
  },
}
