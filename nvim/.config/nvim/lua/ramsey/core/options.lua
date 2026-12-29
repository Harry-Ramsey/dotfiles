-- Appearance
vim.opt.colorcolumn = '80'
vim.opt.cursorline = true
vim.opt.listchars = { tab = '→ ', space = '·' }
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.showmode = false
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"

-- Clipboard
vim.opt.clipboard:append('unnamedplus')
vim.g.clipboard = 'osc52'

-- Editing
vim.opt.confirm = true
vim.opt.undofile = true
vim.opt.virtualedit = "block"

-- Indentation
vim.opt.expandtab = true
vim.opt.list = true
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.softtabstop = 4
vim.opt.tabstop = 4

-- Keybinds
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Responsiveness
vim.opt.timeoutlen = 400
vim.opt.updatetime = 2000

-- Searching
vim.opt.ignorecase = true
vim.opt.inccommand = "split"
vim.opt.smartcase = true

-- Window management
vim.opt.splitbelow = true
vim.opt.splitkeep = "screen"
vim.opt.splitright = true

-- Custom Appearance
vim.api.nvim_set_hl(0, "LineNr", { fg='#808080' })
vim.api.nvim_set_hl(0, "LineNrAbove", { fg='#808080' })
vim.api.nvim_set_hl(0, "LineNrBelow", { fg='#808080' })
