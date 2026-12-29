return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>bo", "<Cmd>BufferLineCloseOthers<CR>", desc = "Delete Other Buffers" },
    { "<S-h>", false },
    { "<S-l>", false },
    { "<C-k>", "[b", remap = true, desc = "Prev Buffer" },
    { "<C-j>", "]b", remap = true, desc = "Next Buffer" },
  },
  opts = {
    options = {
      mode = "buffers",
      separator_style = "thin",
      view = "multiwindow",
      themable = true,

      show_buffer_icons = true,
      color_icons = true,
      modified_icon = "●",
      left_trunc_marker = "",
      right_trunc_marker = "",

      show_close_icon = false,
      close_icon = "",

      show_buffer_close_icons = false,
      buffer_close_icon = "󰅙",

      tab_size = 10,
      show_tab_indicators = true,
      max_name_length = 25,
      enforce_regular_tabs = false,

      numbers = function(opts)
        return string.format("%s.", opts.ordinal)
      end,

      offsets = {
        {
          filetype = "snacks_picker_list",
          text = " File Explorer",
          highlight = "Directory",
          separator = false,
        },
      },
    },
  },
}
