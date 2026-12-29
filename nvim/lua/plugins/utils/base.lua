return {
  {
    "rmagatti/alternate-toggler",
    keys = {
      { "<leader>i", "<cmd>ToggleAlternate<CR>", desc = "Toggle Alternate" },
    },
    opts = function()
      local cycles = vim.deepcopy(require("alternate-toggler.defaults"))
      cycles[#cycles + 1] = { "yes", "no" }
      return { alternates = cycles }
    end,
  },
  { "tpope/vim-repeat", event = "VeryLazy" },
  { "max397574/better-escape.nvim", event = "InsertEnter", opts = { timeout = 100 } },
}
