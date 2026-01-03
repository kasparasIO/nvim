vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
    ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
  },
  paste = {
    ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
    ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
  },
}

vim.opt.termguicolors = true
vim.o.showmode = false

vim.o.breakindent = true
vim.o.undofile = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.updatetime = 250
vim.o.timeoutlen = 300

vim.opt.cmdheight = 0
vim.o.showmode = false

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.expandtab = true
vim.opt.fillchars = { eob = " " }

vim.opt.wrap = true
vim.opt.breakindent = true

vim.o.scrolloff = 16
vim.o.cursorline = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.cmd("set whichwrap+=<,>,[,],h,l")

vim.g.have_nerd_font = true

