if vim.g.vscode then return end -- VS Code provides this

-- colorizer
-- The fastest Neovim colorizer
vim.api.nvim_create_autocmd('BufReadPre', {
  once = true,
  callback = function()
    vim.pack.add { 'https://github.com/catgoose/nvim-colorizer.lua' }
  end,
})
