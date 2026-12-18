-- vim.treesitter.start()

vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.expandtab = true
vim.opt_local.colorcolumn = '72'

vim.keymap.set('n', '<leader>R', ':w | !python %<CR>', { desc = 'Run Python script', silent = true, buffer = true })
-- vim.g.slime_python_ipython = 1
vim.b.slime_bracketed_paste = 1
