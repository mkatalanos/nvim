return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = {
		{
			"L3MON4D3/LuaSnip",
			version = "v2.*",
			build = vim.fn.executable("make") == 1 and "make install_jsregexp" or nil,
		},
		"onsails/lspkind.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = {
			preset = "default",
			["<Tab>"] = { "select_and_accept", "fallback" },

			["<C-k>"] = {
				function()
					local luasnip = require("luasnip")
					if luasnip.expand_or_locally_jumpable() then
						luasnip.expand_or_jump()
					end
					return true
				end,
			},

			["<C-j>"] = {
				function()
					local luasnip = require("luasnip")
					if luasnip.locally_jumpable(-1) then
						luasnip.jump(-1)
					end
					return true
				end,
			},
		},

		appearance = {
			nerd_font_variant = "normal",
		},

		completion = {
			list = {
				selection = {
					preselect = true,
					auto_insert = false,
				},
			},
			accept = { auto_brackets = { enabled = false } },
			documentation = { auto_show = true, auto_show_delay_ms = 500 },
			menu = {
				draw = {
					columns = { { "kind_icon" }, { "label" }, { "kind" } },

					components = {
						label = {
							width = { max = 50 },
						},

						kind = {
							text = function(ctx)
								return "(" .. ctx.kind .. ")"
							end,
						},

						kind_icon = {
							text = function(ctx)
								local icon = ctx.kind_icon

								if ctx.source_id == "path" then
									local dev_icon = require("nvim-web-devicons").get_icon(ctx.label)
									icon = dev_icon or icon
								else
									icon = require("lspkind").symbol_map[ctx.kind] or icon
								end

								return icon .. ctx.icon_gap
							end,

							highlight = function(ctx)
								if ctx.source_id == "path" then
									local dev_icon, dev_hl = require("nvim-web-devicons").get_icon(ctx.label)

									if dev_icon then
										return dev_hl
									end
								end

								return ctx.kind_hl
							end,
						},
					},
				},
			},
		},

		sources = { default = { "lsp", "path", "snippets" } },
		signature = { enabled = true },
		snippets = { preset = "luasnip" },
		cmdline = { enabled = false },
		term = { enabled = false },
	},
	opts_extend = { "sources.default" },
}
