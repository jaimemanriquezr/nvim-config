-- neo-tree
-- Neo-tree is a Neovim plugin to browse the file system
vim.pack.add {
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    name = 'neo-tree',
    version = vim.version.range '3',
  },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

-- vim.keymap.set('n', '/', ':Neotree toggle current reveal_force_cwd<CR>')
vim.keymap.set('n', 'gd', '<cmd>Neotree float reveal_file=<cfile> reveal_force_cwd<CR>')
vim.keymap.set('n', '<leader>b', '<cmd>Neotree toggle show buffers right<CR>')
vim.keymap.set('n', '<leader>s', '<cmd>Neotree float git_status<CR>')
vim.keymap.set('n', '\\', function()
  local reveal_file = vim.fn.expand '%:p'
  if reveal_file == '' then
    reveal_file = vim.fn.getcwd()
  else
    local f = io.open(reveal_file, 'r')
    if f then
      f.close(f)
    else
      reveal_file = vim.fn.getcwd()
    end
  end
  require('neo-tree.command').execute {
    action = 'focus', -- OPTIONAL, this is the default value
    source = 'filesystem', -- OPTIONAL, this is the default value
    position = 'left', -- OPTIONAL, this is the default value
    reveal_file = reveal_file, -- path to file or folder to reveal
    reveal_force_cwd = true, -- change cwd without asking if needed
  }
end, { desc = 'Open neo-tree at current file or working directory' })
require('neo-tree').setup {
  -- filesystem = {
  window = {
    position = 'left',
    width = 20,
    mappings = {
      ['\\'] = 'close_window',
      ['e'] = function()
        vim.api.nvim_exec('Neotree focus filesystem', true)
      end,
      ['b'] = function()
        vim.api.nvim_exec('Neotree focus buffers', true)
      end,
    },
  },
  -- },
  source_selector = {
    winbar = false,
    statusline = false,
  },
}
