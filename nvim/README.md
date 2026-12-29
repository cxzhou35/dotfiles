# Neovim

This [dotfiles](../README.md) package builds on [LazyVim](https://github.com/LazyVim/LazyVim).
It uses Snacks for file browsing and search, blink.cmp for completion,
and Markdown Plus for editing lists, links and tables.
Catppuccin Mocha is the default theme.

[Installation](#installation) · [Language tools](#language-tools) ·
[Maintenance](#maintenance) · [Configuration files](#configuration-files) ·
[Keymaps](#keymaps)

**Shortcut reference** · [Markdown](#markdown) · [Movement](#movement) ·
[Buffers and windows](#buffers-and-windows) · [LSP](#lsp) ·
[Surround](#surround) · [Flash](#flash) ·
[Snacks](#snacks-explorer-and-picker) · [Trouble](#trouble)

## Installation

### Prepare macOS

For Neovim alone, install the following tools with Homebrew. The full
[machine setup](../setup/SETUP.md) also installs unrelated apps and packages.

```sh
brew install git stow neovim tree-sitter-cli ripgrep fd
```

The [locked Tree-sitter plugin](https://github.com/nvim-treesitter/nvim-treesitter/blob/e289100ff98969e118c702199d88b764ce9e7fdf/README.md#requirements)
requires Neovim 0.12 or newer, Tree-sitter CLI 0.26.1 or newer, a C compiler,
`tar` and `curl`. Run `xcode-select --install` if the Command Line Tools
are missing. Use a Nerd Font in your terminal to display icons.

Before first launch, make sure Node.js with npm and Python 3 with pip and
venv are available for Mason to install language tools. If both are missing,
run `brew install node python`.

### Link the configuration

If you already have the dotfiles checkout, skip the clone and run the next
steps from its root.

```sh
mkdir -p "$HOME/Github"
git clone https://github.com/cxzhou35/dotfiles.git "$HOME/Github/dotfiles"
```

```sh
cd "$HOME/Github/dotfiles"
bash setup/restow.sh --dry-run nvim
```

The [restow script](../setup/restow.sh) targets
`${XDG_CONFIG_HOME:-$HOME/.config}/nvim`. If the directory is missing, the
preview only reports that it would create it. If Stow reports conflicts, close
Neovim and back up the conflicting files outside the target before retrying.
Keep your existing data, state and cache directories.

```sh
bash setup/restow.sh nvim
nvim
```

Keep the `nvim` argument to limit Stow to this package. Leave the checkout
in place because Stow links its files into the configuration directory.

### First launch

Let lazy.nvim download the plugins, then restart Neovim. Run `:Lazy restore`
to match the committed [plugin lockfile](lazy-lock.json) and restart after
any changes. Mason tools and Tree-sitter parsers have separate versions.

Run `:echo resolve($MYVIMRC)` to confirm the path ends in
`dotfiles/nvim/init.lua`. Open a Markdown file, press `Space M` and pause
to check that which-key lists the Markdown actions.

## Language tools

LazyVim manages language servers through Mason. The [Mason configuration](lua/plugins/code/mason.lua)
skips tools already available on `PATH` when building its install list.
The CSS, HTML, JSON and TOML server settings also check for local executables.
Open a file of the relevant type before checking `:checkhealth vim.lsp`
and `:ConformInfo`.

| Files | Language support and formatting |
| --- | --- |
| Python | BasedPyright for LSP. Conform runs Black, then isort. |
| JavaScript, TypeScript, CSS and HTML | Conform tries `prettierd` before `prettier`. For JS and TS, `ts_ls` uses the project root detected by nvim-lspconfig. |
| JSON and JSONC | `jsonls` uses SchemaStore for completion and validation. JSONC files keep their formatting on save. |
| YAML | `yamlls` uses the same SchemaStore catalog as JSON for completion and validation. |
| Markdown | Marksman provides LSP features. Automatic formatting is disabled. See [Markdown shortcuts](#markdown). |
| TOML | Tombi provides completion and validation. Conform uses the Taplo CLI for formatting. |
| Lua and shell | Conform uses `stylua` and `shfmt` respectively. |
| C and C++ | Install `clang-format` separately for formatting. |
| TeX | VimTeX uses `latexmk` and Skim on macOS. Conform uses `tex-fmt`. |

`jsonls` and `yamlls` use the local catalog bundled with SchemaStore.nvim.
They share a cache of HTTPS schemas under `stdpath("cache")/schemas`
(default `~/.cache/nvim/schemas`). After seven days, the next request uses
the saved copy while `curl` refreshes it in the background. A failed refresh
leaves the previous copy intact. HTTP URLs and URLs containing `?` or `@`
bypass the disk cache.

Tombi manages its own seven-day schema cache. Run `tombi cache dir` to find it.
The [TOML configuration](lua/plugins/lang/toml.lua) allows the Tombi process to
reach `www.schemastore.org` and `raw.githubusercontent.com` when the local DNS
proxy returns non-public addresses. Other hosts keep Tombi’s default checks.

Taplo still reads `taplo.toml` and `.taplo.toml` for formatting. For custom
schema associations, use [Tombi’s schema settings](https://tombi-toml.github.io/tombi/main/docs/json-schema/)
or a `#:schema` directive in the TOML file.

Neovim’s Node.js provider is disabled. If you use Python remote plugins,
check `python3_host_prog` in [options.lua](lua/config/options.lua).
It points to `/opt/homebrew/bin/python3.11` and needs `pynvim` in that
interpreter.

For the optional Yazi (`;y`) and Lazygit (`;l`) shortcuts, run
`brew install yazi lazygit`.

## Maintenance

Run `git pull --ff-only` from the dotfiles root. Edits to linked files take
effect on restart. Rerun `bash setup/restow.sh nvim` if the set of linked
files changes. After a lockfile update, run `:Lazy restore`. If Tree-sitter
changed, restart Neovim and run `:TSUpdate`.

| Command | When to use it |
| --- | --- |
| `:Lazy` / `:Lazy check` | Inspect plugins or check for updates manually. Automatic update checks are disabled. |
| `:Mason` | Inspect installed language servers, formatters and linters. |
| `:TSInstall markdown markdown_inline` / `:TSUpdate` | Install missing Markdown parsers or update installed parsers. |
| `:checkhealth` | Diagnose missing executables, providers and plugin dependencies. |

## Configuration files

Paths are relative to the `nvim` package.

| File or directory | What to change |
| --- | --- |
| [init.lua](init.lua) and [lua/config/lazy.lua](lua/config/lazy.lua) | Startup, lazy.nvim bootstrap and plugin imports. |
| `lua/config/` | [Options](lua/config/options.lua), [keymaps](lua/config/keymaps.lua) and [autocommands](lua/config/autocmds.lua). |
| `lua/plugins/code/` | [LSP](lua/plugins/code/lsp.lua), [Mason](lua/plugins/code/mason.lua), [formatters](lua/plugins/code/formatter.lua), [completion](lua/plugins/code/blink.lua) and [parsers](lua/plugins/code/treesitter.lua). |
| `lua/plugins/lang/` | Filetype settings, including [Markdown](lua/plugins/lang/markdown.lua), [Python](lua/plugins/lang/python.lua) and [TeX](lua/plugins/lang/tex.lua). |
| `lua/plugins/{colorscheme,editor,ui,utils}/` | Themes, editor actions, interface and utility plugins. |
| [snippets/package.json](snippets/package.json) | VS Code snippet definitions under `snippets/user/` and `snippets/snippets/`. |
| [stylua.toml](stylua.toml) and `rules/` | Lua formatting and language-specific rule files. |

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
