local schema_handlers = { ["vscode/content"] = require("util.json_schema").handler }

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
          -- Let jsonls resolve file matches and references, and cache its HTTPS requests.
          init_options = { handledSchemaProtocols = { "file", "http" } },
          handlers = schema_handlers,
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
        yamlls = {
          filetypes = { "yaml", "yaml.dockerfile" },
          handlers = schema_handlers,
          before_init = function(_, config)
            local yaml = config.settings.yaml
            yaml.schemas = vim.tbl_extend("force", require("schemastore").yaml.schemas(), yaml.schemas or {})
          end,
          on_attach = function(client)
            client:notify("yaml/registerContentRequest", {})
          end,
          settings = {
            yaml = {
              keyOrdering = false,
              schemaStore = { enable = false }, -- SchemaStore.nvim already provides the catalog.
            },
          },
        },
      },
    },
  },
}
