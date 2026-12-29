return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "saghen/blink.cmp",
    },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })


      vim.lsp.config("lua_ls", {
        cmd = { "/run/current-system/sw/bin/lua-language-server" },
      })
      vim.lsp.enable("lua_ls")

      vim.lsp.config("nixd", {
        cmd = { "/run/current-system/sw/bin/nixd" },
      })
      vim.lsp.enable("nixd")
    end,
  },
  {
    "saghen/blink.cmp",
    dependencies = { "rafamadriz/friendly-snippets" },
    version = "1.*",
    opts = {
      keymap = { preset = "super-tab" },
      appearance = {
        nerd_font_variant = "mono",
      },
    },
  },
}
