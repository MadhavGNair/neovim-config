return {

  -- ── Comments (gc / gb) ───────────────────────────────────────────────
  {
    "numToStr/Comment.nvim",
    event = "BufReadPost",
    opts  = {
      opleader = { line = "gc", block = "gb" },
      mappings = { basic = true, extra = true },
    },
  },

  -- ── Surround (ys, cs, ds) ────────────────────────────────────────────
  {
    "kylechui/nvim-surround",
    event   = "BufReadPost",
    version = "*",
    opts    = {},
  },

  -- ── Flash: fast cursor jump (s, S, f, F, t, T overrides) ─────────────
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts  = {},
    keys  = {
      { "s",     mode = { "n", "x", "o" }, function() require("flash").jump()              end, desc = "Flash jump" },
      { "S",     mode = { "n", "x", "o" }, function() require("flash").treesitter()         end, desc = "Flash treesitter" },
      { "r",     mode = "o",               function() require("flash").remote()              end, desc = "Remote flash" },
      { "R",     mode = { "o", "x" },      function() require("flash").treesitter_search()   end, desc = "Treesitter search" },
      { "<C-s>", mode = { "c" },           function() require("flash").toggle()              end, desc = "Toggle flash search" },
    },
  },

  -- ── Mini.nvim (collection of tiny utilities) ──────────────────────────
  {
    "echasnovski/mini.nvim",
    event   = "VeryLazy",
    version = false,
    config  = function()
      -- Highlight word under cursor
      require("mini.cursorword").setup({ delay = 300 })

      -- Better f/t motions with repeat
      require("mini.bracketed").setup()

      -- Show diff in signcolumn for unchanged files quickly
      require("mini.diff").setup()
    end,
  },

  -- ── Todo comments ────────────────────────────────────────────────────
  {
    "folke/todo-comments.nvim",
    event        = "BufReadPost",
    dependencies = "nvim-lua/plenary.nvim",
    keys = {
      { "]t",          function() require("todo-comments").jump_next() end, desc = "Next todo comment" },
      { "[t",          function() require("todo-comments").jump_prev() end, desc = "Prev todo comment" },
      { "<leader>ft",  "<cmd>TodoTelescope<CR>",                            desc = "Todo (telescope)" },
      { "<leader>xT",  "<cmd>Trouble todo toggle<CR>",                      desc = "Todo (trouble)" },
    },
    opts = { signs = true },
  },

  -- ── Better folding ────────────────────────────────────────────────────
  {
    "kevinhwang91/nvim-ufo",
    event        = "BufReadPost",
    dependencies = "kevinhwang91/promise-async",
    opts = {
      provider_selector = function() return { "treesitter", "indent" } end,
    },
    config = function(_, opts)
      vim.o.foldcolumn  = "1"
      vim.o.foldlevel   = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable  = true
      require("ufo").setup(opts)
      vim.keymap.set("n", "zR", require("ufo").openAllFolds,  { desc = "Open all folds" })
      vim.keymap.set("n", "zM", require("ufo").closeAllFolds, { desc = "Close all folds" })
      vim.keymap.set("n", "zK", function()
        local winid = require("ufo").peekFoldedLinesUnderCursor()
        if not winid then vim.lsp.buf.hover() end
      end, { desc = "Peek fold / hover" })
    end,
  },

  -- ── Search and replace across files ──────────────────────────────────
  {
    "nvim-pack/nvim-spectre",
    cmd  = "Spectre",
    keys = {
      { "<leader>sr", function() require("spectre").open() end,               desc = "Spectre (replace)" },
      { "<leader>sw", function() require("spectre").open_visual({ select_word = true }) end, desc = "Replace word" },
    },
    opts = { open_cmd = "noswapfile vnew" },
  },

  -- ── Better quickfix list ──────────────────────────────────────────────
  {
    "kevinhwang91/nvim-bqf",
    ft   = "qf",
    opts = {},
  },

  -- ── Auto session ──────────────────────────────────────────────────────
  {
    "rmagatti/auto-session",
    lazy  = false,
    opts  = {
      log_level              = "error",
      auto_session_suppress_dirs = { "~/", "~/Downloads" },
      auto_restore_enabled   = true,
      auto_save_enabled      = true,
      pre_save_cmds          = { "Neotree close" },
    },
  },

  -- ── Colorize hex codes ────────────────────────────────────────────────
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPost",
    opts  = {
      user_default_options = { names = false, RRGGBBAA = true, css = true },
    },
  },
}
