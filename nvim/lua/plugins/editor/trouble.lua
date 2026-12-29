return {
  "folke/trouble.nvim",
  cmd = { "TroubleToggle", "Trouble" },
  opts = { use_diagnostic_signs = true },
  keys = {
    { "<leader>xt", "<cmd>Trouble todo<cr>", desc = "Todo List (Trouble)" },
    { "<leader>xq", "<cmd>Trouble quickfix<cr>", desc = "Quickfix List (Trouble)" },
    { "<leader>xs", "<cmd>Trouble symbols<cr>", desc = "Symbols (Trouble)" },
    { "<leader>xS", "<leader>cS", remap = true, desc = "LSP references/definitions/... (Trouble)" },
    { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
  },
}
