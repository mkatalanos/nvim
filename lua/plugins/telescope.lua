---@type LazyPluginSpec
return {
	"nvim-telescope/telescope.nvim",
	branch = "next",
	version = false,
	event = "VimEnter",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"nvim-telescope/telescope-bibtex.nvim",
	},
	config = function()
		local api = vim.api
		local telescope = require("telescope")
		local actions = require("telescope.actions")
		local builtin = require("telescope.builtin")

		telescope.setup({
			defaults = {
				mappings = {
					i = {
						["<Esc>"] = actions.close,
					},
				},
			},
			pickers = {
				ui_select = require("telescope.themes").get_dropdown(),
				buffers = {
					mappings = {
						i = {
							["<C-d>"] = actions.delete_buffer,
						},
					},
				},
			},
			extensions = {
				bibtex = {
					depth = 2,
					search_keys = { "title", "year", "author" },
					context = true,
					context_fallback = true,
					custom_formats = {
						{ id = "latex", cite_marker = "\\autocite{%s}" },
					},
					format = "latex",
				},
			},
		})

		vim.ui.select = telescope.ui_select
		telescope.load_extension("bibtex")

		-- General Telescope mappings
		vim.keymap.set("n", "<Leader>fh", builtin.help_tags, { desc = "[F]uzzy search [H]elp" })
		vim.keymap.set("n", "<Leader>fm", builtin.keymaps, { desc = "[F]uzzy search key[M]aps" })
		vim.keymap.set("n", "<Leader>ff", builtin.find_files, { desc = "[F]uzzy search [F]iles" })
		vim.keymap.set("n", "<Leader>ft", builtin.builtin, { desc = "[F]uzzy search [T]elescope" })
		vim.keymap.set("n", "<Leader>fg", builtin.live_grep, { desc = "[F]uzzy search by [G]rep" })
		vim.keymap.set("n", "<Leader>fd", builtin.diagnostics, { desc = "[F]uzzy search [D]iagnostics" })
		vim.keymap.set("n", "<Leader>f.", builtin.oldfiles, { desc = "[F]uzzy search recent files" })
		vim.keymap.set("n", "<Leader>fb", telescope.extensions.bibtex.bibtex, { desc = "[F]uzzy search in [B]ibtex" })
		vim.keymap.set("n", "<Leader><Leader>", builtin.buffers, { desc = "List buffers" })
		vim.keymap.set("n", "<Leader>m", builtin.marks, { desc = "Open [M]arks" })

		vim.keymap.set("n", "<Leader>fn", function()
			builtin.find_files({ cwd = vim.fn.stdpath("config") })
		end, {
			desc = "[F]uzzy [N]eovim files",
		})

		-- Buffer-local LSP mappings that use Telescope.
		local function set_lsp_keymaps(bufnr)
			local function map(keys, func, desc)
				vim.keymap.set("n", keys, func, {
					buf = bufnr,
					desc = "LSP: " .. desc .. " (Telescope)",
				})
			end

			-- Default Neovim key names, with Telescope implementations.
			map("gri", builtin.lsp_implementations, "Go to implementations")
			map("grr", builtin.lsp_references, "Find references")
			map("grt", builtin.lsp_type_definitions, "Go to type definitions")
			map("gO", builtin.lsp_document_symbols, "Document symbols")

			-- Additional navigation/search bindings.
			map("gd", builtin.lsp_definitions, "Go to definitions")
			map("<Leader>sw", builtin.lsp_dynamic_workspace_symbols, "Workspace symbols")
		end

		api.nvim_create_autocmd("LspAttach", {
			group = api.nvim_create_augroup("telescope-lsp-attach", { clear = true }),
			desc = "Configure Telescope LSP mappings",
			callback = function(event)
				set_lsp_keymaps(event.buf)
			end,
		})

		-- Cover buffers whose LSP attached before Telescope loaded.
		vim.schedule(function()
			for _, bufnr in ipairs(api.nvim_list_bufs()) do
				if api.nvim_buf_is_loaded(bufnr) and #vim.lsp.get_clients({ bufnr = bufnr }) > 0 then
					set_lsp_keymaps(bufnr)
				end
			end
		end)
	end,
}
