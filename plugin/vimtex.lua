-- vimtex
-- A modern Vim and neovim filetype plugin for LaTeX files
vim.pack.add { { src = 'https://github.com/lervag/vimtex', name = 'vimtex' } }
-- VimTeX configuration goes here, e.g.
vim.g.vimtex_quickfix_autoclose_after_keystrokes = 1
vim.g.vimtex_quickfix_open_on_warning = 0

vim.g.vimtex_view_general_viewer = 'okular'
vim.g.vimtex_view_general_options = '--unique file:@pdf#src:@line@tex'

vim.g.vimtex_compiler_method = 'latexmk'

if jit.os == 'OSX' then
  vim.g.vimtex_view_method = 'skim'
  -- vim.g.vimtex_view_skim_activate = 1
  -- vim.g.vimtex_view_skim_sync = 1
  -- vim.g.vimtex_view_skim_reading_bar = 1
else
  vim.g.vimtex_view_method = 'zathura_simple'
  -- vim.g.vimtex_view_zathura_use_synctex = 0
end

vim.pack.add {
  'https://github.com/L3MON4D3/LuaSnip',
  'https://github.com/iurimateus/luasnip-latex-snippets.nvim',
  'https://github.com/rafamadriz/friendly-snippets',
}

-- vim.g.vimtex_toc_custom_matchers = { {
--   title = 'Section',
--   re = '\v^s*\\sectionname',
-- } }
require('luasnip-latex-snippets').setup()
-- require('luasnip').config.setup { enable_autosnippets = true }
