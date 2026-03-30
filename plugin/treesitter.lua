--- nvim-treesitter
--- Highlight, edit, and navigate code
vim.pack.add { 'https://github.com/nvim-treesitter/nvim-treesitter' }
require('nvim-treesitter').setup {
  build = ':TSUpdate',
}
