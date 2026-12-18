if vim.g.vscode then return end -- VS Code provides this

vim.pack.add { 'https://github.com/nvim-orgmode/orgmode', 'https://github.com/akinsho/org-bullets.nvim' }
-- Setup orgmode
require('orgmode').setup {
  org_agenda_files = '~/orgfiles/**/*',
  org_default_notes_file = '~/orgfiles/refile.org',
}
require('org-bullets').setup()

-- Experimental LSP support
-- vim.lsp.enable 'org'
