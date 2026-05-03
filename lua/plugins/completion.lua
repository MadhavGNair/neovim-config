return {

  -- ── Snippet engine ────────────────────────────────────────────────────
  {
    "L3MON4D3/LuaSnip",
    lazy         = true,
    version      = "v2.*",
    build        = "make install_jsregexp",   -- optional but enables regex snippets
    dependencies = {
      "rafamadriz/friendly-snippets",          -- large snippet collection
    },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
      require("luasnip").config.set_config({
        history                = true,
        updateevents           = "TextChanged,TextChangedI",
        enable_autosnippets    = true,
        delete_check_events    = "TextChanged",
      })
    end,
  },

  -- ── nvim-cmp: completion engine ───────────────────────────────────────
  {
    "hrsh7th/nvim-cmp",
    event        = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",       -- LSP completions
      "hrsh7th/cmp-buffer",         -- buffer words
      "hrsh7th/cmp-path",           -- filesystem paths
      "hrsh7th/cmp-cmdline",        -- command line completions
      "saadparwaiz1/cmp_luasnip",   -- snippet completions
      "L3MON4D3/LuaSnip",
      "onsails/lspkind.nvim",       -- pictograms for completion items
    },
    config = function()
      local cmp     = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind")

      cmp.setup({
        snippet = {
          expand = function(args) luasnip.lsp_expand(args.body) end,
        },
        window = {
          completion    = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"]     = cmp.mapping.scroll_docs(-4),
          ["<C-f>"]     = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"]     = cmp.mapping.abort(),
          ["<CR>"]      = cmp.mapping.confirm({ select = false }), -- only confirm explicit selection
          ["<Tab>"]     = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp", priority = 1000 },
          { name = "luasnip",  priority = 750 },
          { name = "buffer",   priority = 500 },
          { name = "path",     priority = 250 },
        }),
        formatting = {
          format = lspkind.cmp_format({
            mode        = "symbol_text",
            maxwidth    = 50,
            ellipsis_char = "...",
            before = function(_, vim_item) return vim_item end,
          }),
        },
        experimental = { ghost_text = { hl_group = "CmpGhostText" } },
      })

      -- Cmdline completions
      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = { { name = "buffer" } },
      })
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
        matching = { disallow_symbol_nonprefix_matching = false },
      })
    end,
  },

  -- ── Auto-pairs ────────────────────────────────────────────────────────
  {
    "windwp/nvim-autopairs",
    event  = "InsertEnter",
    opts   = {
      check_ts         = true,   -- treesitter-aware
      ts_config        = { lua = { "string" }, javascript = { "template_string" } },
      fast_wrap        = { map = "<M-e>", chars = { "{", "[", "(", '"', "'" } },
    },
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
      -- Connect to cmp so pairs aren't broken on <CR> confirm
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },
}
