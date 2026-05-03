return {

  -- ── Colorscheme ────────────────────────────────────────────────────────
  {
    "rebelot/kanagawa.nvim",
    name     = "kanagawa",
    priority = 1000,
    lazy     = false,
    opts     = {
      compile        = false,
      undercurl      = true,
      commentStyle   = { italic = true },
      functionStyle  = {},
      keywordStyle   = { italic = true },
      statementStyle = { bold = true },
      typeStyle      = {},
      transparent    = true, -- let iTerm background show through
      dimInactive    = false,
      terminalColors = true,
      colors         = {
        theme = {
          all = {
            ui = { bg_gutter = "none" },
          },
        },
      },
      overrides      = function(colors)
        local theme = colors.theme
        return {
          -- Keep completion popup readable against transparent bg
          Pmenu        = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
          PmenuSel     = { fg = "NONE", bg = theme.ui.bg_p2 },
          PmenuSbar    = { bg = theme.ui.bg_m1 },
          PmenuThumb   = { bg = theme.ui.bg_p2 },
          -- Transparent backgrounds for core UI elements
          Normal       = { bg = "NONE", ctermbg = "NONE" },
          NormalNC     = { bg = "NONE", ctermbg = "NONE" },
          NormalFloat  = { bg = "NONE" },
          FloatBorder  = { bg = "NONE" },
          SignColumn   = { bg = "NONE" },
          StatusLine   = { bg = "NONE" },
          StatusLineNC = { bg = "NONE" },
          TabLine      = { bg = "NONE" },
          TabLineFill  = { bg = "NONE" },
          VertSplit    = { bg = "NONE" },
          WinSeparator = { bg = "NONE" },
          EndOfBuffer  = { bg = "NONE" },
          LineNr       = { bg = "NONE" },
          CursorLineNr = { bg = "NONE" },
          FoldColumn   = { bg = "NONE" },
        }
      end,
      theme          = "lotus", -- wave | dragon | lotus
      background     = { dark = "wave", light = "lotus" },
    },
    config   = function(_, opts)
      require("kanagawa").setup(opts)
      vim.cmd.colorscheme("kanagawa-wave")
    end,
  },

  -- ── Statusline (lualine) ───────────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    event        = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts         = {
      options = {
        theme                = "kanagawa",
        globalstatus         = true, -- single statusline across all splits
        disabled_filetypes   = { statusline = { "dashboard" } },
        component_separators = { left = "", right = "" },
        section_separators   = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = {
          { "branch", icon = "" },
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
            colored = true,
          },
          "diagnostics",
        },
        lualine_c = {
          { "filename", path = 1, symbols = { modified = "●", readonly = "" } },
        },
        lualine_x = {
          { "filetype",   icon_only = false },
          "encoding",
          { "fileformat", symbols = { unix = "LF", dos = "CRLF", mac = "CR" } },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ── Buffer tabs (bufferline) ───────────────────────────────────────────
  {
    "akinsho/bufferline.nvim",
    event        = "VeryLazy",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts         = {
      options = {
        mode                    = "buffers",
        separator_style         = "slant",
        show_buffer_close_icons = true,
        show_close_icon         = false,
        color_icons             = true,
        diagnostics             = "nvim_lsp",
        diagnostics_indicator   = function(_, _, diag)
          local icons = { error = " ", warning = " " }
          local s = ""
          for sev, icon in pairs(icons) do
            if diag[sev] and diag[sev] > 0 then s = s .. icon end
          end
          return s
        end,
        offsets                 = {
          { filetype = "neo-tree", text = "Explorer", text_align = "center", separator = true },
        },
      },
    },
    config       = function(_, opts)
      require("bufferline").setup(opts)
      -- remap buffer navigation to bufferline's smart version
      vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
      vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Prev buffer" })
      vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })
    end,
  },

  -- ── Indent guides ─────────────────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPost",
    main  = "ibl",
    opts  = {
      indent = { char = "│" },
      scope  = { enabled = true, show_start = false },
    },
  },

  -- ── Icons ─────────────────────────────────────────────────────────────
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- ── Which-key (keybinding cheatsheet) ─────────────────────────────────
  {
    "folke/which-key.nvim",
    event  = "VeryLazy",
    opts   = {
      preset = "modern",
      delay  = 300,
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      wk.add({
        { "<leader>f", group = "Find/Telescope" },
        { "<leader>g", group = "Git" },
        { "<leader>l", group = "LSP" },
        { "<leader>s", group = "Split" },
        { "<leader>b", group = "Buffer" },
        { "<leader>t", group = "Terminal" },
      })
    end,
  },

  -- ── Dashboard ─────────────────────────────────────────────────────────
  {
    "nvimdev/dashboard-nvim",
    event        = "VimEnter",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts         = {
      theme = "doom",
      config = {
        header = {
          "",
          "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗  ",
          "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║  ",
          "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║  ",
          "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║  ",
          "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║  ",
          "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝  ",
          "",
        },
        center = {
          { icon = "  ", key = "f", desc = "Find file",     action = "Telescope find_files" },
          { icon = "  ", key = "r", desc = "Recent files",  action = "Telescope oldfiles" },
          { icon = "  ", key = "g", desc = "Live grep",     action = "Telescope live_grep" },
          { icon = "  ", key = "e", desc = "File explorer", action = "Neotree toggle" },
          { icon = "  ", key = "l", desc = "Lazy plugins",  action = "Lazy" },
          { icon = "  ", key = "m", desc = "Mason",         action = "Mason" },
          { icon = "  ", key = "q", desc = "Quit",          action = "qa" },
        },
        footer = function()
          local stats = require("lazy").stats()
          return { "⚡ " .. stats.loaded .. "/" .. stats.count .. " plugins loaded" }
        end,
      },
    },
  },

  -- ── Notifications ─────────────────────────────────────────────────────
  {
    "rcarriga/nvim-notify",
    lazy = true,
    opts = {
      timeout   = 3000,
      max_width = 60,
      render    = "compact",
      stages    = "fade_in_slide_out",
    },
    config = function(_, opts)
      require("notify").setup(opts)
      vim.notify = require("notify")
    end,
  },
}
