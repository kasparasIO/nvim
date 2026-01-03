vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "Y", '"+y$', { noremap = true })
vim.keymap.set("v", "Y", '"+y', { noremap = true })

vim.keymap.set('n', '<C-1>', '<Cmd>BufferLineGoToBuffer 1<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-2>', '<Cmd>BufferLineGoToBuffer 2<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-3>', '<Cmd>BufferLineGoToBuffer 3<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-4>', '<Cmd>BufferLineGoToBuffer 4<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-5>', '<Cmd>BufferLineGoToBuffer 5<CR>', { noremap = true, silent = true })

vim.keymap.set('n', '<Tab>', '<Cmd>BufferLineCycleNext<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<S-Tab>', '<Cmd>BufferLineCyclePrev<CR>', { noremap = true, silent = true })


vim.keymap.set('n', '<C-w>', '<Cmd>bdelete<CR>', { noremap = true, silent = true })


