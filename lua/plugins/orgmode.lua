-- orgmode
-- https://github.com/nvim-orgmode/orgmode
-- Orgmode clone written in Lua for Neovim 0.11.0+
return {
  'nvim-orgmode/orgmode',
  event = 'VeryLazy',
  ft = { 'org' },
  config = function()
    -- Setup orgmode
    require('orgmode').setup({
      org_agenda_files = '~/orgfiles/**/*',
      org_default_notes_file = '~/orgfiles/refile.org',
    })

    -- Experimental LSP support
    vim.lsp.enable('org')
  end,
}
