-- lazygit
-- Plugin for calling lazygit from within neovim
vim.pack.add {
  {
    src = 'https://github.com/kdheepak/lazygit.nvim',
    data = {
      cmd = {
        'LazyGit',
        'LazyGitConfig',
        'LazyGitCurrentFile',
        'LazyGitFilter',
        'LazyGitFilterCurrentFile',
      },
    },
  },
}
vim.keymap.set('n', '<leader>lg', '<cmd>LazyGit<CR>', { desc = 'LazyGit' })
