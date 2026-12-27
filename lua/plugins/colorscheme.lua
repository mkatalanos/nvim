-- Gotham
local Gotham = {
	"whatyouhide/vim-gotham",
	name = "Gotham",
	priority = 1000,
	lazy = false,
	config = function()
		vim.cmd.colorscheme("gotham256")
	end,
}

-- Nordtheme
local Nord = {
	"nordtheme/vim",
	name = "Nord",
	priority = 1000,
	lazy = false,
	config = function()
		vim.cmd.colorscheme("nord")
	end,
}

-- Kanagawa
local Kanagawa = {
	"rebelot/kanagawa.nvim",
	priority = 1000,
	lazy = false,
	config = function()
		require("kanagawa").setup({
			compile = true,
			overrides = function(_)
				-- Match nvim-cmp colours
				local hl = {
					-- Match  cmp.config.window.bordered() windows.
					BlinkCmpMenu = { link = "Normal" },
					BlinkCmpMenuBorder = { link = "FloatBorder" },
					BlinkCmpMenuSelection = { link = "Visual" },
					BlinkCmpDoc = { link = "Normal" },
					BlinkCmpDocBorder = { link = "FloatBorder" },
					BlinkCmpDocSeparator = { link = "FloatBorder" },
					BlinkCmpDocCursorLine = { link = "Visual" },

					-- Completion text: reuse Kanagawa's nvim-cmp definitions.
					BlinkCmpLabel = { link = "CmpItemAbbr" },
					BlinkCmpLabelDeprecated = { link = "CmpItemAbbrDeprecated" },
					BlinkCmpLabelMatch = { link = "CmpItemAbbrMatch" },
					BlinkCmpLabelDetail = { link = "CmpItemMenu" },
					BlinkCmpLabelDescription = { link = "CmpItemMenu" },
					BlinkCmpSource = { link = "CmpItemMenu" },
					BlinkCmpGhostText = { link = "CmpGhostText" },

					-- Fallback for completion kinds.
					BlinkCmpKind = { link = "CmpItemKindDefault" },

					-- Scrollbars.
					BlinkCmpScrollBarThumb = { link = "PmenuThumb" },
					BlinkCmpScrollBarGutter = { link = "PmenuSbar" },

					-- Give the separate signature window the same window styling.
					BlinkCmpSignatureHelp = { link = "Normal" },
					BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
					BlinkCmpSignatureHelpActiveParameter = {
						link = "LspSignatureActiveParameter",
					},
				}

				-- Reuse the corresponding nvim-cmp colour for every standard LSP kind.
				for kind in pairs(vim.lsp.protocol.CompletionItemKind) do
					if type(kind) == "string" then
						hl["BlinkCmpKind" .. kind] = {
							link = "CmpItemKind" .. kind,
						}
					end
				end

				return hl
			end,
		})

		local dark = true
		local switch_theme = function()
			if dark then
				vim.cmd.colorscheme("kanagawa-lotus")
				dark = false
			else
				vim.cmd.colorscheme("kanagawa")
				dark = true
			end
		end
		vim.api.nvim_create_user_command("SwitchTheme", switch_theme, {})
		vim.cmd.colorscheme("kanagawa")
	end,
}

-- Catppuccin
local Catppuccin = {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	lazy = false,
	config = function()
		vim.cmd.colorscheme("catppuccin-mocha")
		-- vim.o.background="light"
	end,
}

-- Gruvbox
local Gruvbox = {
	"ellisonleao/gruvbox.nvim",
	priority = 1000,
	lazy = false,
	config = function()
		require("gruvbox")
		vim.o.background = "dark"
		vim.cmd.colorscheme("gruvbox")
	end,
}

-- Solarized Dark
local Solarized = {
	"ishan9299/nvim-solarized-lua",
	priority = 1000,
	lazy = false,
	config = function()
		vim.cmd.colorscheme("solarized")
	end,
}

-- OneDark
local OneDark = {
	"navarasu/onedark.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("onedark").setup({
			-- style = ''
		})
		require("onedark").load()
	end,
}

local Moonfly = {
	"bluz71/vim-moonfly-colors",
	name = "moonfly",
	lazy = false,
	priority = 1000,
	config = function()
		vim.cmd.colorscheme("moonfly")
	end,
}

return Kanagawa
