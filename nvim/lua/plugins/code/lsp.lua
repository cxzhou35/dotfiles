local function focus_hover()
  local win = vim.api.nvim_get_current_win()
  vim.lsp.buf_request(0, "textDocument/hover", function(client)
    return vim.lsp.util.make_position_params(win, client.offset_encoding)
  end, function(err, result, ctx)
    if
      err
      or not result
      or not result.contents
      or win ~= vim.api.nvim_get_current_win()
      or ctx.bufnr ~= vim.api.nvim_get_current_buf()
    then
      return
    end
    local lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
    if #lines > 0 then
      local _, popup = vim.lsp.util.open_floating_preview(lines, "markdown", { border = "rounded" })
      vim.api.nvim_set_current_win(popup)
    end
  end)
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
        },
        severity_sort = true,
      },
      inlay_hints = {
        enabled = true,
        exclude = {}, -- filetypes for which you don't want to enable inlay hints
      },
      codelens = {
        enabled = false,
      },
      document_highlight = {
        enabled = true,
      },
      -- LSP Server Settings
      servers = {
        ["*"] = {
          -- stylua: ignore
          keys = {
            { "K", "5k", desc = "Quick backward" },
            { "<leader>k", function() vim.lsp.buf.hover() end, desc = "Hover" },
            { "gh", "<leader>k", remap = true, desc = "Hover" },
            { "<leader>gh", focus_hover, desc = "Focus Hover" },
            { "ga", "<leader>ca", remap = true, has = "codeAction", desc = "Code Action" },
            { "gR", "<leader>cr", remap = true, has = "rename", desc = "Rename" },
            { "go", "<leader>cs", remap = true, desc = "Toggle Outline" },
            { "gf", function() Snacks.picker.pick({ multi = { "lsp_references", "lsp_implementations" }, auto_confirm = false }) end, desc = "References and Implementations" },
            { "gp", function() Snacks.picker.lsp_definitions({ auto_confirm = false, layout = { preview = true } }) end, desc = "Peek Definition" },
            { "gl", function() vim.diagnostic.open_float({ scope = "line" }) end, desc = "Line Diagnostics" },
            { "gj", "]d", remap = true, desc = "Next Diagnostic" },
            { "gk", "[d", remap = true, desc = "Previous Diagnostic" },
          },
        },
        -- Exclude these from mason-lspconfig auto-enable on older installations.
        clangd = { enabled = false },
        texlab = { enabled = false },
        pyright = { enabled = false },
        lua_ls = {
          single_file_support = true,
          filetypes = { "lua" },
          settings = {
            Lua = {
              runtime = { version = "LuaJIT" },
              workspace = {
                checkThirdParty = false,
                library = {
                  [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                  [vim.fn.stdpath("config") .. "/lua"] = true,
                },
              },
              diagnostics = {
                -- Get the language server to recognize the `vim` global
                globals = { "vim", "spec" },
                disable = { "incomplete-signature-doc", "trailing-space" },
                groupSeverity = {
                  strong = "Warning",
                  strict = "Warning",
                },
                unusedLocalExclude = { "_*" },
                -- library = vim.api.nvim_get_runtime_file("", true),
              },
              completion = {
                workspaceWord = true,
                callSnippet = "Replace",
              },
              codeLens = {
                enable = false,
              },
              hint = {
                enable = true,
                setType = false,
                paramType = true,
                paramName = "Disable",
                semicolon = "Disable",
                arrayIndex = "Disable",
              },
              doc = {
                privateName = { "^_" },
              },
              type = {
                castNumberToInteger = true,
              },
            },
          },
        },
      },
    },
    keys = {
      { "<leader>rs", "<cmd>lsp restart<cr>", desc = "Restart LSP Server" },
    },
  },
}
