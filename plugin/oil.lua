if vim.g.vscode then return end -- VS Code provides this

-- oil
-- Neovim file explorer: edit your filesystem like a buffer
vim.pack.add { 'https://github.com/stevearc/oil.nvim' }
require('oil').setup()
vim.keymap.set('n', '<c-->', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
