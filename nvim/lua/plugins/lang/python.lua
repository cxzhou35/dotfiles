return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "ninja", "python", "rst", "toml" })
      end
    end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {
          filetypes = { "python" },
          root_markers = {
            "pyproject.toml",
            "setup.py",
            "setup.cfg",
            "requirements.txt",
            "Pipfile",
            "pyrightconfig.json",
            ".git",
          },
          settings = {
            basedpyright = {
              analysis = {
                typeCheckingMode = "basic", -- "off" | "basic" | "standard" | "strict" | "recommended" | "all"
                autoSearchPaths = true,
                autoImportCompletions = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
                diagnosticSeverityOverrides = {
                  reportAny = false,
                  reportMissingTypeArgument = false,
                  reportMissingTypeStubs = false,
                  reportUnknownMemberType = false,
                  reportUnknownVariableType = false,
                  reportUnusedCallResult = false,
                  reportUnusedImport = false,
                  reportUnknownArgumentType = false,
                  reportUnknownParameterType = false,
                  reportMissingImports = "error",
                  reportMissingParameterType = false,
                },
              },
            },
          },
        },
      },
    },
  },
}
