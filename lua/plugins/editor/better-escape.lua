-- lua with lazy.nvim
return {
  "max397574/better-escape.nvim",
  config = function()
    require("better_escape").setup{
	default_mappings = false, -- setting this to false removes all the default mappings
	 -- mappings = {
	 -- -- i for insert
	 -- i = {
	 --     j = {
	 -- 	-- These can all also be functions
	 -- 	k = "<Esc>",
	 -- 	j = "<Esc>",
	 --     },
	 -- },
	 -- c = {
	 --     j = {
	 -- 	k = "<C-c>",
	 -- 	j = "<C-c>",
	 --     },
	 -- },
	 -- t = {
	 --     j = {
	 -- 	k = "<C-\\><C-n>",
	 --     },
	 -- },
	 -- v = {
	 --     j = {
	 -- 	k = "<Esc>",
	 --     },
	 -- },
	 -- s = {
	 --     j = {
	 -- 	k = "<Esc>",
	 --     },
	 -- },
	 --    },
    }
  end,
}
