return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      taplo = { enabled = false }, -- Conform still uses the CLI.
      tombi = {
        mason = vim.fn.executable("tombi") == 0,
        -- Use push diagnostics until Tombi waits for remote schemas on the first pull.
        capabilities = { textDocument = { diagnostic = { dynamicRegistration = false } } },
        cmd_env = {
          TOMBI_CACHE_TTL = "604800", -- 7 days
          -- The local DNS proxy returns non-public addresses for these schema hosts.
          TOMBI_SCHEMA_TRUSTED_HOSTS = "www.schemastore.org,raw.githubusercontent.com",
        },
      },
    },
  },
}
