return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      taplo = { enabled = false }, -- Conform still uses the CLI.
      tombi = {
        mason = vim.fn.executable("tombi") == 0,
        cmd_env = {
          TOMBI_CACHE_TTL = "604800", -- 7 days
          -- The local DNS proxy returns non-public addresses for these schema hosts.
          TOMBI_SCHEMA_TRUSTED_HOSTS = "www.schemastore.org,raw.githubusercontent.com",
        },
      },
    },
  },
}
