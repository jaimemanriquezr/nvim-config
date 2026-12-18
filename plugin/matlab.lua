if vim.g.vscode then return end -- VS Code provides this

-- matlab.nvim
-- Develop and run MATLAB from nvim
vim.pack.add { 'https://github.com/idossha/matlab.nvim' }
require('matlab').setup {
  -- MATLAB executable path (auto-detected if in PATH)
  executable = 'matlab',

  -- Tmux pane configuration
  panel_size = 50,
  panel_size_type = 'percentage',
  tmux_pane_direction = 'right',
  tmux_pane_focus = true,

  -- Behavior
  auto_start = false,
  default_mappings = true,
  minimal_notifications = true,

  -- Environment variables (useful for Linux)
  environment = {
    -- LD_LIBRARY_PATH = '/usr/local/lib',
    -- DISPLAY = ':0',
  },

  -- Debug logging
  debug = true,
}
-- The plugin stops its tmux server on every exit, which errors outside tmux
-- (including vscode-neovim); keep that hook only inside a tmux session.
vim.api.nvim_clear_autocmds { group = 'matlab_nvim', event = 'VimLeave' }
if vim.env.TMUX and vim.env.TMUX ~= '' then
  vim.api.nvim_create_autocmd('VimLeave', { group = 'matlab_nvim', command = 'MatlabStopServer' })
end
vim.keymap.set('n', '<leader>ms', '<CMD>MatlabStartServer<CR>', { desc = 'MATLAB: Start server', silent = true })
