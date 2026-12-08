return {
    name = "codediff.nvim",
    src = "https://github.com/esmuellert/codediff.nvim",
    config = function()
        -- Keymaps below are registered buffer-local by codediff whenever a diff
        -- session is created, so they only take effect inside the diff tab.
        require("codediff").setup({
            keymaps = {
                view = {
                    quit = "q",
                    toggle_layout = "t",
                    next_hunk = "]c",
                    prev_hunk = "[c",
                    next_file = "]f",
                    prev_file = "[f",
                    stage_hunk = "<leader>hs",
                    unstage_hunk = "<leader>hu",
                    discard_hunk = "<leader>hr",
                    show_help = "g?",
                },
            },
        })
    end,
}
