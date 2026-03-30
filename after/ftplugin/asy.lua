vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true

vim.o.cmdheight = 3
vim.keymap.set('n', '<F9>', ':w | !clear; asy %<CR>', { desc = 'Compile Asymptote figure' })

vim.api.nvim_create_autocmd({'BufWritePost'}, {
	pattern = {'*.asy'},
	command = '!asy -o "%:p:h/" %',
})
