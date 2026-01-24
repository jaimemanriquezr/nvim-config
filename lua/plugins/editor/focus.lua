-- focus
-- https://github.com/nvim-focus/focus.nvim
-- Auto-Focusing and Auto-Resizing Splits/Windows for Neovim written in Lua. A full suite of window management enhancements. Vim splits on steroids!

return {
	'nvim-focus/focus.nvim',
	version = '*',
	config = function()
		require("focus").setup({
			enable = false,
		})
	end
}
