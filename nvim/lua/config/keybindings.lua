vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set
local opts = { silent = true }

-- Splits and window navigation
map("n", "<leader>sv", "<cmd>vsplit<CR>", opts)
map("n", "<leader>sh", "<cmd>split<CR>", opts)
map("n", "<leader>sc", "<C-w>c", opts)
map("n", "<leader>so", "<C-w>o", opts)
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- Leave insert mode
map({ "i", "v" }, "jk", "<ESC>", opts)

-- nvim-tree
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", opts)

-- Buffers
map("n", "<leader>bc", "<cmd>bdelete<CR>", { silent = true, desc = "close the current buffer" })
map("n", "<leader>bo", "<cmd>%bd|e#|bd#<CR>", { silent = true, desc = "close other buffers" })

-- Telescope
map("n", "<C-p>", "<cmd>Telescope find_files<CR>", opts)
map("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", opts)
map("n", "<leader>fs", "<cmd>Telescope live_grep<CR>", opts)
map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", opts)

-- codediff
map("n", "<leader>cd", "<cmd>CodeDiff<CR>", opts)

-- Diagnostics
for _, lhs in ipairs({ "]g", "g]" }) do
    map("n", lhs, function()
        vim.diagnostic.jump({ count = 1, float = true })
    end, { desc = "next diagnostic" })
end
for _, lhs in ipairs({ "[g", "g[" }) do
    map("n", lhs, function()
        vim.diagnostic.jump({ count = -1, float = true })
    end, { desc = "previous diagnostic" })
end
