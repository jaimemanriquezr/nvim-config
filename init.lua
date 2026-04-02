if vim.loader then
  vim.loader.enable()
end

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

vim.diagnostic.config {
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '',
      [vim.diagnostic.severity.HINT] = '󰌵',
    },
  },
}

require 'config.00_options'
require 'config.10_autocmds'
require 'config.20_keymaps'

vim.pack.add { { src = 'https://github.com/scottmckendry/cyberdream.nvim', name = 'cyberdream' } }
vim.cmd.colorscheme 'cyberdream'
