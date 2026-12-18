if vim.g.vscode then return end -- VS Code provides this

-- texpresso.vim
-- Neovim mode for TeXpresso
vim.pack.add { 'https://github.com/let-def/texpresso.vim' }
require('texpresso').texpresso_path = '/Users/jaime/Applications/TeXpresso.app/Contents/MacOS/texpresso'
