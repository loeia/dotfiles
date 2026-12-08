return {
    {
        name = "mason.nvim",
        src = "https://github.com/williamboman/mason.nvim",
        config = function()
            require("mason").setup({
                ui = {
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗",
                    },
                },
            })
        end,
    },
    {
        name = "mason-lspconfig.nvim",
        src = "https://github.com/williamboman/mason-lspconfig.nvim",
        requires = { "mason.nvim", "nvim-lspconfig" },
        config = function()
            -- Servers installed through Mason are enabled with vim.lsp.enable().
            require("mason-lspconfig").setup({
                automatic_enable = true,
            })
        end,
    },
    {
        name = "mason-tool-installer.nvim",
        src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
        requires = { "mason.nvim" },
        config = function()
            require("mason-tool-installer").setup({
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
            })
        end,
    },
}
