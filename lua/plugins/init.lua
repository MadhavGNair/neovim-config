-- Bootstraps lazy.nvim, then loads all plugin specs from this directory.

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins.ui" },
    { import = "plugins.explorer" },
    { import = "plugins.terminal" },
    { import = "plugins.git" },
    { import = "plugins.lsp" },
    { import = "plugins.completion" },
    { import = "plugins.treesitter" },
    { import = "plugins.telescope" },
    { import = "plugins.editor" },
  },
  defaults = { lazy = true },     -- load plugins on demand by default
  install  = { colorscheme = { "kanagawa", "habamax" } },
  checker  = { enabled = true, notify = false }, -- silent update checks
  ui       = { border = "rounded" },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip", "matchit", "matchparen", "netrwPlugin",
        "tarPlugin", "tohtml", "tutor", "zipPlugin",
      },
    },
  },
})
