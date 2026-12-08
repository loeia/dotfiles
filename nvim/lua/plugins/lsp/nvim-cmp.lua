return {
    {
        name = "nvim-cmp",
        src = "https://github.com/hrsh7th/nvim-cmp",
        requires = {
            "cmp-buffer",
            "cmp-path",
            "LuaSnip",
            "cmp_luasnip",
            "friendly-snippets",
            "cmp-cmdline",
            "lspkind.nvim",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            local lspkind = require("lspkind")

            -- Icons for the "kind" column (cmp_format below only handles widths/menu).
            lspkind.init({ mode = "symbol_text" })

            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                formatting = {
                    format = lspkind.cmp_format({
                        maxwidth = { menu = 50, abbr = 50 },
                        ellipsis_char = "...",
                        show_labelDetails = true,
                    }),
                },
                completion = {
                    completeopt = "menu,menuone,preview,noselect",
                },
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-k>"] = cmp.mapping.select_prev_item(),
                    ["<C-j>"] = cmp.mapping.select_next_item(),
                    ["<Tab>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                }),
                sources = {
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                },
            })

            cmp.setup.cmdline(":", {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
            })
        end,
    },
    { name = "cmp-buffer", src = "https://github.com/hrsh7th/cmp-buffer" },
    { name = "cmp-path", src = "https://github.com/hrsh7th/cmp-path" },
    { name = "LuaSnip", src = "https://github.com/L3MON4D3/LuaSnip" },
    { name = "cmp_luasnip", src = "https://github.com/saadparwaiz1/cmp_luasnip" },
    { name = "friendly-snippets", src = "https://github.com/rafamadriz/friendly-snippets" },
    { name = "cmp-cmdline", src = "https://github.com/hrsh7th/cmp-cmdline" },
    { name = "lspkind.nvim", src = "https://github.com/onsails/lspkind.nvim" },
}
