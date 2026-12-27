vim.lsp.config.clangd = {
	settings = {
		clangd = {
			arguments = { "--cuda-path=/usr/local/cuda/" },
		},
	},
}

vim.lsp.config.lua_ls = {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = {
				checkThirdParty = false,
				library = {
					"${3rd}/luv/library",
					unpack(vim.api.nvim_get_runtime_file("", true)),
				},
			},
			completion = {
				callSnippet = "Replace",
			},
		},
	},
}
vim.lsp.config.ltex_plus = {
	settings = {
		ltex = {
			language = "en-GB",
			setenceCacheSize = 2000,
			additionalRules = {
				enablePickyRules = true,
				motherTongue = "el-GR",
			},
		},
	},
	-- on_attach = function(_client, _bufnr)
	-- 	require("ltex_extra").setup({
	-- 		load_langs = { "en-GB", "el-GR" },
	-- 		path = vim.fn.stdpath("data") .. "/ltex_extra/",
	-- 	})
	-- end,
}
vim.lsp.config.rust_analyzer = {
	settings = {
		["rust-analyzer"] = {
			check = {
				command = "clippy",
			},
		},
	},
}

vim.lsp.config.pylsp = {
	settings = {
		pylsp = {
			plugins = {
				pycodestyle = {
					ignore = { "W391", "E501" },
					maxLineLength = 88,
				},
			},
		},
	},
}

vim.lsp.config.matlab_ls = {
	settings = {
		MATLAB = {
			indexWorkspace = true,
			installPath = "/usr/local/MATLAB/R2025b/",
			matlabConnectionTiming = "onStart",
			telemetry = false,
		},
	},
}

vim.lsp.enable({
	"clangd",
	"lua_ls",
	"pylsp",
	"ltex_plus",
	"rust_analyzer",
	"gopls",
	"yamlls",
	"mesonlsp",
	"matlab_ls",
	"julials",
	"texlab",
	"zls",
	"hls",
})

vim.lsp.inlay_hint.enable(true)
