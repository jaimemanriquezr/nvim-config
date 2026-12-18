if vim.g.vscode then return end -- VS Code provides this

-- typst.preview.nvim
-- Low latency typst preview for Neovim

vim.pack.add { 'https://github.com/chomosuke/typst-preview.nvim' }
require('typst-preview').setup {
  dependencies_bin = {
    tinymist = 'tinymist',
  },
}
