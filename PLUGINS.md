# Plugins Overview

Managed by **[lazy.nvim](https://github.com/folke/lazy.nvim)**. All plugins are lazy-loaded by default unless noted.

**Open plugin manager:** `<leader>L`

---

## UI

| Plugin | Purpose |
|--------|---------|
| [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim) | Colorscheme — `kanagawa-wave` variant, transparent background |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline — shows mode, branch, diff, diagnostics, filename, filetype |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs with LSP diagnostic indicators |
| [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) | Indent guides with scope highlighting |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding popup after 300ms — shows available completions for any prefix |
| [dashboard-nvim](https://github.com/nvimdev/dashboard-nvim) | Start screen with quick-action shortcuts |
| [nvim-notify](https://github.com/rcarriga/nvim-notify) | Animated notifications replacing `vim.notify` |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File-type icons (dependency for most UI plugins) |

---

## File Explorer

| Plugin | Purpose |
|--------|---------|
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | File explorer sidebar — filesystem, git status views; `<leader>e` to toggle |

---

## LSP & Formatting

| Plugin | Purpose |
|--------|---------|
| [mason.nvim](https://github.com/williamboman/mason.nvim) | Installs and manages LSP servers, linters, formatters |
| [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Bridges Mason with Neovim's native LSP — auto-installs configured servers |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Provides `cmd` / `root_dir` defaults for LSP servers |
| [lazydev.nvim](https://github.com/folke/lazydev.nvim) | Neovim API completions for `lua_ls` when editing this config |
| [none-ls.nvim](https://github.com/nvimtools/none-ls.nvim) | Hooks external formatters/linters into the LSP client |
| [mason-null-ls.nvim](https://github.com/jay-babu/mason-null-ls.nvim) | Auto-installs none-ls tools via Mason |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Panel view for diagnostics, symbols, TODOs, quickfix, location list |

**Servers auto-installed:** `lua_ls`, `ts_ls`, `pyright`, `ruff`, `bashls`, `dockerls`, `jsonls`, `yamlls`, `cssls`, `html`, `tailwindcss`

**Formatters:** prettier, stylua, black, isort, shfmt

**Linters:** eslint_d (JS/TS, only when eslint config exists), hadolint (Dockerfile)

---

## Completion & Snippets

| Plugin | Purpose |
|--------|---------|
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion engine — sources: LSP, snippets, buffer words, paths |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippet engine with VSCode snippet support |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Large collection of pre-built snippets for most languages |
| [lspkind.nvim](https://github.com/onsails/lspkind.nvim) | Pictograms in the completion menu |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto-closes brackets, quotes — Treesitter-aware, integrated with cmp |

---

## Treesitter

| Plugin | Purpose |
|--------|---------|
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting, indentation, folding for 20+ languages |
| [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) | Syntax-aware text objects (`af`, `if`, `ac`, `ic`, etc.) and navigation |

**Installed parsers:** bash, c, cpp, css, dockerfile, go, gomod, gosum, html, javascript, json, lua, luadoc, markdown, markdown_inline, python, regex, rust, toml, tsx, typescript, vim, vimdoc, yaml

---

## Telescope

| Plugin | Purpose |
|--------|---------|
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder for files, grep, buffers, git, LSP symbols, keymaps, and more |
| [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Native fzf sorter for Telescope — significantly faster matching |
| [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim) | Routes `vim.ui.select` (code actions, etc.) through Telescope |

---

## Git

| Plugin | Purpose |
|--------|---------|
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Inline hunk signs, blame virtual text, stage/reset hunks, hunk text objects |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Full-screen diff viewer and file history browser |
| [lazygit](https://github.com/jesseduffield/lazygit) | Terminal UI for git — launched via `<leader>gg` in a floating window (external tool, not a plugin) |

---

## Editor Enhancements

| Plugin | Purpose |
|--------|---------|
| [Comment.nvim](https://github.com/numToStr/Comment.nvim) | `gc` / `gb` to toggle line and block comments |
| [nvim-surround](https://github.com/kylechui/nvim-surround) | Add, change, delete surrounding characters — `ys`, `cs`, `ds` |
| [flash.nvim](https://github.com/folke/flash.nvim) | Label-based jump anywhere on screen with `s` / `S` |
| [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) | Highlights and navigates TODO/FIXME/HACK/NOTE comments |
| [nvim-ufo](https://github.com/kevinhwang91/nvim-ufo) | LSP/Treesitter-aware folding with peek (`zK`) |
| [nvim-spectre](https://github.com/nvim-pack/nvim-spectre) | Project-wide find-and-replace panel with regex support |
| [nvim-bqf](https://github.com/kevinhwang91/nvim-bqf) | Enhanced quickfix list with preview |
| [mini.nvim](https://github.com/echasnovski/mini.nvim) | Utilities used: `cursorword` (highlight word under cursor), `bracketed` (better `[`/`]` motions), `diff` (fast sign column diffs) |
| [nvim-colorizer.lua](https://github.com/NvChad/nvim-colorizer.lua) | Inline hex color preview in CSS, HTML, and config files |

---

## Session & Workflow

| Plugin | Purpose |
|--------|---------|
| [auto-session](https://github.com/rmagatti/auto-session) | Automatically saves and restores sessions per working directory |

---

## Terminal

| Plugin | Purpose |
|--------|---------|
| [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | Persistent terminals — float, horizontal split, vertical split; `<C-\>` to toggle |
