return {
    {
        name = "lualine.nvim",
        src = "https://github.com/nvim-lualine/lualine.nvim",
        requires = { "nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "solarized-osaka",
                    section_separators = { left = "", right = "" },
                    refresh = { statusline = 100 },
                },
                sections = {
                    lualine_a = {
                        { "mode", separator = { left = "" }, right_padding = 2 },
                    },
                    lualine_b = { { "filename", path = 1 } },
                    lualine_c = { "branch" },
                    lualine_x = {
                        {
                            "diagnostics",
                            sources = { "nvim_diagnostic" },
                            sections = { "error", "warn", "info", "hint" },
                            symbols = {
                                error = "󱎘 ",
                                warn = " ",
                                info = " ",
                                hint = "󱐋 ",
                            },
                            colored = true,
                            update_in_insert = false,
                        },
                    },
                    lualine_y = { "progress" },
                    lualine_z = {
                        { "filetype", separator = { right = "" }, left_padding = 2 },
                    },
                },
                extensions = { "nvim-tree" },
            })
        end,
    },
    {
        name = "nvim-web-devicons",
        src = "https://github.com/nvim-tree/nvim-web-devicons",
    },
}
