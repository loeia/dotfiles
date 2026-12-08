return {
    {
        name = "nvim-lspconfig",
        src = "https://github.com/neovim/nvim-lspconfig",
        requires = { "cmp-nvim-lsp" },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            vim.lsp.config("*", { capabilities = capabilities })

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", {}),
                callback = function(ev)
                    local function map(lhs, rhs, desc)
                        vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
                    end

                    map("<leader>rs", "<cmd>LspRestart<CR>", "Restart LSP")
                    map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
                    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("<leader>gi", vim.lsp.buf.implementation, "Go to implementation")
                    map("gd", vim.lsp.buf.definition, "Go to definition")
                    map("gr", vim.lsp.buf.references, "Go to references")
                    map("K", vim.lsp.buf.hover, "Hover documentation")
                end,
            })

            vim.diagnostic.config({
                virtual_text = true,
                underline = false,
                severity_sort = true,
                update_in_insert = false,
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = "󱎘",
                        [vim.diagnostic.severity.WARN] = "",
                        [vim.diagnostic.severity.INFO] = "",
                        [vim.diagnostic.severity.HINT] = "󱐋",
                    },
                },
            })

            -- Commands, filetypes and root markers come from nvim-lspconfig's own
            -- lsp/*.lua files; only overrides are listed here.

            vim.lsp.config("pyright", {
                settings = {
                    python = {
                        analysis = {
                            typeCheckingMode = "off",
                        },
                    },
                },
            })

            vim.lsp.config("gopls", {
                settings = {
                    gopls = {
                        analyses = { unusedparams = true, shadow = true },
                        staticcheck = true,
                        gofumpt = true,
                        usePlaceholders = false,
                        completeUnimported = true,
                    },
                },
            })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        hint = {
                            paramName = "Disable",
                            arrayIndex = "Disable",
                        },
                        workspace = {
                            checkThirdParty = false,
                            ignoreDir = { "coc", "node_modules" },
                            maxPreload = 500,
                            preloadFileSize = 200,
                        },
                        diagnostics = { globals = { "vim" } },
                        telemetry = { enable = false },
                    },
                },
            })
        end,
    },
    {
        name = "cmp-nvim-lsp",
        src = "https://github.com/hrsh7th/cmp-nvim-lsp",
    },
    {
        name = "nvim-lsp-file-operations",
        src = "https://github.com/antosha417/nvim-lsp-file-operations",
        config = function()
            local ok, lsp_file_ops = pcall(require, "lsp-file-operations")
            if ok then
                lsp_file_ops.setup()
            end
        end,
    },
}
