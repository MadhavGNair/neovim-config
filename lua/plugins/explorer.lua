return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch       = "v3.x",
    cmd          = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys         = {
      { "<leader>e",  "<cmd>Neotree toggle<CR>",     desc = "Toggle explorer" },
      { "<leader>E",  "<cmd>Neotree reveal<CR>",     desc = "Reveal file in explorer" },
      { "<leader>ge", "<cmd>Neotree git_status<CR>", desc = "Git status tree" },
    },
    opts         = {
      close_if_last_window      = true,
      popup_border_style        = "rounded",
      enable_git_status         = true,
      enable_diagnostics        = true,
      default_component_configs = {
        indent = {
          with_expanders     = true,
          expander_collapsed = "",
          expander_expanded  = "",
        },
        icon = {
          folder_closed = "",
          folder_open   = "",
          folder_empty  = "󰜌",
        },
        git_status = {
          symbols = {
            added     = "",
            modified  = "",
            deleted   = "✖",
            renamed   = "󰁕",
            untracked = "",
            ignored   = "",
            unstaged  = "󰄱",
            staged    = "",
            conflict  = "",
          },
        },
      },
      window                    = {
        position = "left",
        width    = 35,
        mappings = {
          ["<space>"] = "none", -- don't interfere with leader
          ["l"]       = "open",
          ["h"]       = "close_node",
          ["H"]       = "toggle_hidden",
          ["/"]       = "fuzzy_finder",
          ["D"]       = "delete",
          ["<C-x>"]   = "open_split",
          ["<C-v>"]   = "open_vsplit",
        },
      },
      filesystem                = {
        hijack_netrw_behavior  = "disabled",
        follow_current_file    = { enabled = true },
        use_libuv_file_watcher = true,
        filtered_items         = {
          hide_dotfiles   = false,
          hide_gitignored = true,
          hide_by_name    = { ".git", "node_modules", "__pycache__" },
        },
      },
    },
  },
}
