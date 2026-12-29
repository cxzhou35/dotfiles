local function current_buffer_dir()
  local name = vim.api.nvim_buf_get_name(0)
  if name ~= "" then
    return vim.fs.dirname(name)
  end

  return (vim.uv or vim.loop).cwd()
end

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          icons = {
            actions = { copy_icon = { action = "yank", reg = "+" } },
            win = {
              input = {
                keys = {
                  ["<c-y>"] = { "copy_icon", mode = { "n", "i" } },
                },
              },
            },
          },
        },
      },
    },
    -- stylua: ignore
    keys = {
      { ";b", "<leader>fb", remap = true, desc = "Buffers" },
      { ";h", "<leader>sc", remap = true, desc = "Command History" },
      { ";k", "<leader>sk", remap = true, desc = "Key Maps" },
      { ";s", "<leader>si", remap = true, desc = "Icons" },
      { "<leader>ni", "<leader>si", remap = true, desc = "Icons" },
      { ";e", "<leader>sD", remap = true, desc = "Document Diagnostics" },
      { ";x", "<leader>sq", remap = true, desc = "Quickfix List" },
      { ";;", "<leader>sR", remap = true, desc = "Resume Picker" },
      { ";c", "<leader>uC", remap = true, desc = "Colorschemes" },
      { ";u", "<leader>su", remap = true, desc = "Undo History" },
      { ";w", ";v", remap = true, desc = "Grep Words" },
      { ";v", function() Snacks.picker.grep_word() end, mode = { "n", "v" }, desc = "Visual Grep" },
      { ";f", function() Snacks.picker.files({ hidden = true }) end, desc = "Find Files (Root Dir)" },
      { ";o", function() Snacks.picker.recent() end, desc = "Recent" },
      { ";r", function() Snacks.picker.grep() end, desc = "Grep in Current Directory" },
      {
        "<C-f>",
        function()
          Snacks.picker.explorer({
            cwd = current_buffer_dir(),
            cmd = vim.fn.executable("fd") == 1 and "fd" or nil,
            hidden = true,
            ignored = true,
            layout = {
              preset = "dropdown",
              preview = false,
              layout = {
                height = math.min(40, math.max(10, vim.o.lines - 4)),
              },
            },
            win = {
              list = {
                keys = {
                  ["n"] = "explorer_add",
                  ["h"] = "explorer_up",
                  ["."] = "toggle_hidden",
                  ["o"] = "explorer_open",
                  ["y"] = "explorer_copy",
                  ["<PageUp>"] = "preview_scroll_up",
                  ["<PageDown>"] = "preview_scroll_down",
                },
              },
            },
          })
        end,
        desc = "Open File Browser with the path of the current buffer",
      },
    },
  },
}
