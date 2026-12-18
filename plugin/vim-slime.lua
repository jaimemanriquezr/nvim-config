if vim.g.vscode then return end -- VS Code provides this

-- vim-slime
-- A vim plugin to give you some slime. (Emacs)
vim.g.slime_target = 'tmux'
vim.g.slime_no_mappings = true
vim.pack.add { 'https://github.com/jpalardy/vim-slime' }

vim.g.slime_input_pid = false
vim.g.slime_suggest_default = true
vim.g.slime_menu_config = false
vim.g.slime_neovim_ignore_unlisted = false
-- options not set here are g:slime_neovim_menu_order, g:slime_neovim_menu_delimiter, and g:slime_get_jobid
-- see the documentation above to learn about those options

-- called MotionSend but works with textobjects as well
vim.keymap.set('n', 'gz', '<Plug>SlimeMotionSend', { remap = true, silent = false })
vim.keymap.set('n', 'gzz', '<Plug>SlimeLineSend', { remap = true, silent = false })
vim.keymap.set('x', 'gz', '<Plug>SlimeRegionSend', { remap = true, silent = false })
vim.keymap.set('n', 'gzc', '<Plug>SlimeSendCell', { remap = true, silent = false })
vim.keymap.set('n', 'gzC', '<Plug>SlimeConfig', { remap = true, silent = false })
