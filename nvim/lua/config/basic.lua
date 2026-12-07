-- Files
vim.o.fileencoding = "utf-8"
vim.o.writebackup = false
vim.o.swapfile = false
vim.o.updatetime = 200

-- Editing
vim.o.scrolloff = 8
vim.o.smartindent = true
vim.o.shiftround = true
vim.o.whichwrap = "<,>,[,]"
vim.o.mouse = "a"
vim.o.timeoutlen = 200

-- Indentation
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false

-- Display
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = "yes"
vim.o.wrap = false
vim.o.termguicolors = true
vim.o.cmdheight = 0
vim.o.showtabline = 0
vim.o.showmode = false
vim.o.pumheight = 20
vim.o.pumblend = 10
vim.opt.shortmess:append("c")
vim.opt.guicursor = "n-v-c-i:block"

-- Splits
vim.o.splitbelow = true
vim.o.splitright = true

-- Completion
vim.o.completeopt = "menu,menuone,noselect,noinsert"

-- Clipboard
vim.opt.clipboard = "unnamedplus"
