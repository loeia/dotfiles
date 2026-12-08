return {
    {
        name = "telescope.nvim",
        src = "https://github.com/nvim-telescope/telescope.nvim",
        requires = { "plenary.nvim", "telescope-fzf-native.nvim" },
        config = function()
            local telescope = require("telescope")
            telescope.setup({
                defaults = {
                    layout_config = {
                        preview_width = 0.6,
                        width = 0.9,
                        height = 0.7,
                        prompt_position = "top",
                    },
                    sorting_strategy = "ascending",
                    prompt_prefix = " ",
                    selection_caret = " ",
                    winblend = 10,
                    borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
                    mappings = {
                        i = {
                            ["<C-j>"] = "move_selection_next",
                            ["<C-k>"] = "move_selection_previous",
                            ["<leader>f"] = "close",
                        },
                    },
                },
            })

            local function transparent()
                for _, name in ipairs({
                    "TelescopeNormal",
                    "TelescopeBorder",
                    "TelescopePromptNormal",
                    "TelescopePromptBorder",
                    "TelescopeResultsNormal",
                    "TelescopeResultsBorder",
                    "TelescopePreviewNormal",
                    "TelescopePreviewBorder",
                }) do
                    vim.api.nvim_set_hl(0, name, { bg = "none" })
                end
            end

            transparent()
            vim.api.nvim_create_autocmd("ColorScheme", {
                group = vim.api.nvim_create_augroup("UserTelescopeTransparent", { clear = true }),
                callback = transparent,
            })

            local ok, err = pcall(telescope.load_extension, "fzf")
            if not ok then
                vim.notify("telescope fzf extension failed to load: " .. err, vim.log.levels.WARN)
            end
        end,
    },
    {
        name = "plenary.nvim",
        src = "https://github.com/nvim-lua/plenary.nvim",
    },
    {
        name = "telescope-fzf-native.nvim",
        src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    },
}
