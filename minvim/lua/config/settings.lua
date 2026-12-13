local M = {}

-- Treesitter parsers to install by default. Adjust to match languages you touch often.
M.treesitter = {
  ensure_installed = {
    "lua",
    "vim",
    "vimdoc",
    "query",
    "rust",
    "python",
    "javascript",
    "typescript",
    "tsx",
    "json",
    "toml",
    "bash",
    "markdown",
    "markdown_inline",
    "yaml",
  },
}

-- Formatting behaviour.
M.formatting = {
  format_on_save = true,
  timeout_ms = 3000,
  disable_filetypes = {},
}

-- UI toggles for optional niceties.
M.ui = {
  indent_guides = {
    enabled = true,
    provider = "snacks",
    scope = true,
    animate = true,
  },
  -- Sticky context line at the top of the window showing the current
  -- function/class via Treesitter. Toggle or tweak here.
  treesitter_context = {
    enabled = true,
    max_lines = 3, -- limit context height; 0 = no limit
    mode = "cursor", -- topline|cursor
    separator = nil, -- set a character like "─" to draw a separator line
    zindex = 20,
    multiline_threshold = 20,
    trim_scope = "outer",
  },
}

-- Mason install lists remain in plain tables so they can be tweaked easily.
M.mason = {
  lsp = {
    "rust_analyzer",
    "ruff",
    "ts_ls",
    "eslint",
    "lua_ls",
    "clangd",
  },
  tools = {
    "prettierd",
    "eslint_d",
    "stylua",
    "ruff",
    "codelldb",
  },
}

-- Lite mode installs nothing through Mason: set MINVIM_LITE=1 or create ~/.config/minvim-lite.
M.lite = vim.env.MINVIM_LITE == "1" or vim.uv.fs_stat(vim.fn.expand("~/.config/minvim-lite")) ~= nil
if M.lite then
  M.mason = { lsp = {}, tools = {} }
end

-- Language-specific preferences feed into the wider configuration.
M.languages = {
  rust = {
    lsp = {
      servers = {
        {
          name = "rust_analyzer",
          setup = "rustacean",
          settings = {},
        },
      },
    },
    formatters = {},
    extras = {
      crates = true,
      inlay_hints = true,
      rustacean = true,
      use_mason_rust_analyzer = true,
      dap = true,
    },
    null_ls = {},
  },

  python = {
    lsp = {
      servers = {
        { name = "ruff" },
        { name = "ty" },
      },
    },
    -- Ruff handles both linting and formatting duties. Run fix then format.
    formatters = { "ruff_fix", "ruff_format" },
    extras = {
      inlay_hints = true,
    },
    null_ls = {},
  },

  c = {
    lsp = {
      servers = {
        { name = "clangd" },
      },
    },
    formatters = {},
    extras = {},
    null_ls = {},
  },

  javascript = {
    lsp = {
      servers = {
        { name = "ts_ls" },
        { name = "eslint" },
      },
    },
    formatters = { "prettierd" },
    extras = {},
    null_ls = {},
  },

  typescript = {
    lsp = {
      servers = {
        { name = "ts_ls" },
        { name = "eslint" },
      },
    },
    formatters = { "prettierd" },
    extras = {},
    null_ls = {},
  },

  lua = {
    lsp = {
      servers = {
        { name = "lua_ls" },
      },
    },
    formatters = { "stylua" },
    extras = {},
    null_ls = {},
  },

  markdown = {
    lsp = {
      servers = {},
    },
    formatters = {},
    extras = {
      render_markdown = true,
    },
    null_ls = {},
  },
}

return M
