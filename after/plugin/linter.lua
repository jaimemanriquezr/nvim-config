if vim.g.vscode then return end -- VS Code provides this

vim.pack.add { 'https://github.com/mfussenegger/nvim-lint' }
require('lint').linters_by_ft = {
  lua = { 'luacheck' },
}

vim.api.nvim_create_autocmd({ 'BufWritePost' }, {
  callback = function()
    -- try_lint without arguments runs the linters defined in `linters_by_ft`
    require('lint').try_lint()
    -- You can call `try_lint` with a linter name or a list of names to always
    -- run specific linters, independent of the `linters_by_ft` configuration
    -- require('lint').try_lint 'cspell'
  end,
})
