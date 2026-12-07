return {
  {
    name = "mason.nvim",
    url = "williamboman/mason.nvim",
    start = true,
    config = function()
      require("mason").setup {
        ui = {
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      }
    end,
  },
  {
    name = "mason-lspconfig.nvim",
    url = "williamboman/mason-lspconfig.nvim",
    start = true,
    requires = { "mason.nvim", "nvim-lspconfig" },
    config = function()
      -- Servers installed through Mason are enabled with vim.lsp.enable().
      require("mason-lspconfig").setup {
        automatic_enable = true,
      }
    end,
  },
  {
    name = "mason-tool-installer.nvim",
    url = "WhoIsSethDaniel/mason-tool-installer.nvim",
    start = true,
    requires = { "mason.nvim" },
    config = function()
      require("mason-tool-installer").setup {
        ensure_installed = {
          "ts_ls",
          "lua_ls",
          "gopls",
          "pyright",
          "json-lsp",
          "css-lsp",
          "html-lsp",
          "jdtls",
          "marksman",
        },
      }
    end,
  },
}
