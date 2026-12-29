return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		local parsers = {
			"c",
			"cpp",
			"dockerfile",
			"go",
			"gomod",
			"haskell",
			"json",
			"julia",
			"lean",
			"lua",
			"markdown",
			"markdown_inline",
			"meson",
			"python",
			"query",
			"vim",
			"vimdoc",
			"yaml",
		}

		for _, parser in ipairs(parsers) do
			ts.install(parser)
		end

		local patterns = {}
		for _, parser in ipairs(parsers) do
			local parser_patterns = vim.treesitter.language.get_filetypes(parser)
			for _, pp in pairs(parser_patterns) do
				table.insert(patterns, pp)
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = patterns,
			callback = function()
				vim.treesitter.start()
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
