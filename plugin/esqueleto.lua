if vim.g.vscode then return end -- VS Code provides this

-- esqueleto.nvim
-- Reduce your boilerplate code the lazy-bones way
vim.pack.add { 'https://github.com/cvigilv/esqueleto.nvim' }
require('esqueleto').setup {
  patterns = { 'tex', 'julia', 'python', 'matlab' },
}
