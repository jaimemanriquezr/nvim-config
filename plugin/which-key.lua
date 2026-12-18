if vim.g.vscode then return end -- VS Code provides this

-- which-key
-- Useful plugin to show pending keybinds
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function()
    vim.pack.add { 'https://github.com/folke/which-key.nvim' }
    require('which-key').setup {
      icons = {
        mappings = vim.g.have_nerd_font,
      },
      spec = {
        { '<leader>c', group = '[C]ode',          mode = { 'n', 'x' } },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>r', group = '[R]ename' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>a', group = '[A]I/Claude Code' },
        { '<leader>h', group = 'Git [H]unk',      mode = { 'n', 'v' } },
      },
    }
  end,
})
