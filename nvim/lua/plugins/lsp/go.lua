return {
  {
    name = "go.nvim",
    url = "ray-x/go.nvim",
    ft = { "go", "gomod" },
    requires = { "guihua.lua" },
    config = function()
      -- gopls is configured by nvim-lspconfig; go.nvim only adds commands.
      require("go").setup {
        lsp_cfg = false,
        lsp_keymaps = false,
      }
    end,
  },
  {
    name = "guihua.lua",
    url = "ray-x/guihua.lua",
  },
}
