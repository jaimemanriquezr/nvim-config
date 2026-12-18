if vim.g.vscode then return end -- VS Code provides this

-- LuaSnip
-- Snippet engine
vim.pack.add { 'https://github.com/L3MON4D3/LuaSnip' }

local luasnip = require 'luasnip'
luasnip.config.setup { store_selection_keys = '<Tab>' }

vim.keymap.set({ 'i', 's' }, '<C-l>', function()
  if luasnip.expand_or_locally_jumpable() then
    luasnip.expand_or_jump()
  end
end, { desc = 'LuaSnip: expand or jump forward' })
vim.keymap.set({ 'i', 's' }, '<C-h>', function()
  if luasnip.locally_jumpable(-1) then
    luasnip.jump(-1)
  end
end, { desc = 'LuaSnip: jump backward' })
