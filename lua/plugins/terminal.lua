return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    -- Load eagerly so keymaps are available immediately on startup
    lazy    = false,
    keys    = {
      { "<leader>tt", "<cmd>ToggleTerm direction=float<CR>",      desc = "Float terminal",      mode = "n" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>", desc = "Horizontal terminal", mode = "n" },
      { "<leader>tv", "<cmd>ToggleTerm direction=vertical<CR>",   desc = "Vertical terminal",   mode = "n" },
      { "<C-\\>",     "<cmd>ToggleTerm<CR>",                      desc = "Toggle terminal",     mode = "n" },
    },
    opts    = {
      size              = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return math.floor(vim.o.columns * 0.4)
        end
      end,
      -- Don't use open_mapping — it fights with other plugins.
      -- All toggling is done via explicit keymaps above.
      open_mapping      = nil,
      hide_numbers      = true,
      shade_terminals   = true,
      shading_factor    = 2,
      start_in_insert   = true,
      insert_mappings   = false, -- don't intercept insert-mode keys
      terminal_mappings = true,
      persist_size      = true,
      direction         = "float",
      close_on_exit     = true,
      shell             = vim.o.shell,
      float_opts        = {
        border = "curved",
        width  = function() return math.floor(vim.o.columns * 0.85) end,
        height = function() return math.floor(vim.o.lines * 0.80) end,
      },
    },
    config  = function(_, opts)
      require("toggleterm").setup(opts)

      -- Terminal-mode navigation: Esc/jk to exit, Ctrl+hjkl to move windows
      vim.api.nvim_create_autocmd("TermOpen", {
        pattern  = "term://*toggleterm#*",
        callback = function()
          local map = function(lhs, rhs)
            vim.keymap.set("t", lhs, rhs, { buffer = 0, silent = true })
          end
          map("<Esc>", [[<C-\><C-n>]])
          map("jk", [[<C-\><C-n>]])
          map("<C-h>", [[<Cmd>wincmd h<CR>]])
          map("<C-j>", [[<Cmd>wincmd j<CR>]])
          map("<C-k>", [[<Cmd>wincmd k<CR>]])
          map("<C-l>", [[<Cmd>wincmd l<CR>]])
          -- Re-bind C-\ to close while inside terminal mode too
          map("<C-\\>", [[<Cmd>ToggleTerm<CR>]])
        end,
      })

      -- Lazygit floating terminal
      local Terminal = require("toggleterm.terminal").Terminal
      local lazygit  = Terminal:new({
        cmd        = "lazygit",
        dir        = "git_dir",
        direction  = "float",
        float_opts = { border = "curved" },
        on_open    = function(term)
          vim.cmd("startinsert!")
          vim.keymap.set("n", "q", "<cmd>close<CR>",
            { buffer = term.bufnr, noremap = true, silent = true })
        end,
      })

      vim.keymap.set("n", "<leader>gg",
        function() lazygit:toggle() end,
        { desc = "LazyGit" })
    end,
  },
}
