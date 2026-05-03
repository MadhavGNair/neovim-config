# Neovim Config

Personal Neovim configuration. Managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

- **Neovim:** v0.12.0
- **Leader key:** `Space`

## Docs

- [KEYBINDS.md](KEYBINDS.md) — full keybind reference
- [PLUGINS.md](PLUGINS.md) — all plugins with descriptions

## Installation

```sh
# Back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak

# Clone
git clone git@github.com:MadhavGNair/neovim-config.git ~/.config/nvim

# Open Neovim — lazy.nvim bootstraps itself and installs all plugins
nvim
```

On first open, lazy.nvim will install all plugins. Mason will auto-install LSP servers and formatters. Treesitter parsers install in the background on the first `FileType` event for each language.

**External dependencies:**

- `lazygit` — for `<leader>gg` (install via Homebrew: `brew install lazygit`)
- A [Nerd Font](https://www.nerdfonts.com/) in your terminal for icons

## Structure

```
~/.config/nvim/
├── init.lua                  # Entry point — loads lazy.nvim
├── lazy-lock.json            # Plugin version lockfile
├── lua/
│   ├── core/
│   │   ├── options.lua       # Vim options (line numbers, tabs, etc.)
│   │   ├── keymaps.lua       # Global keymaps not tied to a plugin
│   │   └── autocmds.lua      # Autocommands (highlight on yank, etc.)
│   └── plugins/
│       ├── init.lua          # lazy.nvim bootstrap and setup
│       ├── ui.lua            # Colorscheme, statusline, bufferline, dashboard
│       ├── explorer.lua      # Neo-tree file explorer
│       ├── lsp.lua           # LSP servers, Mason, none-ls, Trouble
│       ├── completion.lua    # nvim-cmp, LuaSnip, autopairs
│       ├── treesitter.lua    # Treesitter highlighting and text objects
│       ├── telescope.lua     # Fuzzy finder
│       ├── git.lua           # Gitsigns, Diffview
│       ├── terminal.lua      # Toggleterm + LazyGit integration
│       └── editor.lua        # Comments, surround, flash, folds, spectre, session
├── KEYBINDS.md
└── PLUGINS.md
```
