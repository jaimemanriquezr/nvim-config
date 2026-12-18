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

-- Snippets in the completion popup. Native completion has no snippet source, so
-- list LuaSnip's triggers through a 'complete' function, matched ignoring case,
-- and expand the accepted one.
function _G.luasnip_complete(findstart, base)
  if findstart == 1 then
    local line = vim.api.nvim_get_current_line():sub(1, vim.api.nvim_win_get_cursor(0)[2])
    local start = vim.fn.match(line, [[\k*$]])
    -- No snippets while typing a command such as \alpha.
    return line:sub(start, start) == '\\' and -2 or start
  end
  local items = {}
  if base == '' then
    return items
  end
  for _, ft in ipairs(require('luasnip.util.util').get_snippet_filetypes()) do
    for _, snip in ipairs(luasnip.get_snippets(ft)) do
      if not snip.hidden and not snip.regTrig and vim.startswith(snip.trigger:lower(), base:lower()) then
        items[#items + 1] = { word = snip.trigger, menu = snip.name, kind = 'Snippet', icase = 1, dup = 1, user_data = 'luasnip' }
      end
    end
  end
  return items
end

vim.api.nvim_create_autocmd('CompleteDone', {
  callback = function()
    if vim.v.event.reason == 'accept' and vim.v.completed_item.user_data == 'luasnip' then
      vim.schedule(luasnip.expand)
    end
  end,
})

-- Show the popup while typing, from the omnifunc (LSP, vimtex) and the snippets.
vim.o.autocomplete = true
vim.o.complete = 'o,Fv:lua.luasnip_complete'

-- <Tab> accepts the selected item, or the first one if none is selected.
vim.keymap.set('i', '<Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return vim.fn.complete_info({ 'selected' }).selected == -1 and '<C-n><C-y>' or '<C-y>'
  elseif vim.snippet.active { direction = 1 } then
    return '<Cmd>lua vim.snippet.jump(1)<CR>'
  end
  return '<Tab>'
end, { expr = true, desc = 'Accept completion, jump in snippet, or insert a tab' })
