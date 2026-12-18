if vim.g.vscode then
  vim.keymap.set('i', '<C-z>', '<C-c>')
end

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

vim.keymap.set('n', '<A-t>', ':80vsplit | terminal <CR>', { desc = 'Split window and open terminal' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.keymap.set('t', '<A-t>', '<C-\\><C-n>:q!<CR>', { desc = 'Close terminal if open' })
vim.keymap.set('t', '<A-s>', '<C-\\><C-n>:vsplit<CR>:term<CR>', { desc = 'Split into new terminal' })

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('t', '<A-h>', '<C-\\><C-n><C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('t', '<A-l>', '<C-\\><C-n><C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('t', '<A-j>', '<C-\\><C-n><C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('t', '<A-k>', '<C-\\><C-n><C-w><C-k>', { desc = 'Move focus to the upper window' })

-- VS Code: route window moves, pickers and LSP actions to VS Code commands
if vim.g.vscode then
  local vscode = require 'vscode'
  vim.notify = vscode.notify

  local function act(keys, command, desc, mode)
    vim.keymap.set(mode or 'n', keys, function() vscode.action(command) end, { desc = desc })
  end

  act('<C-h>', 'workbench.action.navigateLeft', 'Move focus to the left group')
  act('<C-l>', 'workbench.action.navigateRight', 'Move focus to the right group')
  act('<C-j>', 'workbench.action.navigateDown', 'Move focus to the lower group')
  act('<C-k>', 'workbench.action.navigateUp', 'Move focus to the upper group')

  act('<leader>sf', 'workbench.action.quickOpen', '[S]earch [F]iles')
  act('<leader>sg', 'workbench.action.findInFiles', '[S]earch by [G]rep')
  vim.keymap.set('n', '<leader>sw', function()
    vscode.action('workbench.action.findInFiles', { args = { query = vim.fn.expand '<cword>' } })
  end, { desc = '[S]earch current [W]ord' })
  act('<leader>sd', 'workbench.actions.view.problems', '[S]earch [D]iagnostics')
  act('<leader>sk', 'workbench.action.openGlobalKeybindings', '[S]earch [K]eymaps')
  act('<leader>ss', 'workbench.action.showCommands', '[S]earch [S]elect command')
  act('<leader>s.', 'workbench.action.openRecent', '[S]earch Recent Files')
  act('<leader><leader>', 'workbench.action.showAllEditors', '[ ] Find existing buffers')
  act('<leader>/', 'actions.find', '[/] Search in current buffer')

  act('gr', 'editor.action.goToReferences', '[G]oto [R]eferences')
  act('gI', 'editor.action.goToImplementation', '[G]oto [I]mplementation')
  act('<leader>D', 'editor.action.goToTypeDefinition', 'Type [D]efinition')
  act('<leader>ds', 'workbench.action.gotoSymbol', '[D]ocument [S]ymbols')
  act('<leader>ws', 'workbench.action.showAllSymbols', '[W]orkspace [S]ymbols')
  act('<leader>rn', 'editor.action.rename', '[R]e[n]ame')
  act('<leader>ca', 'editor.action.quickFix', '[C]ode [A]ction', { 'n', 'x' })
  act('<leader>q', 'workbench.actions.view.problems', 'Open diagnostic list')
end
