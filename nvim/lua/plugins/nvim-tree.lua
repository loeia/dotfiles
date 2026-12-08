return {
    {
        name = "nvim-tree.lua",
        src = "https://github.com/nvim-tree/nvim-tree.lua",
        requires = { "nvim-web-devicons" },
        config = function()
            vim.g.loaded_netrw = 1
            vim.g.loaded_netrwPlugin = 1

            require("nvim-tree").setup({
                disable_netrw = true,
                hijack_cursor = true,
                sync_root_with_cwd = true,
                update_focused_file = {
                    enable = true,
                },
                view = {
                    preserve_window_proportions = true,
                },
                renderer = {
                    root_folder_label = false,
                    highlight_git = true,
                    indent_markers = {
                        enable = true,
                    },
                    icons = {
                        glyphs = {
                            default = "󰈚",
                            folder = {
                                arrow_closed = "",
                                arrow_open = "",
                                default = "",
                                empty = "",
                                empty_open = "",
                                open = "",
                                symlink = "",
                            },
                        },
                    },
                },
                actions = {
                    open_file = {
                        window_picker = {
                            enable = false,
                        },
                    },
                },
                git = {
                    ignore = false,
                },
            })
        end,
    },
    {
        name = "nvim-web-devicons",
        src = "https://github.com/nvim-tree/nvim-web-devicons",
    },
}
