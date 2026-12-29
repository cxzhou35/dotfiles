return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function()
      vim.treesitter.language.register("json5", "jsonc")
    end,
  },
  {
    "b0o/SchemaStore.nvim",
    lazy = true,
    version = false, -- last release is way too old
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jsonls = {
          mason = vim.fn.executable("vscode-json-language-server") == 0,
          before_init = function(_, config)
            local json = config.settings.json
            json.schemas = vim.list_extend(json.schemas or {}, require("schemastore").json.schemas())
          end,
          settings = {
            json = {
              format = {
                enable = true,
              },
              validate = { enable = true },
            },
          },
        },
      },
    },
  },
}
