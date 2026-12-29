local nx = { "n", "x" }
local function md(key, action, desc, mode)
  return { "<leader>M" .. key, "<Plug>(MarkdownPlus" .. action .. ")", desc = desc, ft = "markdown", mode = mode or "n" }
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "markdown", "markdown_inline" })
      end
    end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        marksman = { filetypes = { "markdown" }, settings = { markdown = {} } },
      },
    },
  },

  {
    "YousefHadder/markdown-plus.nvim",
    ft = "markdown",
    opts = {
      keymaps = { enabled = false },
      links = { smart_paste = { enabled = true } },
    },
    keys = {
      { "<A-CR>", "<Plug>(MarkdownPlusListShiftEnter)", mode = "i", ft = "markdown", desc = "Continue List Item" },
      md("lx", "ToggleCheckbox", "Toggle Checkbox", nx),
      md("lt", "ToggleListTask", "Task List", nx),
      md("lu", "ToggleListUnordered", "Unordered List", nx),
      md("ln", "ToggleListOrdered", "Numbered List", nx),
      md("lc", "ToggleListClear", "Clear List Markers", nx),
      md("lr", "RenumberLists", "Renumber Lists"),
      md("lo", "NewListItemBelow", "New Item Below"),
      md("lO", "NewListItemAbove", "New Item Above"),

      md("fb", "Bold", "Bold", nx),
      md("fi", "Italic", "Italic", nx),
      md("fs", "Strikethrough", "Strikethrough", nx),
      md("fc", "Code", "Inline Code", nx),
      md("fh", "Highlight", "Highlight", nx),
      md("fu", "Underline", "Underline", nx),
      md("fx", "ClearFormatting", "Clear Formatting", nx),

      md("ul", "InsertLink", "Insert Link"),
      md("ul", "SelectionToLink", "Link Selection", "x"),
      md("ue", "EditLink", "Edit Link"),
      md("ua", "AutoLinkURL", "Convert URL to Link"),
      md("up", "SmartPaste", "Paste URL with Page Title"),
      md("ur", "ConvertToReference", "Convert to Reference Link"),
      md("ui", "ConvertToInline", "Convert to Inline Link"),

      md("cc", "CodeBlockInsert", "Insert or Wrap Code Block", nx),
      md("cl", "CodeBlockChangeLanguage", "Change Language"),
      md("cn", "CodeBlockNext", "Next Code Block"),
      md("cp", "CodeBlockPrev", "Previous Code Block"),

      md("qq", "ToggleQuote", "Toggle Blockquote", nx),
      md("qi", "InsertCallout", "Insert or Wrap Callout", nx),
      md("qt", "ToggleCalloutType", "Change Callout Type"),
      md("qc", "ConvertToCallout", "Quote to Callout"),
      md("qb", "ConvertToBlockquote", "Callout to Quote"),

      md("h1", "Header1", "Heading 1"),
      md("h2", "Header2", "Heading 2"),
      md("h3", "Header3", "Heading 3"),
      md("h4", "Header4", "Heading 4"),
      md("h5", "Header5", "Heading 5"),
      md("h6", "Header6", "Heading 6"),
      md("h+", "PromoteHeader", "Promote Heading"),
      md("h-", "DemoteHeader", "Demote Heading"),
      md("ht", "GenerateTOC", "Generate Table of Contents"),
      md("hu", "UpdateTOC", "Update Table of Contents"),
      md("ho", "OpenTocWindow", "Open Outline"),

      md("tc", "TableCreate", "Create Table"),
      md("tf", "TableFormat", "Format Table"),
      md("ta", "TableToggleCellAlignment", "Cycle Alignment"),
      md("te", "TableEditCell", "Edit Cell"),
      md("tt", "TableTranspose", "Transpose Table"),
      md("tir", "TableInsertRowBelow", "Row Below"),
      md("tiR", "TableInsertRowAbove", "Row Above"),
      md("tic", "TableInsertColumnRight", "Column Right"),
      md("tiC", "TableInsertColumnLeft", "Column Left"),
      md("tdr", "TableDeleteRow", "Delete Row"),
      md("tdc", "TableDeleteColumn", "Delete Column"),
      md("tsa", "TableSortAscending", "Ascending"),
      md("tsd", "TableSortDescending", "Descending"),
      md("tvi", "TableFromCSV", "CSV to Table"),
      md("tvx", "TableToCSV", "Table to CSV"),
    },
  },

  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        {
          mode = nx,
          { "<leader>M", group = "Markdown" },
          { "<leader>Ml", group = "Lists & Tasks" },
          { "<leader>Mf", group = "Formatting" },
          { "<leader>Mu", group = "Links" },
          { "<leader>Mc", group = "Code Blocks" },
          { "<leader>Mq", group = "Quotes & Callouts" },
        },
        { "<leader>Mh", group = "Headings & TOC" },
        { "<leader>Mt", group = "Tables" },
        { "<leader>Mti", group = "Insert" },
        { "<leader>Mtd", group = "Delete" },
        { "<leader>Mts", group = "Sort" },
        { "<leader>Mtv", group = "CSV" },
      },
    },
  },

  -- Markdown preview
  {
    "iamcco/markdown-preview.nvim",
    lazy = true,
    ft = { "markdown" },
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    -- Use the plugin's prebuilt binary installer instead of a root npm install,
    -- so Lazy updates do not leave package-lock/yarn changes in the checkout.
    build = function(plugin)
      vim.opt.runtimepath:append(plugin.dir)
      vim.fn["mkdp#util#install_sync"](1)
    end,
    keys = {
      {
        "<F5>",
        "<cmd>MarkdownPreviewToggle<cr>",
        ft = "markdown",
        desc = "Markdown Preview",
      },
    },
    config = function()
      vim.g.mkdp_browser = vim.g.browser
      vim.g.mkdp_auto_close = 1
      vim.cmd("doautocmd mkdp_init FileType")
    end,
  },
  {
    "HakonHarnes/img-clip.nvim",
    cmd = { "PasteImage", "ImgClipDebug", "ImgClipConfig" },
    opts = {
      default = {
        dir_path = "assets/img",
      },
      filetypes = {
        markdown = {
          url_encode_path = true,
          template = "![$CURSOR]($FILE_PATH)",
          download_images = false,
        },
        tex = {
          relative_template_path = false,
          template = table.concat({
            "\\begin{figure}[htbp]",
            "\\centering",
            "\\includegraphics[width=0.5\\textwidth]{$FILE_PATH}",
            "\\caption{$CURSOR}",
            "\\label{fig:$LABEL}",
            "\\end{figure}",
          }, "\n"),
          formats = { "jpeg", "jpg", "png", "pdf" },
        },
      },
    },
    keys = {
      { "<leader>ri", "<cmd>PasteImage<cr>", ft = { "markdown", "tex" }, desc = "Paste image" },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "norg", "rmd", "org" },
    opts = {
      code = {
        sign = false,
        width = "block",
        right_pad = 1,
      },
      heading = {
        sign = false,
        icons = {},
      },
    },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function(_, opts)
      require("render-markdown").setup(opts)
      Snacks.toggle({
        name = "Render Markdown",
        get = function()
          return require("render-markdown.state").enabled
        end,
        set = function(enabled)
          local m = require("render-markdown")
          if enabled then
            m.enable()
          else
            m.disable()
          end
        end,
      }):map("<leader>um")
    end,
    keys = {
      { "<leader>rm", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Render markdown" },
    },
  },
}
