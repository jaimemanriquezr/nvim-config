-- mason
-- Portable package manager for Neovim that runs everywhere Neovim runs. Easily install and manage LSP servers, DAP servers, linters, and formatters.
vim.pack.add { { src = 'https://github.com/mason-org/mason.nvim', name = 'mason' } }
require('mason').setup {
  opts = {
    ui = {
      icons = {
        package_installed = '✓',
        package_pending = '➜',
        package_uninstalled = '✗',
      },
    },
  },
}
