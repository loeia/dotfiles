return {
    {
        name = "noice.nvim",
        src = "https://github.com/folke/noice.nvim",
        requires = { "nui.nvim" },
        config = function()
            require("noice").setup({
                views = {
                    cmdline_popup = {
                        position = {
                            row = "30%",
                            col = "50%",
                        },
                    },
                },
            })
        end,
    },
    {
        name = "nui.nvim",
        src = "https://github.com/MunifTanjim/nui.nvim",
    },
}
