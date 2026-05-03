-- ~/.config/nvim/lua/core/options.lua

local opt          = vim.opt

-- ── Appearance ─────────────────────────────────────────────────────────────
opt.number         = true  -- absolute line number on current line
opt.relativenumber = true  -- relative numbers everywhere else
opt.cursorline     = true  -- highlight current line
opt.signcolumn     = "yes" -- always show sign column (no layout shifts)
opt.scrolloff      = 8     -- keep 8 lines above/below cursor
opt.sidescrolloff  = 8
opt.wrap           = false -- no soft-wrap
opt.termguicolors  = true  -- 24-bit colour (required by most themes)
opt.showmode       = false -- lualine shows mode; hide the echo

-- ── Indentation ────────────────────────────────────────────────────────────
opt.expandtab      = true -- spaces, not tabs
opt.shiftwidth     = 2
opt.tabstop        = 2
opt.softtabstop    = 2
opt.smartindent    = true

-- ── Search ─────────────────────────────────────────────────────────────────
opt.ignorecase     = true
opt.smartcase      = true -- override ignorecase if capital typed
opt.hlsearch       = true
opt.incsearch      = true

-- ── Files & Undo ───────────────────────────────────────────────────────────
opt.swapfile       = false
opt.backup         = false
opt.undofile       = true -- persistent undo across sessions
opt.undodir        = vim.fn.stdpath("data") .. "/undo"

-- ── Splits ─────────────────────────────────────────────────────────────────
opt.splitright     = true -- vsplit opens right
opt.splitbelow     = true -- split opens below

-- ── Performance ────────────────────────────────────────────────────────────
opt.updatetime     = 200 -- faster CursorHold (ms)
opt.timeoutlen     = 300 -- which-key popup delay
opt.lazyredraw     = false -- must be false for smooth scrolling

-- ── Clipboard ──────────────────────────────────────────────────────────────
opt.clipboard      = "unnamedplus" -- use system clipboard

-- ── Completion ─────────────────────────────────────────────────────────────
opt.completeopt    = { "menu", "menuone", "noselect" }
opt.pumheight      = 12 -- max items in pop-up menu

-- ── Misc ───────────────────────────────────────────────────────────────────
opt.mouse          = "a"
opt.isfname:append("@-@")                   -- allow @ in filenames (useful for imports)
opt.formatoptions:remove({ "c", "r", "o" }) -- don't auto-insert comment leaders
opt.shortmess:append("I")                   -- hide intro screen
