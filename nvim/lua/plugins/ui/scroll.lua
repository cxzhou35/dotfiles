return {
  "petertriho/nvim-scrollbar",
  event = "LazyFile",
  opts = {
    hide_if_all_visible = true,
    handle = { color = "#a1afc9" },
    excluded_buftypes = {
      "terminal",
      "nofile",
      "toggleterm",
    },
    excluded_filetypes = {
      "cmp_docs",
      "cmp_menu",
      "noice",
      "prompt",
      "txt",
      "alpha",
      "dashboard",
      "snacks_picker_list",
      "Trouble",
      "lazy",
      "terminal",
      "neogitstatus",
      "mason",
    },
    handlers = { cursor = false, gitsigns = true },
  },
}
