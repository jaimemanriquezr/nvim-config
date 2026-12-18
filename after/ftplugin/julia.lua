vim.opt_local.colorcolumn = '92'
vim.keymap.set('n', '<C-[>', '<Plug>SlimeLineSend', { desc = 'Run Julia line', buffer = true })
vim.keymap.set('x', '<C-[>', '<Plug>SlimeRegionSend', { desc = 'Run Julia region', buffer = true })
