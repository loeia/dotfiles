return {
    {
        name = "go.nvim",
        src = "https://github.com/ray-x/go.nvim",
        requires = { "guihua.lua" },
        config = function()
            -- gopls is configured by nvim-lspconfig; go.nvim only adds commands.
            require("go").setup({
                lsp_cfg = false,
                lsp_keymaps = false,
            })
        end,
    },
    {
        name = "guihua.lua",
        src = "https://github.com/ray-x/guihua.lua",
    },
}
