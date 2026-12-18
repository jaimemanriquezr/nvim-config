-- vimtex
-- A modern Vim and neovim filetype plugin for LaTeX files
vim.pack.add { { src = 'https://github.com/lervag/vimtex', name = 'vimtex' } }

-- VS Code: keep motions and text objects; LaTeX Workshop compiles, views and folds
if vim.g.vscode then
  vim.g.vimtex_compiler_enabled = 0
  vim.g.vimtex_view_enabled = 0
  vim.g.vimtex_quickfix_enabled = 0
  vim.g.vimtex_fold_enabled = 0
  vim.g.vimtex_toc_enabled = 0
  return
end
-- VimTeX configuration goes here, e.g.
vim.g.vimtex_quickfix_autoclose_after_keystrokes = 1
vim.g.vimtex_quickfix_open_on_warning = 0

vim.g.vimtex_view_general_viewer = 'okular'
vim.g.vimtex_view_general_options = '--unique file:@pdf#src:@line@tex'

vim.g.vimtex_compiler_method = 'latexmk'

vim.g.vimtex_fold_enabled = 1
vim.o.foldlevelstart = 99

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

vim.cmd [[
  function! VimtexEnvFoldText(line, level) abort
    " Extract environment name
    let l:env = matchstr(a:line, '\\begin{\zs[^}]*\ze}')

    " Extract inline comment from the \begin{} line
    " \\\@<!% matches a % not preceded by \ (so \% is not treated as comment)
    let l:comment = matchstr(a:line, '\\\@<!%\s*\zs.*')

    " Search for \label{} but only at depth 1 (not inside nested environments)
    let l:label = ''
    let l:depth = 1
    for l:lnum in range(v:foldstart + 1, v:foldend - 1)
      let l:l = getline(l:lnum)
      if l:l =~ '\\begin{'
        let l:depth += 1
      elseif l:l =~ '\\end{'
        let l:depth -= 1
      elseif l:depth == 1
        let l:m = matchstr(l:l, '\\label{\zs[^}]*\ze}')
        if !empty(l:m)
          let l:label = l:m
          break
        endif
      endif
    endfor

    " Build fold text
    let l:text = repeat(' ', a:level - 1) . '\begin{' . l:env . '}'
    if !empty(l:comment)
      let l:text .= ' % ' . l:comment
    endif
    if !empty(l:label)
      let l:text .= ' (' . l:label . ')'
    endif
    return l:text
  endfunction

  let g:vimtex_fold_types = {
    \ 'envs': { 'text': function('VimtexEnvFoldText') }
  \ }
]]

-- vim.g.vimtex_toc_custom_matchers = { {
--   title = 'Section',
--   re = '\v^s*\\sectionname',
-- } }
require('luasnip-latex-snippets').setup()
-- require('luasnip').config.setup { enable_autosnippets = true }
