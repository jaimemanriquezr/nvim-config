-- vim.treesitter.start()

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.colorcolumn = '72'

vim.keymap.set('n', '<leader>R', ':w | python %<CR>', { desc = 'Run Python script', silent = true })
-- vim.g.slime_python_ipython = 1
vim.b.slime_bracketed_paste = 1

-- local cmd = require('util').create_cmd
-- cmd('Run', '<leader>R', ':w | python %<CR>')
