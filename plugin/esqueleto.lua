if vim.g.vscode then return end -- VS Code provides this

-- esqueleto.nvim
-- Reduce your boilerplate code the lazy-bones way
vim.pack.add { 'https://github.com/cvigilv/esqueleto.nvim' }
require('esqueleto').setup {
  autouse = false,
  patterns = { 'tex', 'julia', 'python', 'matlab' },
}

-- Preview templates in esqueleto's picker. Esqueleto passes only the template
-- names and no `kind` to vim.ui.select, so match on its prompt and look the
-- file up under skeletons/<file name or filetype>/. Wrap on VimEnter, after
-- telescope-ui-select has replaced vim.ui.select.
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function()
    local ui_select = vim.ui.select
    vim.ui.select = function(items, opts, on_choice)
      if (opts or {}).prompt ~= 'Select skeleton to use:' then
        return ui_select(items, opts, on_choice)
      end

      local actions = require 'telescope.actions'
      local conf = require('telescope.config').values
      local skeletons = vim.fn.stdpath 'config' .. '/skeletons/'
      local dirs = { vim.fn.expand '%:t', vim.bo.filetype }

      require('telescope.pickers')
        .new({}, {
          prompt_title = 'Skeletons',
          finder = require('telescope.finders').new_table {
            results = items,
            entry_maker = function(name)
              local entry = { value = name, display = name, ordinal = name }
              for _, dir in ipairs(dirs) do
                local path = skeletons .. dir .. '/' .. name
                if not entry.path and vim.fn.filereadable(path) == 1 then
                  entry.path = path
                end
              end
              return entry
            end,
          },
          sorter = conf.generic_sorter {},
          previewer = conf.file_previewer {},
          attach_mappings = function(prompt_bufnr)
            actions.select_default:replace(function()
              local entry = require('telescope.actions.state').get_selected_entry()
              actions.close(prompt_bufnr)
              on_choice(entry and entry.value)
            end)
            return true
          end,
        })
        :find()
    end
  end,
})
