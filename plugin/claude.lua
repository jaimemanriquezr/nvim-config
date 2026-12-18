if vim.g.vscode then return end -- VS Code provides this

-- claude-code
-- 🧩 Claude Code Neovim IDE Extension
vim.pack.add { 'https://github.com/folke/snacks.nvim' }
vim.pack.add { 'https://github.com/coder/claudecode.nvim' }

require('claudecode').setup {
  config = true,
  opts = {
    focus_after_send = true,
  },
  -- `cmd` lets lazy.nvim create command stubs that load the plugin on first use,
  -- so `:ClaudeCode` and friends work on a fresh start. Without it, a keys-only
  -- spec defers loading until a <leader>a* mapping is pressed and the commands
  -- would not exist yet.
  cmd = {
    'ClaudeCode',
    'ClaudeCodeFocus',
    'ClaudeCodeSelectModel',
    'ClaudeCodeAdd',
    'ClaudeCodeSend',
    'ClaudeCodeSendText',
    'ClaudeCodeTreeAdd',
    'ClaudeCodeStatus',
    'ClaudeCodeStart',
    'ClaudeCodeStop',
    'ClaudeCodeOpen',
    'ClaudeCodeClose',
    'ClaudeCodeDiffAccept',
    'ClaudeCodeDiffDeny',
    'ClaudeCodeCloseAllDiffs',
  },
}
local get_selection = function()
  return table.concat(vim.fn.getregion(vim.fn.getpos "'<", vim.fn.getpos "'>", { type = vim.fn.visualmode() }), '\n')
end

local keys = {
  { '<leader>ac', '<cmd>ClaudeCode<cr>',            desc = 'Toggle Claude' },
  { '<leader>af', '<cmd>ClaudeCodeFocus<cr>',       desc = 'Focus Claude' },
  { '<leader>ar', '<cmd>ClaudeCode --resume<cr>',   desc = 'Resume Claude' },
  { '<leader>aC', '<cmd>ClaudeCode --continue<cr>', desc = 'Continue Claude' },
  { '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Select Claude model' },
  { '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>',       desc = 'Add current buffer' },
  { '<leader>as', '<cmd>ClaudeCodeSend<cr>',        mode = 'v',                  desc = 'Send to Claude' },
  {
    '<leader>aS',
    function()
      vim.cmd.ClaudeCodeSendText(get_selection())
    end,
    mode = 'x',
    desc = 'Send to Claude and submit',
  },
  {
    '<leader>as',
    '<cmd>ClaudeCodeTreeAdd<cr>',
    desc = 'Add file',
    ft = { 'NvimTree', 'neo-tree', 'oil', 'minifiles', 'netrw', 'snacks_picker_list' },
  },
  -- Diff management
  { '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Accept diff' },
  { '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>',   desc = 'Deny diff' },
}

for _, key in ipairs(keys) do
  if key.ft then
    -- Buffer-local mapping, only in the listed filetypes
    vim.api.nvim_create_autocmd('FileType', {
      pattern = key.ft,
      callback = function(args)
        vim.keymap.set(key.mode or 'n', key[1], key[2], { desc = key.desc, buffer = args.buf })
      end,
    })
  elseif key[2] then
    vim.keymap.set(key.mode or 'n', key[1], key[2], { desc = key.desc })
  end
end
