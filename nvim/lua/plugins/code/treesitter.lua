return {
  {
    "nvim-treesitter/nvim-treesitter",
    ---@type lazyvim.TSConfig
    opts = {
      -- LazyVim appends these to its default parsers.
      ensure_installed = { "bibtex", "cpp", "css", "json5", "latex", "ninja", "rst", "scss" },
      install_dir = vim.fn.stdpath("data") .. "/treesitter",
      highlight = { disable = { "latex" } },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "LazyFile",
    opts = { mode = "cursor", max_lines = 3 },
  },
}
