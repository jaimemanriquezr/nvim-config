require('vim._core.ui2').enable {
  enable = not vim.g.vscode, -- Off in VS Code: ui2 hides vscode-neovim's cmdline popup.
  msg = {        -- Options related to the message module.
    ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
    ---or table mapping |ui-messages| kinds, triggers and IDs to a target.
    ---Table keys are are matched as a Lua pattern to the message ID. 'default'
    ---mapping applies to any omitted kind: { default = 'cmd', progress = 'msg' }.
    targets = 'cmd',
    dialog = {        -- Options related to dialog window.
      height = 0.5,   -- Maximum height.
    },
    msg = {           -- Options related to msg window.
      height = 0.5,   -- Maximum height.
    },
    pager = {         -- Options related to message window.
      height = 0.999, -- Maximum height.
    },
  },
}
-- Cmdline message height (% of 'lines') and msg window timeout (ms).
vim.opt.messagesopt:append { 'maxheight:50', 'timeout:4000' }

if vim.loader then
  vim.loader.enable()
end

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

vim.diagnostic.config {
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '',
      [vim.diagnostic.severity.HINT] = '󰌵',
    },
  },
}

require 'config.00_options'
require 'config.10_autocmds'
require 'config.20_keymaps'
require 'config.30_usercmds'

vim.pack.add {
  { src = 'https://github.com/scottmckendry/cyberdream.nvim', name = 'cyberdream' },
  { src = 'https://github.com/catppuccin/nvim',               name = 'catppuccin' },
  { src = 'https://github.com/EdenEast/nightfox.nvim',        name = 'nightfox' },
}
-- vim.cmd.colorscheme 'cyberdream'
vim.cmd.colorscheme 'nightfox'
require('nightfox').setup()
-- vim.cmd.colorscheme 'catppuccin-nvim'

vim.cmd.packadd 'nvim.undotree'
vim.cmd.packadd 'nvim.difftool'

vim.g.python_host_prog = '/Users/jaime/venvs/.nvim-venv/bin/python'
vim.g.python3_host_prog = '/Users/jaime/venvs/.nvim-venv/bin/python3'
