-- Uses vim.lsp.config / vim.lsp.enable (Neovim 0.11+ native API).
-- No require('lspconfig')[server].setup() calls — fully deprecation-free.

-- ── Tools managed by Mason ────────────────────────────────────────────────
-- Formatters only — linting is handled by LSP servers:
--   Python:     ruff LSP (replaces flake8)
--   Bash:       bashls with shellcheck built-in (replaces shellcheck none-ls)
--   Dockerfile: hadolint via LSP (dockerls)
--   TS/JS:      eslint_d via none-ls-extras
local mason_tools = {
  "prettier",    -- JS/TS/HTML/CSS/JSON/YAML/MD formatter
  "stylua",      -- Lua formatter
  "black",       -- Python formatter
  "isort",       -- Python import sorter
  "shfmt",       -- Shell formatter
  "eslint_d",    -- JS/TS linter (used by none-ls-extras)
  "hadolint",    -- Dockerfile linter
}

-- ── Servers auto-installed by mason-lspconfig ─────────────────────────────
-- ── LSP servers scoped to your languages: Python, TypeScript, Dockerfile, Bash
-- Plus lua_ls for editing this Neovim config itself.
-- Add more here and Mason will auto-install them.
local servers = {
  lua_ls = {
    settings = {
      Lua = {
        workspace   = { checkThirdParty = false },
        telemetry   = { enable = false },
        diagnostics = { globals = { "vim" } },
      },
    },
  },
  ts_ls      = {},  -- TypeScript / JavaScript
  pyright    = {},  -- Python type-checker
  ruff       = {},  -- Python linter + formatter (replaces ruff_lsp)
  bashls     = {},  -- Bash (uses shellcheck internally)
  dockerls   = {},  -- Dockerfile
  jsonls     = {},  -- JSON (shared across all projects)
  yamlls     = {},  -- YAML (same)
  cssls      = {},  -- CSS (for any web work)
  html       = {},  -- HTML
  tailwindcss= {},  -- Tailwind (common with TS projects)
}

-- ── Shared LSP keymaps via LspAttach (buffer-local, fires for every server)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(event)
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
    end
    map("n", "gd",         vim.lsp.buf.definition,      "Go to definition")
    map("n", "gD",         vim.lsp.buf.declaration,     "Go to declaration")
    map("n", "gr",         vim.lsp.buf.references,      "References")
    map("n", "gi",         vim.lsp.buf.implementation,  "Go to implementation")
    map("n", "gy",         vim.lsp.buf.type_definition, "Go to type definition")
    map("n", "K",          vim.lsp.buf.hover,           "Hover docs")
    map("n", "<C-k>",      vim.lsp.buf.signature_help,  "Signature help")
    map("n", "<leader>rn", vim.lsp.buf.rename,          "Rename symbol")
    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")
    map("n", "<leader>li", "<cmd>LspInfo<CR>",          "LSP info")
    map("n", "<leader>lr", "<cmd>LspRestart<CR>",       "LSP restart")
  end,
})

return {

  -- ── Mason ────────────────────────────────────────────────────────────
  {
    "williamboman/mason.nvim",
    cmd   = "Mason",
    build = ":MasonUpdate",
    keys  = { { "<leader>M", "<cmd>Mason<CR>", desc = "Mason" } },
    opts  = {
      ui = {
        border = "rounded",
        icons  = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" },
      },
    },
  },

  -- ── mason-lspconfig ───────────────────────────────────────────────────
  {
    "williamboman/mason-lspconfig.nvim",
    event        = "BufReadPre",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed       = vim.tbl_keys(servers),
        automatic_installation = true,
      })

      -- Build capabilities (enhanced by cmp_nvim_lsp if available)
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
      if ok then
        capabilities = cmp_lsp.default_capabilities(capabilities)
      end

      -- Register each server with the native vim.lsp.config API, then enable it.
      -- mason-lspconfig automatically fills in `cmd` and `root_dir`.
      for name, extra in pairs(servers) do
        vim.lsp.config(name, vim.tbl_deep_extend("force", {
          capabilities = capabilities,
        }, extra))
        vim.lsp.enable(name)
      end
    end,
  },

  -- ── nvim-lspconfig (provides cmd/root_dir defaults only) ─────────────
  {
    "neovim/nvim-lspconfig",
    event        = "BufReadPre",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      {
        "folke/lazydev.nvim",  -- replaces neodev: Neovim API completions for lua_ls
        ft   = "lua",
        opts = {
          library = {
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },
    },
    config = function()
      vim.diagnostic.config({
        underline        = true,
        update_in_insert = false,
        virtual_text     = { spacing = 4, source = "if_many", prefix = "●" },
        severity_sort    = true,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.HINT]  = " ",
            [vim.diagnostic.severity.INFO]  = " ",
          },
        },
        float = { border = "rounded", source = true },
      })
    end,
  },

  -- ── none-ls ───────────────────────────────────────────────────────────
  -- Scope: formatters only. Linting for your four languages is covered by
  -- LSP servers (ruff → Python, bashls → shell, dockerls → Dockerfile,
  -- ts_ls+eslint_d → TypeScript). This avoids the churn of none-ls
  -- removing builtins every few weeks.
  --
  -- eslint_d is the one linter kept here because there is no standalone
  -- eslint LSP server in the Mason registry — eslint_d via none-ls-extras
  -- is the correct path.
  {
    "nvimtools/none-ls.nvim",
    event        = "BufReadPre",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "williamboman/mason.nvim",
      "nvimtools/none-ls-extras.nvim",  -- provides eslint_d
    },
    config = function()
      local null_ls = require("null-ls")
      local fmt     = null_ls.builtins.formatting
      local eslint_d = require("none-ls.diagnostics.eslint_d")

      null_ls.setup({
        border  = "rounded",
        sources = {
          -- ── Formatters ────────────────────────────────────────────────
          fmt.prettier.with({ extra_filetypes = { "svelte" } }),  -- TS/JS/HTML/CSS/JSON/MD
          fmt.stylua,   -- Lua
          fmt.black,    -- Python
          fmt.isort,    -- Python imports
          fmt.shfmt,    -- Bash/shell

          -- ── Linters ───────────────────────────────────────────────────
          -- eslint_d: JS/TS linting (only when an eslint config exists)
          eslint_d.with({
            condition = function(utils)
              return utils.root_has_file({
                ".eslintrc", ".eslintrc.js", ".eslintrc.cjs",
                ".eslintrc.json", "eslint.config.js", "eslint.config.mjs",
              })
            end,
          }),
          -- Dockerfile: hadolint is still in none-ls core
          null_ls.builtins.diagnostics.hadolint,
        },
        -- Use vim.lsp.get_clients() pattern to avoid deprecated supports_method signature
        on_attach = function(client, bufnr)
          if client.supports_method(client, "textDocument/formatting") then
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer   = bufnr,
              callback = function()
                vim.lsp.buf.format({ bufnr = bufnr, async = false })
              end,
            })
          end
        end,
      })
    end,
  },

  -- ── mason-null-ls ─────────────────────────────────────────────────────
  {
    "jay-babu/mason-null-ls.nvim",
    dependencies = { "williamboman/mason.nvim", "nvimtools/none-ls.nvim" },
    opts = {
      ensure_installed       = mason_tools,
      automatic_installation = true,
    },
  },

  -- ── Trouble ───────────────────────────────────────────────────────────
  {
    "folke/trouble.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    cmd  = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>",              desc = "Diagnostics" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics" },
      { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<CR>",      desc = "Symbols (Trouble)" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<CR>",                  desc = "Location list" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<CR>",                   desc = "Quickfix list" },
    },
    opts = { use_diagnostic_signs = true },
  },
}
