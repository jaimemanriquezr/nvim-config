vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.expandtab = true

vim.keymap.set('n', '<F9>', ':w | !clear; asy %<CR>', { desc = 'Compile Asymptote figure', buffer = true })

local group = vim.api.nvim_create_augroup('asy-compile', { clear = false })
vim.api.nvim_clear_autocmds { group = group, buffer = 0 }
vim.api.nvim_create_autocmd({ 'BufWritePost' }, {
  group = group,
  buffer = 0,
  command = '!asy -o "%:p:h/" %',
})
