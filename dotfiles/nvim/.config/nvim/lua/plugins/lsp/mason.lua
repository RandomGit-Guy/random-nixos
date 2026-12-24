return {
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      {
        "mason-org/mason.nvim",
        opts = {
          ui = {
            icons = {
              package_installed = "",
              package_pending = "",
              package_uninstalled = "",
            },
          },
        },
      },
      {
        "neovim/nvim-lspconfig",
        dependencies = {
          "saghen/blink.cmp",
        },
      },
      {
        'saghen/blink.cmp',
        dependencies = { 'rafamadriz/friendly-snippets' },
        version = '1.*',

        opts = {
          keymap = { preset = 'super-tab' },

          appearance = {
            nerd_font_variant = 'mono',
          },
        },
      },
    },
    opts = {
      ensure_installed = {
        "lua_ls",
        "clangd",
        "cssls",
        -- "qmlls",
        "marksman"
      },
    },
    config = function (_, opts)
      require("mason").setup()

      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      require("mason-lspconfig").setup(opts)
    end,
  }
}
