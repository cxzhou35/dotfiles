# Neovim

Here is my Neovim configuration based on [LazyVim](https://github.com/LazyVim/LazyVim). [![Stars](https://img.shields.io/github/stars/cxzhou35/Awesome-neovim.svg?label=Stars&style=social)](https://github.com/cxzhou35/Awesome-neovim)

## Table of contents

<!--toc:start-->
- [📂 File Structure](#file-structure)
- [⚡️ Requirements](#requirements) · [Optional Tools](#optional-tools)
- [🛠️ Installation](#installation)
- [✨ Features](#features)
- [⌨️ Keymaps](#keymaps)
  - [Markdown](#markdown)
  - [Movement](#movement) · [Buffers and windows](#buffers-and-windows)
  - [LSP](#lsp) · [Surround](#surround) · [Flash](#flash)
  - [Snacks Explorer and Picker](#snacks-explorer-and-picker) · [Trouble](#trouble)
- [📖 Wiki](#wiki)
<!--toc:end-->

## File Structure

The files under config will be **automatically loaded at the appropriate time**, so you don't need to require those files manually.

<details>
<summary>Click to toggle contents of whole file structure</summary>

```sh
~/.config/neovim/
├── lua
│   ├── config               # neovim modules
│   │   ├── autocmds.lua
│   │   ├── icons.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── options.lua
│   ├── plugins              # plugin configs
│   │   ├── code
│   │   ├── colorscheme
│   │   ├── disabled.lua
│   │   ├── editor
│   │   ├── ui
│   │   └── utils
│   └── utils                # filetype settings
│       ├── init.lua
│       └── latex.lua
├── luasnip                  # code snippets
│   ├── all.lua
│   ├── lua.lua
│   ├── markdown
│   │   ├── math.lua
│   │   └── text.lua
│   └── tex
│       ├── completion.lua
│       ├── font.lua
│       ├── greek-letter.lua
│       ├── matrix.lua
│       └── ...
└── init.lua
```

</details>

## Requirements

- [Neovim](https://github.com/neovim/neovim/releases): Neovim >= 0.8.0 (needs to be built with LuaJIT).
- [Git](https://git-scm.com/): Git >= 2.19.0 (for partial clones support).
- [Lazy.nvim](https://github.com/LazyVim/LazyVim): 💤 A modern plugin manager for Neovim.
- [Nerd Fonts](https://www.nerdfonts.com/font-downloads): Iconic font aggregator, collection, and patcher.
- [Python integration](https://neovim.io/doc/user/provider.html#provider-nodejs): To use python remote-plugins with Neovim.

    ```python
    python3 -m pip install --user pynvim
    python3 -m pip install --user neovim
    ```

- [Node.js integration](https://neovim.io/doc/user/provider.html#provider-python): To use javascript remote-plugins with Neovim.

    ```sh
    npm install -g neovim
    ```

- A terminal that support true color and undercurl:
  - kitty **(Linux & Macos)**
  - wezterm **(Linux, Macos & Windows)**
  - alacritty **(Linux, Macos & Windows)**
  - iterm2 **(Macos)**

> **Note**
>
> Once you have installed all the necessary requirements, relaunch Neovim and type `:checkhealth` to ensure that your system is up-to-date.

### Optional Tools

- [Btop](https://github.com/aristocratos/btop): A monitor of resources.
- [Lazygit](https://github.com/jesseduffield/lazygit): Simple terminal UI for git commands.
- [Ranger](https://github.com/ranger/ranger): A VIM-inspired filemanager for the console.
- [Ripgrep](https://github.com/BurntSushi/ripgrep): A line-oriented search tool.

## Installation

1. Make a backup of your current Neovim files:

    ```sh
    # required
    mv ~/.config/nvim ~/.config/nvim.bak
    # optional but recommended
    mv ~/.local/share/nvim ~/.local/share/nvim.bak
    mv ~/.local/state/nvim ~/.local/state/nvim.bak
    mv ~/.cache/nvim ~/.cache/nvim.bak
    ```

2. Clone the repo:

    ```sh
    git clone https://github.com/cxzhou35/Awesome-neovim.git ~/.config/nvim
    
    git checkout lazy
    # remove git folder
    rm -rf ~/.config/nvim/.git
    ```

3. Install **Plugins**: Relaunch Neovim and type `:Lazy` to sync all plugins.

4. Install **LSP Server**: Relaunch Neovim and type `:LspInstall [server]` to install corresponding LSP server.

    > You can learn more about LSP servers [here](https://microsoft.github.io/language-server-protocol/implementors/servers/).

5. Install **Treesitter**: Relaunch Neovim and type `:TSInstall [language]` to install corresponding Treesitter supported-language.

    > You can learn more about Treesitter supported-languages [here](https://github.com/nvim-treesitter/nvim-treesitter#supported-languages).

6. Start Neovim!

## Features

- 🔥 Transform your Neovim into a full-fledged IDE
- 💤 Easily customize and extend your config with lazy.nvim
- 🚀 Blazingly fast
- 🧹 Sane default settings for options, autocmds, and keymaps
- 📦 Comes with a wealth of plugins pre-configured and ready to use

## Keymaps

Press **Space** and pause to see which-key. Use `Space ?` for mappings in the
current buffer or `;k` to search keymaps. Both leader keys are Space.

Keys are case-sensitive. Hold modifiers such as Ctrl or Alt and type the
other keys in sequence.
For example, `Space M lx` means Space, Shift+M, l, x.
Lowercase `Space m` opens Mason and `Space l` opens Lazy.

**Modes** — N = Normal, V = Visual, I = Insert, O = Operator-pending.
Tables without a mode column use Normal mode unless noted.

### Markdown

In a Markdown buffer, press **`Space M`** to browse seven groups in which-key.
Select text first to see the actions that work on a selection. For example,
select several lines with `V`, press `Space M lt` to make a task list, then
use `Space M lx` to check or uncheck items.

[Lists and tasks](#lists-and-tasks) · [Formatting](#formatting) ·
[Links](#links) · [Code blocks](#code-blocks) ·
[Quotes and callouts](#quotes-and-callouts) ·
[Headings and TOC](#headings-and-toc) · [Tables](#tables)

#### Writing and preview

| Keys | Mode | Action |
| --- | --- | --- |
| `Enter` | I | At the end of a list item, start the next item. Press again on an empty item to exit. |
| `Alt+Enter` | I | Continue the current list item on a new line without another marker. |
| `Tab` / `Shift+Tab` | I | Select the next / previous completion. Press `Enter` to accept a selection. |
| `F5` | N | Toggle the browser preview. |
| `Space rm` / `Space um` | N | Toggle Markdown rendering in Neovim. |
| `Space ri` | N | Paste an image into the document. |
| `[[` / `]]` | N, V | Jump to the previous / next section with Neovim's Markdown motions. |

Blink does not preselect a completion in Markdown. With no selection,
`Enter` still inserts a line break even when the menu is open. In the
middle of a list item it splits the line without adding a marker.
Neovim continues the `>` prefix in quotes. It does not increment numbers
inside quoted lists.

#### Lists and tasks

| Keys | Mode | Action |
| --- | --- | --- |
| `Space M lx` | N, V | Toggle task completion without adding a completion date. |
| `Space M lt` | N, V | Toggle task list markers. |
| `Space M lu` | N, V | Toggle unordered list markers. |
| `Space M ln` | N, V | Toggle numbered list markers. |
| `Space M lc` | N, V | Remove list markers. |
| `Space M lr` | N | Renumber ordered lists manually. The plugin also renumbers after edits. |
| `Space M lo` / `Space M lO` | N | Insert a list item below / above. Plain `o` and `O` keep their usual behavior. |

#### Formatting

| Keys | Mode | Action |
| --- | --- | --- |
| `Space M fb` / `Space M fi` | N, V | Toggle bold / italic. |
| `Space M fs` / `Space M fu` | N, V | Toggle strikethrough / underline (`++text++`). |
| `Space M fc` / `Space M fh` | N, V | Toggle inline code / highlighting. |
| `Space M fx` | N, V | Clear formatting. |

#### Links

| Keys | Mode | Action |
| --- | --- | --- |
| `Space M ul` | N, V | Insert a link or use the selection as its text. |
| `Space M ue` | N | Edit the link under the cursor. |
| `Space M ua` | N | Convert a bare URL to a Markdown link. |
| `Space M up` | N | Read a URL from the clipboard and fetch the page title for the link text. |
| `Space M ur` / `Space M ui` | N | Convert a link to reference / inline form. |

#### Code blocks

| Keys | Mode | Action |
| --- | --- | --- |
| `Space M cc` | N, V | Pick a language and insert a fenced block or wrap the selection. |
| `Space M cl` | N | Change the block's language. |
| `Space M cn` / `Space M cp` | N | Jump to the next / previous code block. |

#### Quotes and callouts

| Keys | Mode | Action |
| --- | --- | --- |
| `Space M qq` | N, V | Toggle a block quote. |
| `Space M qi` | N, V | Insert a callout or wrap the selection. |
| `Space M qt` | N | Change the callout type. |
| `Space M qc` / `Space M qb` | N | Convert a quote to a callout / a callout to a quote. |

#### Headings and TOC

| Keys | Action |
| --- | --- |
| `Space M h1` / `Space M h2` / `Space M h3` | Set heading level 1 / 2 / 3. |
| `Space M h4` / `Space M h5` / `Space M h6` | Set heading level 4 / 5 / 6. |
| `Space M h+` / `Space M h-` | Promote / demote a heading. |
| `Space M ht` / `Space M hu` | Generate / update a table of contents in the document. |
| `Space M ho` | Open an outline window without editing the document. |

In the outline, use `h` / `l` to collapse / expand, `Enter` to jump,
`?` for help and `q` to close. The generated TOC lists level-two headings
by default. In markdown-plus.nvim 2.3.0, updating it can include a link
to the TOC itself.

#### Tables

Place the cursor in the table or CSV data before using a conversion.
Both conversions replace the source text in the buffer.

| Keys | Action |
| --- | --- |
| `Space M tc` / `Space M tf` | Create / format a table. |
| `Space M ta` / `Space M te` | Cycle column alignment / edit the current cell in a popup. |
| `Space M tt` | Transpose rows and columns. |
| `Space M tir` / `Space M tiR` | Insert a row below / above. |
| `Space M tic` / `Space M tiC` | Insert a column to the right / left. |
| `Space M tdr` / `Space M tdc` | Delete the current row / column. |
| `Space M tsa` / `Space M tsd` | Sort by the current column in ascending / descending order. |
| `Space M tvi` / `Space M tvx` | Convert CSV to a Markdown table / a table to CSV. |

### General

#### Movement

| Keys | Mode | Action |
| --- | --- | --- |
| `H` / `L` | N, V, O | Jump to the first / last nonblank character on the line. |
| `J` / `K` | N, V, O | Move down / up five lines. Use `gh` for LSP hover. |
| `vw` / `vp` / `vb` | N | Select the inner word / paragraph / parenthesized block. |
| `Space A` | N | Select the entire buffer. |
| `Space i` | N | Toggle an alternate value such as `true` / `false`. |

#### Buffers and windows

| Keys | Action |
| --- | --- |
| `Ctrl+n` / `Ctrl+s` | Open a new buffer / save the current file. |
| `[b` / `]b` or `Ctrl+k` / `Ctrl+j` | Switch to the previous / next buffer. |
| `Space bb` | Switch to the alternate buffer. |
| `ss` / `sv` | Split horizontally / vertically. |
| `sh` / `sj` / `sk` / `sl` | Focus the window to the left / below / above / right. |
| `se` / `so` / `sq` | Equalize window sizes / close other windows / close this window. |
| `Space I` | Toggle the filename bar in the current window. |
| `;z` / `;m` | Toggle Zen mode / zoom the current window. |

### Plugins

#### LSP

These mappings depend on the attached language server and its capabilities.

| Keys | Action |
| --- | --- |
| `gd` / `gp` | Go to a definition / preview it without jumping. |
| `gf` / `go` | Find references and implementations / toggle the symbol outline. |
| `ga` / `gR` | Show code actions / rename a symbol. |
| `gh` or `Space k` | Show hover documentation. |
| `Space gh` | Open and focus hover documentation. |
| `gl` / `gj` / `gk` | Show line diagnostics / jump to the next / previous diagnostic. |
| `Space rs` | Restart the language server. |

#### Surround

[mini.surround](lua/plugins/editor/surround.lua) uses the `m` prefix.
For example, type `maiw"` to wrap the current word in double quotes,
then `md"` to remove them.

| Keys | Mode | Action |
| --- | --- | --- |
| `ma` | N, V | Add a surrounding pair to a motion or selection. |
| `mr` / `md` | N | Replace / delete a surrounding pair. |
| `mf` / `mF` | N, V, O | Find the right / left boundary of a surrounding pair. |
| `mh` | N | Highlight a surrounding pair. |

#### Flash

| Keys | Mode | Action |
| --- | --- | --- |
| `fa` | N, V, O | Jump to a labeled search match. |
| `fs` | N, V, O | Select a Tree-sitter node using Flash labels. |
| `fw` | N | Jump to another occurrence of the word under the cursor. |
| `Alt+Enter` | N, V | Start incremental Tree-sitter selection. Repeat to expand or press Backspace to shrink. |

#### Snacks Explorer and Picker

| Keys | Action |
| --- | --- |
| `Ctrl+e` or `Space e` | Open the sidebar at the project root. |
| `Space E` | Open the sidebar in the working directory. |
| `Ctrl+f` | Browse the current file's directory in a dropdown. |
| `;f` / `;o` / `;b` | Find files including hidden files / recent files / buffers. |
| `;r` / `;w` | Search the working directory / search for the word under the cursor. |
| `;v` | Search for the selection in Visual mode. |
| `;s` or `Space ni` | Find icons. Press `Ctrl+y` in the search input to copy the selected icon. |
| `;e` / `;x` | Pick a diagnostic in this buffer / a quickfix entry. |
| `;h` / `;k` / `;u` | Search command history / keymaps / undo history. |
| `;c` / `;;` | Choose a color scheme / resume the previous picker. |

Some keys work differently in the two file browsers.

| Key | Project sidebar (`Ctrl+e`) | Directory dropdown (`Ctrl+f`) |
| --- | --- | --- |
| `o` | Open in a vertical split | Open with the system app |
| `h` | Toggle hidden files | Go to the parent directory |
| `n` | Create a directory | Create a file or directory |

In both browsers, `t` opens a tab, `O` opens the system app, `Y` copies
the absolute path, and `Ctrl+l` clears the filter. In the dropdown,
`.` toggles hidden files.

#### Trouble

| Keys | Action |
| --- | --- |
| `Space xx` / `Space xX` | Toggle workspace / buffer diagnostics. |
| `Space xs` / `Space xS` | Open document symbols / toggle LSP locations. |
| `Space xt` / `Space xT` | Open TODOs / toggle the filtered TODO, FIX and FIXME list. |
| `Space xq` / `Space xQ` | Open / toggle the quickfix list. |
| `Space xl` | Toggle the location list. |

## Wiki

📝 TODO

