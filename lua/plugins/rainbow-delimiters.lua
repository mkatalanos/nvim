return {
	"HiPhish/rainbow-delimiters.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	init = function()
		vim.g.rainbow_delimiters = {
			blacklist = { "vim", "lua" },
		}
	end,
}
