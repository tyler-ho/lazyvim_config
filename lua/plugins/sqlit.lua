return {
  "Maxteabag/sqlit.nvim",
  opts = { theme = "tokyonight-moon" },
  cmd = "Sqlit",
  keys = {
    {
      "<leader>D",
      function()
        require("sqlit").open()
      end,
      desc = "Database (sqlit)",
    },
  },
}
