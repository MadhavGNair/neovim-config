local parsers = {
  "bash", "c", "cpp", "css", "dockerfile",
  "go", "gomod", "gosum",
  "html", "javascript", "json",
  "lua", "luadoc",
  "markdown", "markdown_inline",
  "python", "regex", "rust",
  "toml", "tsx", "typescript",
  "vim", "vimdoc", "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch       = "main", -- main = new rewrite; master = frozen legacy
    build        = ":TSUpdate",
    lazy         = false,  -- must load early so FileType fires correctly
    dependencies = {
      {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
      },
    },

    -- Install missing parsers once (diff against already-installed)
    init         = function()
      local ok, config = pcall(require, "nvim-treesitter.config")
      if not ok then return end
      local installed = config.get_installed() or {}
      local to_install = vim.iter(parsers)
          :filter(function(p) return not vim.tbl_contains(installed, p) end)
          :totable()
      if #to_install > 0 then
        require("nvim-treesitter").install(to_install)
      end
    end,

    config       = function()
      -- New API: just call setup() with no args (or minimal opts)
      require("nvim-treesitter").setup()

      -- Highlighting + indent: wire up per-buffer via FileType autocmd
      vim.api.nvim_create_autocmd("FileType", {
        group    = vim.api.nvim_create_augroup("TSFeatures", { clear = true }),
        callback = function(ev)
          -- Skip huge files
          local ok, stat = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(ev.buf))
          if ok and stat and stat.size > 500 * 1024 then return end

          -- Highlighting (built-in Neovim)
          pcall(vim.treesitter.start, ev.buf)

          -- Indentation (provided by the plugin, experimental but solid)
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

          -- Folding (built-in Neovim treesitter)
          vim.wo.foldmethod         = "expr"
          vim.wo.foldexpr           = "v:lua.vim.treesitter.foldexpr()"
          vim.wo.foldenable         = false -- don't fold on open; use zM/zR to fold manually
        end,
      })

      -- ── Textobjects ────────────────────────────────────────────────────
      require("nvim-treesitter-textobjects").setup({
        select = {
          enable    = true,
          lookahead = true,
          keymaps   = {
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
            ["aa"] = "@parameter.outer",
            ["ia"] = "@parameter.inner",
            ["ab"] = "@block.outer",
            ["ib"] = "@block.inner",
          },
        },
        move = {
          enable              = true,
          set_jumps           = true,
          goto_next_start     = { ["]f"] = "@function.outer", ["]c"] = "@class.outer" },
          goto_next_end       = { ["]F"] = "@function.outer", ["]C"] = "@class.outer" },
          goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer" },
          goto_previous_end   = { ["[F"] = "@function.outer", ["[C"] = "@class.outer" },
        },
        swap = {
          enable        = true,
          swap_next     = { ["<leader>a"] = "@parameter.inner" },
          swap_previous = { ["<leader>A"] = "@parameter.inner" },
        },
      })

      -- ── Incremental selection (built-in Neovim, no plugin needed) ──────
      vim.keymap.set("n", "<C-space>", function()
        vim.cmd("normal! viw") -- fallback: select word; treesitter expands it
      end, { desc = "Start treesitter selection" })
    end,
  },
}
