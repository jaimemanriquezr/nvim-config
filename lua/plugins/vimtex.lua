-- vimtex
-- https://github.com/lervag/vimtex
-- A modern Vim and neovim filetype plugin for LaTeX files

return {
  'lervag/vimtex',
  lazy = false, -- we don't want to lazy load VimTeX
  -- tag = "v2.15", -- uncomment to pin to a specific release
  init = function()
    -- VimTeX configuration goes here, e.g.
    vim.g.vimtex_quickfix_autoclose_after_keystrokes = 1
    vim.g.vimtex_quickfix_open_on_warning = 0

    vim.g.vimtex_view_general_viewer = 'okular'
    vim.g.vimtex_view_general_options = '--unique file:@pdf#src:@line@tex'

    vim.g.vimtex_compiler_method = 'latexmk'

    if jit.os == "OSX" then
    vim.g.vimtex_view_method = 'skim'
    -- vim.g.vimtex_view_skim_activate = 1
    -- vim.g.vimtex_view_skim_sync = 1
    -- vim.g.vimtex_view_skim_reading_bar = 1
    else
    vim.g.vimtex_view_method = 'zathura_simple'
    -- vim.g.vimtex_view_zathura_use_synctex = 0
    end
  end,
}
