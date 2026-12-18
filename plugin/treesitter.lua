if vim.g.vscode then return end -- VS Code provides this

-- nvim-treesitter
-- Highlight, edit, and navigate code
vim.pack.add { 'https://github.com/nvim-treesitter/nvim-treesitter' }
require('nvim-treesitter').setup {
  build = ':TSUpdate',
  install_dir = vim.fn.stdpath 'data' .. '/site',
}
