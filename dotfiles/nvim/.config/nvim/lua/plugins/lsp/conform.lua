return {
  'stevearc/conform.nvim',
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys= {
    {
      "<leader>f",
      function()
        require("conform").format({
          async = true,
          lsp_format = "fallback",
        })
        print("Formatting done")
      end,
      mode = "n",
      desc = "Format File",
    },
  },

  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      nix = { "nixfmt" },
    },
    formatters = {
      stylua = {
        command = "/run/current-system/sw/bin/stylua"
      },
      nixfmt = {
        command = "/run/current-system/sw/bin/nixfmt"
      },
    },
  },
}
