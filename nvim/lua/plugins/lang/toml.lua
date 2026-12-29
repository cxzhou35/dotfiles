return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      taplo = { mason = vim.fn.executable("taplo") == 0 },
    },
  },
}
