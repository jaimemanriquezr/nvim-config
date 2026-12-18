if vim.g.vscode then return end -- VS Code provides this

-- web-devicons
-- Provides Nerd Font icons (glyphs) for use by neovim plugins
vim.pack.add { 'https://github.com/nvim-tree/nvim-web-devicons' }
require('nvim-web-devicons').setup {
  override = {
    zsh = {
      icon = '',
      color = '#428850',
      cterm_color = '61',
      name = 'Zsh',
    },
  },
  color_icons = true,
  default = true,
  strict = true,
  variant = 'light|dark',
  override_by_filename = {
    ['.gitignore'] = {
      icon = '',
      color = '#f1502f',
      name = 'Gitignore',
    },
  },
  override_by_extension = {
    ['log'] = {
      icon = '',
      color = '#81e043',
      name = 'Log',
    },
    ['m'] = {
      icon = '',
      color = '#f37340',
      name = 'MATLAB',
    },
    ['mat'] = {
      icon = '',
      color = '#f3e940',
      name = 'MATFile',
    },
  },
  override_by_operating_system = {
    ['apple'] = {
      icon = '',
      color = '#A2AAAD',
      cterm_color = '248',
      name = 'Apple',
    },
  },
}
