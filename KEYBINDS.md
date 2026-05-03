# Neovim Configuration — Keybind Reference

**Leader key:** `<Space>`

All keybinds below use `<leader>` to mean `Space`. Modes: **n** = normal, **i** = insert, **v** = visual, **t** = terminal, **o** = operator-pending, **x** = visual only, **c** = command.

---

## Table of Contents

1. [Essential Daily Operations](#essential-daily-operations)
2. [LSP — Code Intelligence](#lsp--code-intelligence)
3. [File Search & Navigation (Telescope)](#file-search--navigation-telescope)
4. [File Explorer (Neo-tree)](#file-explorer-neo-tree)
5. [Completion & Snippets](#completion--snippets)
6. [Diagnostics & Trouble](#diagnostics--trouble)
7. [Git Operations](#git-operations)
8. [Terminal](#terminal)
9. [Window & Split Management](#window--split-management)
10. [Buffers & Tabs](#buffers--tabs)
11. [Code Editing Enhancements](#code-editing-enhancements)
12. [Treesitter — Text Objects & Navigation](#treesitter--text-objects--navigation)
13. [Folding](#folding)
14. [Find & Replace (Spectre)](#find--replace-spectre)
15. [Built-in Vim Essentials](#built-in-vim-essentials)
16. [Plugin Management](#plugin-management)

---

## Essential Daily Operations

| Mode | Keys | Action |
|------|------|--------|
| i | `jk` | Exit insert mode (faster than reaching for Esc) |
| n | `<Esc>` | Clear search highlight |
| n | `<leader>w` | Save file |
| n | `<leader>q` | Quit |
| n | `<leader>Q` | Force-quit all windows |
| n | `<A-j>` | Move current line down |
| n | `<A-k>` | Move current line up |
| v | `<A-j>` | Move selected lines down |
| v | `<A-k>` | Move selected lines up |
| v | `<` | Dedent selection and stay in visual mode |
| v | `>` | Indent selection and stay in visual mode |

---

## LSP — Code Intelligence

These activate automatically when an LSP server attaches (Python: pyright + ruff).

### Navigation

| Mode | Keys | Action |
|------|------|--------|
| n | `gd` | Go to definition |
| n | `gD` | Go to declaration |
| n | `gr` | Show all references |
| n | `gi` | Go to implementation |
| n | `gy` | Go to type definition |

### Documentation & Help

| Mode | Keys | Action |
|------|------|--------|
| n | `K` | Show hover docs / docstring |
| n | `<C-k>` | Show signature help (function arguments) |

### Editing

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>rn` | Rename symbol across the project |
| n, v | `<leader>ca` | Code action (auto-fix, extract, etc.) |
| n | `<leader>lf` | Format buffer (runs black + isort for Python) |

### LSP Management

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>li` | Show LSP server info |
| n | `<leader>lr` | Restart LSP server |
| n | `<leader>M` | Open Mason (install/manage LSP servers, linters) |
| n | `<leader>ls` | Document symbols (Telescope) |
| n | `<leader>lS` | Workspace symbols (Telescope) |

### Diagnostics Navigation

| Mode | Keys | Action |
|------|------|--------|
| n | `[d` | Jump to previous diagnostic (error/warning) |
| n | `]d` | Jump to next diagnostic |
| n | `<leader>e` | Show diagnostic detail in floating window |

---

## File Search & Navigation (Telescope)

Fuzzy finder for everything. Press `<Esc>` inside any picker to close.

### File & Text Search

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>ff` | Find files by name |
| n | `<leader>fr` | Recent files |
| n | `<leader>fg` | Live grep — search text across the project |
| n | `<leader>fw` | Grep for word under cursor |
| n | `<leader>/` | Fuzzy search inside current buffer |
| n | `<leader>fb` | Switch between open buffers (most recently used first) |
| n | `<leader>ft` | Search TODO/FIXME/HACK comments |

### Git

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>gf` | Find files tracked by git |
| n | `<leader>gc` | Browse git commit history |
| n | `<leader>gb` | Browse and checkout git branches |
| n | `<leader>gs2` | Git status (changed files) |

### Misc

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>:` | Command history |
| n | `<leader>sk` | Browse all keymaps |
| n | `<leader>sh` | Search help docs |
| n | `<leader>sd` | All diagnostics (project-wide) |
| n | `<leader>sm` | Man pages |

### Inside a Telescope Picker

| Mode | Keys | Action |
|------|------|--------|
| i | `<C-j>` | Move selection down |
| i | `<C-k>` | Move selection up |
| i | `<C-s>` | Open selected in horizontal split |
| i | `<C-v>` | Open selected in vertical split |
| i | `<C-q>` | Send all results to quickfix list |
| i | `<Esc>` | Close picker |

---

## File Explorer (Neo-tree)

### Opening the Explorer

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>e` | Toggle file explorer panel |
| n | `<leader>E` | Open explorer and reveal current file |
| n | `<leader>ge` | Show git status in explorer |

### Inside Neo-tree

| Keys | Action |
|------|--------|
| `l` | Open file or expand folder |
| `h` | Collapse folder |
| `H` | Toggle hidden files (dotfiles) |
| `/` | Fuzzy find within the explorer |
| `a` | Add new file (type name and press Enter) |
| `d` | Delete file or folder |
| `r` | Rename file |
| `c` | Copy file |
| `m` | Move file |
| `D` | Delete (permanent) |
| `<C-x>` | Open file in horizontal split |
| `<C-v>` | Open file in vertical split |
| `q` | Close explorer |

---

## Completion & Snippets

Auto-triggered while typing. Uses nvim-cmp + LuaSnip.

### In Insert Mode (completion menu active)

| Keys | Action |
|------|--------|
| `<Tab>` | Accept completion or jump to next snippet placeholder |
| `<S-Tab>` | Move to previous snippet placeholder |
| `<CR>` | Confirm selected completion item |
| `<C-Space>` | Manually trigger completion menu |
| `<C-e>` | Close completion menu |
| `<C-b>` | Scroll completion docs up |
| `<C-f>` | Scroll completion docs down |

---

## Diagnostics & Trouble

Trouble provides a panel-based view of errors, warnings, and more.

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>xx` | Toggle diagnostics panel (all files) |
| n | `<leader>xX` | Toggle diagnostics panel (current buffer only) |
| n | `<leader>cs` | Symbols panel — functions, classes, vars in file |
| n | `<leader>xL` | Location list |
| n | `<leader>xQ` | Quickfix list |
| n | `<leader>xT` | All TODO/FIXME comments (Trouble view) |
| n | `<leader>sd` | All diagnostics in Telescope (searchable) |

---

## Git Operations

### Gitsigns — Inline Hunk Operations

A "hunk" is a contiguous block of changed lines.

| Mode | Keys | Action |
|------|------|--------|
| n | `]h` | Jump to next hunk |
| n | `[h` | Jump to previous hunk |
| n | `<leader>gp` | Preview hunk diff in floating window |
| n | `<leader>gs` | Stage hunk under cursor |
| v | `<leader>gs` | Stage selected lines |
| n | `<leader>gr` | Reset hunk (discard changes in hunk) |
| v | `<leader>gr` | Reset selected lines |
| n | `<leader>gS` | Stage entire buffer |
| n | `<leader>gR` | Reset entire buffer |
| n | `<leader>gu` | Undo last staged hunk |
| n | `<leader>gb` | Full git blame for current line |
| n | `<leader>gB` | Toggle inline blame annotations |
| n | `<leader>gd` | Diff current file against index |
| n | `<leader>gD` | Diff current file against HEAD~ |
| o, x | `ih` | Select hunk as a text object (e.g. `dih` deletes hunk) |

### LazyGit

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>gg` | Open LazyGit in a floating terminal |

### Diffview

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>gdo` | Open diff view for current changes |
| n | `<leader>gdc` | Close diff view |
| n | `<leader>gdh` | File history for current file |
| n | `<leader>gdH` | Full repository history |

---

## Terminal

| Mode | Keys | Action |
|------|------|--------|
| n | `<C-\>` | Toggle terminal (last used direction) |
| n | `<leader>tt` | Open floating terminal |
| n | `<leader>th` | Open horizontal terminal (bottom panel) |
| n | `<leader>tv` | Open vertical terminal (side panel) |

### Inside the Terminal

| Mode | Keys | Action |
|------|------|--------|
| t | `<Esc>` or `jk` | Exit terminal mode (go to normal mode) |
| t | `<C-h/j/k/l>` | Move to another window without leaving terminal |
| t | `<C-\>` | Close / toggle terminal |

---

## Window & Split Management

### Creating Splits

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>sv` | Vertical split (side by side) |
| n | `<leader>sh` | Horizontal split (top / bottom) |

### Navigating Between Windows

Works from any mode including inside the terminal.

| Mode | Keys | Action |
|------|------|--------|
| n, t | `<C-h>` | Focus window to the left |
| n, t | `<C-j>` | Focus window below |
| n, t | `<C-k>` | Focus window above |
| n, t | `<C-l>` | Focus window to the right |

### Resizing Windows

| Mode | Keys | Action |
|------|------|--------|
| n | `<C-Up>` | Increase window height |
| n | `<C-Down>` | Decrease window height |
| n | `<C-Left>` | Decrease window width |
| n | `<C-Right>` | Increase window width |

---

## Buffers & Tabs

| Mode | Keys | Action |
|------|------|--------|
| n | `<Tab>` | Next buffer |
| n | `<S-Tab>` | Previous buffer |
| n | `<leader>bd` | Close current buffer |
| n | `<leader>fb` | Switch buffer via Telescope (fuzzy search) |

---

## Code Editing Enhancements

### Comments

| Mode | Keys | Action |
|------|------|--------|
| n, v | `gc` | Toggle line comment (`gcc` for current line) |
| n, v | `gb` | Toggle block comment |

### Surround

Operate on surrounding characters like `"`, `'`, `(`, `[`, `{`, HTML tags.

| Mode | Keys | Example | Action |
|------|------|---------|--------|
| n | `ys<motion><char>` | `ysiw"` | Add surround around motion |
| n | `cs<old><new>` | `cs'"` | Change surround character |
| n | `ds<char>` | `ds"` | Delete surrounding character |
| x | `s<char>` | Select then `s"` | Surround visual selection |

### Flash — Fast Cursor Jump

| Mode | Keys | Action |
|------|------|--------|
| n, x, o | `s` | Flash jump — type chars to jump anywhere on screen |
| n, x, o | `S` | Flash Treesitter — jump and select a syntax node |
| o | `r` | Remote flash — operate on a remote location without moving cursor |
| o, x | `R` | Treesitter search across buffers |
| c | `<C-s>` | Toggle flash in search (`/`) mode |

### Todo Comments

| Mode | Keys | Action |
|------|------|--------|
| n | `]t` | Jump to next TODO/FIXME/HACK comment |
| n | `[t` | Jump to previous TODO comment |
| n | `<leader>ft` | Search TODO comments with Telescope |
| n | `<leader>xT` | Show all TODO comments in Trouble panel |

---

## Treesitter — Text Objects & Navigation

Syntax-aware selections and movements. Particularly useful for Python functions and classes.

### Selecting Code Objects

Use in visual (`v`) or operator-pending (`o`) mode (e.g. `vaf` selects a whole function).

| Keys | Object | Description |
|------|--------|-------------|
| `af` | Function (outer) | Includes decorators and the `def` line |
| `if` | Function (inner) | Body only, no signature |
| `ac` | Class (outer) | Includes `class` line and all methods |
| `ic` | Class (inner) | Class body only |
| `aa` | Parameter (outer) | Parameter including comma |
| `ia` | Parameter (inner) | Parameter value only |
| `ab` | Block (outer) | Block including header (e.g. `if`/`for` line) |
| `ib` | Block (inner) | Block body only |

**Examples:** `daf` deletes a whole function, `yic` yanks a class body, `cif` changes function body.

### Navigation

| Mode | Keys | Action |
|------|------|--------|
| n | `]f` | Jump to next function start |
| n | `]F` | Jump to next function end |
| n | `[f` | Jump to previous function start |
| n | `[F` | Jump to previous function end |
| n | `]c` | Jump to next class start |
| n | `]C` | Jump to next class end |
| n | `[c` | Jump to previous class start |
| n | `[C` | Jump to previous class end |

### Parameter Swap

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>a` | Swap current parameter with the next one |
| n | `<leader>A` | Swap current parameter with the previous one |

### Incremental Selection

| Mode | Keys | Action |
|------|------|--------|
| n | `<C-Space>` | Start Treesitter incremental selection |
| v | `<C-Space>` | Expand selection to enclosing node |
| v | `<BS>` | Shrink selection back |

---

## Folding

Uses nvim-ufo for LSP/Treesitter-aware folds.

| Mode | Keys | Action |
|------|------|--------|
| n | `zR` | Open all folds in file |
| n | `zM` | Close all folds in file |
| n | `zo` | Open fold under cursor |
| n | `zc` | Close fold under cursor |
| n | `za` | Toggle fold under cursor |
| n | `zK` | Peek fold contents without opening (hover) |

---

## Find & Replace (Spectre)

Project-wide search and replace with regex support.

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>sr` | Open Spectre (full search & replace panel) |
| n | `<leader>sw` | Search for word under cursor in Spectre |

---

## Built-in Vim Essentials

Standard Vim motions and commands included here for reference. Not configured — these are defaults.

### Motions

| Keys | Action |
|------|--------|
| `h / j / k / l` | Left / down / up / right |
| `w / b` | Jump forward / backward by word |
| `W / B` | Jump forward / backward by WORD (whitespace-delimited) |
| `e / ge` | End of next / previous word |
| `0 / ^` | Start of line / first non-blank character |
| `$` | End of line |
| `gg / G` | First / last line of file |
| `<number>G` | Jump to line number |
| `{ / }` | Jump to previous / next empty line (paragraph) |
| `% ` | Jump to matching bracket |
| `f<char>` | Jump forward to character on line |
| `F<char>` | Jump backward to character on line |
| `t<char>` | Jump forward to just before character |
| `T<char>` | Jump backward to just before character |
| `;` | Repeat last f/F/t/T |
| `,` | Repeat last f/F/t/T in reverse |
| `*` | Search for word under cursor (forward) |
| `#` | Search for word under cursor (backward) |
| `n / N` | Next / previous search result |
| `<C-o>` | Jump back in jump list |
| `<C-i>` | Jump forward in jump list |
| `''` | Jump to position before last jump |

### Editing

| Keys | Action |
|------|--------|
| `i / a` | Insert before / after cursor |
| `I / A` | Insert at start / end of line |
| `o / O` | New line below / above and enter insert mode |
| `x` | Delete character under cursor |
| `r<char>` | Replace character under cursor |
| `d<motion>` | Delete with motion (e.g. `dw`, `d$`) |
| `dd` | Delete current line |
| `D` | Delete to end of line |
| `c<motion>` | Change with motion (deletes and enters insert) |
| `cc` | Change entire line |
| `C` | Change to end of line |
| `y<motion>` | Yank (copy) with motion |
| `yy` | Yank current line |
| `p / P` | Paste after / before cursor |
| `u` | Undo |
| `<C-r>` | Redo |
| `.` | Repeat last change |
| `~` | Toggle case of character |
| `gu<motion>` | Lowercase |
| `gU<motion>` | Uppercase |
| `J` | Join line below to current line |

### Registers & Marks

| Keys | Action |
|------|--------|
| `"<reg>y` | Yank into register (e.g. `"ay`) |
| `"<reg>p` | Paste from register |
| `"+y / "+p` | Yank to / paste from system clipboard |
| `m<char>` | Set mark (e.g. `ma`) |
| `` `<char> `` | Jump to mark (exact position) |
| `'<char>` | Jump to mark (line start) |

### Visual Mode

| Keys | Action |
|------|--------|
| `v` | Character visual mode |
| `V` | Line visual mode |
| `<C-v>` | Block visual mode |
| `gv` | Reselect last visual selection |
| `o` | Move cursor to other end of selection |

### Search & Substitute

| Keys | Action |
|------|--------|
| `/<pattern>` | Search forward |
| `?<pattern>` | Search backward |
| `:%s/old/new/g` | Replace all in file |
| `:%s/old/new/gc` | Replace all with confirmation |
| `:s/old/new/g` | Replace in current line |

### Quickfix & Location List

| Keys | Action |
|------|--------|
| `:cn` / `:cp` | Next / previous quickfix item |
| `:copen` / `:cclose` | Open / close quickfix window |
| `q` | Close help / quickfix / man / lspinfo windows |

### Macros

| Keys | Action |
|------|--------|
| `q<reg>` | Start recording macro into register |
| `q` | Stop recording |
| `@<reg>` | Play macro |
| `@@` | Replay last macro |
| `<number>@<reg>` | Play macro N times |

---

## Plugin Management

| Mode | Keys | Action |
|------|------|--------|
| n | `<leader>L` | Open Lazy.nvim plugin manager |
| n | `<leader>M` | Open Mason (LSP/linter/formatter installer) |
