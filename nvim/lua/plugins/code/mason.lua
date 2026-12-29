return {
  "mason-org/mason.nvim",
  keys = { { "<leader>m", "<leader>cm", remap = true, desc = "Mason" } },
  opts = function(_, opts)
    -- LazyVim handles LSP installation and already lists stylua and shfmt.
    vim.list_extend(opts.ensure_installed, { "black", "isort", "mypy", "prettier", "prettierd", "taplo", "tex-fmt" })
    opts.ensure_installed = vim.tbl_filter(function(tool)
      return vim.fn.executable(tool) == 0
    end, opts.ensure_installed)
  end,
}
