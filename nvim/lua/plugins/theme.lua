return {
    name = "solarized-osaka.nvim",
    src = "https://github.com/craftzdog/solarized-osaka.nvim",
    config = function()
        require("solarized-osaka").setup({
            style = "vivid",
            on_highlights = function(hl)
                hl.CursorLine = { bg = "NONE" }
            end,
        })
        vim.cmd.colorscheme("solarized-osaka")
    end,
}
