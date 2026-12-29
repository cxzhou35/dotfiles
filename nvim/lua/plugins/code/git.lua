return {
  {
    "folke/snacks.nvim",
    opts = {
      git = {
        win = {
          styles = {
            width = 0.6,
            height = 0.6,
            border = "rounded",
            title = " Git Blame ",
            title_pos = "center",
            ft = "git",
          },
        },
      },
      gitbrowse = {
        notify = false,
      },
    },
    keys = {
      {
        "<leader>go",
        function(opts)
          Snacks.gitbrowse.open(opts)
        end,
        desc = "Git Browse",
      },
      {
        "<leader>gb",
        function()
          Snacks.git.blame_line()
        end,
        desc = "Git Blame Line",
      },
      {
        ";l",
        function()
          Snacks.lazygit()
        end,
        desc = "Lazygit",
      },
      {
        "<leader>gl",
        function()
          Snacks.lazygit.log_file()
        end,
        desc = "Lazygit Log",
      },
    },
  },
}
