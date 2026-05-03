return {

  -- ── Gitsigns: inline hunks, blame, hunk navigation ─────────────────────
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPre",
    opts  = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      signs_staged_enable = true,
      current_line_blame  = true,   -- show blame in virtualtext
      current_line_blame_opts = {
        delay = 500,
        virt_text_pos = "eol",
      },
      on_attach = function(bufnr)
        local gs  = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        -- Navigation
        map("n", "]h", gs.next_hunk,      "Next hunk")
        map("n", "[h", gs.prev_hunk,      "Prev hunk")

        -- Actions
        map("n", "<leader>gs", gs.stage_hunk,          "Stage hunk")
        map("n", "<leader>gr", gs.reset_hunk,          "Reset hunk")
        map("v", "<leader>gs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage selection")
        map("v", "<leader>gr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selection")
        map("n", "<leader>gS", gs.stage_buffer,        "Stage buffer")
        map("n", "<leader>gu", gs.undo_stage_hunk,     "Undo stage hunk")
        map("n", "<leader>gR", gs.reset_buffer,        "Reset buffer")
        map("n", "<leader>gp", gs.preview_hunk,        "Preview hunk")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Full blame")
        map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")
        map("n", "<leader>gd", gs.diffthis,            "Diff this")
        map("n", "<leader>gD", function() gs.diffthis("~") end, "Diff this ~")

        -- Text objects for hunks
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select hunk")
      end,
    },
  },

  -- ── Diffview: full-screen diff/merge/history viewer ────────────────────
  {
    "sindrets/diffview.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
    keys = {
      { "<leader>gdo", "<cmd>DiffviewOpen<CR>",          desc = "Diff open" },
      { "<leader>gdc", "<cmd>DiffviewClose<CR>",         desc = "Diff close" },
      { "<leader>gdh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
      { "<leader>gdH", "<cmd>DiffviewFileHistory<CR>",   desc = "Repo history" },
    },
    opts = {},
  },
}
