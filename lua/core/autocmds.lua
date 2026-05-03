local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- ── Highlight on yank ──────────────────────────────────────────────────────
augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
  group    = "YankHighlight",
  callback = function() vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 }) end,
})

-- ── Restore cursor position ────────────────────────────────────────────────
augroup("RestoreCursor", { clear = true })
autocmd("BufReadPost", {
  group    = "RestoreCursor",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- ── Trim trailing whitespace on save ──────────────────────────────────────
augroup("TrimWhitespace", { clear = true })
autocmd("BufWritePre", {
  group   = "TrimWhitespace",
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

-- ── Resize splits when terminal window is resized ─────────────────────────
augroup("ResizeSplits", { clear = true })
autocmd("VimResized", {
  group    = "ResizeSplits",
  callback = function() vim.cmd("tabdo wincmd =") end,
})

-- ── Close certain buffers with just 'q' ───────────────────────────────────
augroup("QuickClose", { clear = true })
autocmd("FileType", {
  group   = "QuickClose",
  pattern = { "qf", "help", "man", "notify", "lspinfo", "checkhealth" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true })
  end,
})

-- ── Auto-create parent directories on save ────────────────────────────────
augroup("AutoMkdir", { clear = true })
autocmd("BufWritePre", {
  group    = "AutoMkdir",
  callback = function(event)
    if event.match:match("^%w%w+://") then return end
    local file = vim.uv.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})

-- ── Filetype-specific indent overrides ────────────────────────────────────
augroup("FiletypeIndent", { clear = true })
autocmd("FileType", {
  group   = "FiletypeIndent",
  pattern = { "go" },
  callback = function()
    vim.opt_local.expandtab  = false
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop    = 4
  end,
})
autocmd("FileType", {
  group   = "FiletypeIndent",
  pattern = { "python" },
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop    = 4
  end,
})
