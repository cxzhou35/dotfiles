return {
  "folke/snacks.nvim",
  keys = {
    { "<C-e>", "<leader>fe", remap = true, desc = "Explorer (Root Dir)" },
  },
  opts = {
    picker = {
      sources = {
        explorer = {
          jump = { close = true },
          exclude = { ".DS_Store", "thumbs.db" },
          layouts = { sidebar = { layout = { width = 30, min_width = 30 } } },
          actions = {
            copy_path = { action = "yank", field = "file", reg = "+" },
            clear_filter = function(picker)
              picker.input:set("", "")
              picker:find()
            end,
            new_directory = function(picker)
              local dir = picker:dir()
              Snacks.input({ prompt = "New directory" }, function(name)
                if name and name:find("%S") then
                  vim.fn.mkdir(dir .. "/" .. name, "p")
                  picker:action("explorer_update")
                end
              end)
            end,
          },
          win = {
            list = {
              keys = {
                t = "tab",
                o = "vsplit",
                O = "explorer_open",
                h = "toggle_hidden",
                s = false,
                n = "new_directory",
                Y = "copy_path",
                ["<c-l>"] = "clear_filter",
              },
            },
          },
        },
      },
    },
  },
}
