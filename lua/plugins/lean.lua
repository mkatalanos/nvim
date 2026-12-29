return {
	"Julian/lean.nvim",
	event = { "BufReadPre *.lean", "BufNewFile *.lean" },

	dependencies = {
		"nvim-telescope/telescope.nvim",
	},

	init = function()
		---@type lean.Config
		vim.g.lean_config = { -- see the manual for full configuration options
			mappings = true,
		}
	end,
}
