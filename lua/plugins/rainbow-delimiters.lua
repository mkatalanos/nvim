return {
	"HiPhish/rainbow-delimiters.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	init = function()
		vim.g.rainbow_delimiters = {
			blacklist = { "vim", "vimdoc", "help", "checkhealth","bigfile", "lua" },
		}
	end,
}
