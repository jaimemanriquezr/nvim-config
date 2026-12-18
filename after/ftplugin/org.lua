if vim.g.vscode then return end -- orgmode is not loaded in VS Code

vim.pack.add { 'https://github.com/nvim-orgmode/orgmode', 'https://github.com/akinsho/org-bullets.nvim' }
if not require('orgmode').is_setup_called() then
  require('orgmode').setup {
    org_agenda_files = '~/orgfiles/**/*',
    org_default_notes_file = '~/orgfiles/refile.org',
  }
  require('org-bullets').setup()
  -- orgmode was added after ftplugins ran for this buffer; source its ftplugin now
  -- (Nvim's bundled org ftplugin already set did_ftplugin, which makes orgmode's bail)
  vim.b.did_ftplugin = nil
  vim.cmd.runtime 'ftplugin/org.lua'
end
-- Experimental LSP support
vim.lsp.enable 'org'
