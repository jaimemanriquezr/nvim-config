-- vim.treesitter.start()

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.colorcolumn = '72'

vim.keymap.set('n', '<leader>R', ':w | python %<CR>', { desc = 'Run Python script', silent = true })

-- local cmd = require('util').create_cmd
-- cmd('Run', '<leader>R', ':w | python %<CR>')
