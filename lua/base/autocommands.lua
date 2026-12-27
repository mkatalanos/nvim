local api = vim.api

api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = api.nvim_create_augroup("highlight-on-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op()
	end,
})

api.nvim_create_autocmd("TermOpen", {
	desc = "Make terminal buffers look normal",
	group = api.nvim_create_augroup("custom-term-open", {}),
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.scrolloff = 0

		vim.bo.filetype = "terminal"
	end,
})

---@diagnostic disable: param-type-mismatch, need-check-nil
local function update_lead()
	local lcs = vim.opt_local.listchars:get()
	local tab = vim.fn.str2list(lcs.tab)
	local space = vim.fn.str2list(lcs.multispace or lcs.space)
	local lead = { tab[1] }
	-- local lead = vim.fn.str2list("│")
	for i = 1, vim.bo.tabstop - 1 do
		lead[#lead + 1] = space[i % #space + 1]
	end
	vim.opt_local.listchars:append({ leadmultispace = vim.fn.list2str(lead) })
end
---@diagnostic enable: param-type-mismatch, need-check-nil

api.nvim_create_autocmd("OptionSet", { pattern = { "listchars", "tabstop", "filetype" }, callback = update_lead })
api.nvim_create_autocmd("VimEnter", { callback = update_lead, once = true })

--- LSP autocommands

local lsp = vim.lsp.buf

-- Document Highlight
local lsp_document_highlight_group = api.nvim_create_augroup("lsp-document-highlight", { clear = true })

api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	group = lsp_document_highlight_group,
	callback = function(event)
		local clients = vim.lsp.get_clients({
			bufnr = event.buf,
			method = "textDocument/documentHighlight",
		})

		if #clients > 0 then
			lsp.document_highlight()
		end
	end,
})

api.nvim_create_autocmd({
	"CursorMoved",
	"CursorMovedI",
	"BufLeave",
	"LspDetach",
}, {
	group = lsp_document_highlight_group,
	callback = function(event)
		if api.nvim_buf_is_loaded(event.buf) then
			vim.lsp.util.buf_clear_references(event.buf)
		end
	end,
})

-- Buffer-local setup when a client attaches.
api.nvim_create_autocmd("LspAttach", {
	group = api.nvim_create_augroup("lsp-attach", { clear = true }),
	callback = function(event)
		local bufnr = event.buf
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not client then
			return
		end

		local function map(keys, func, desc)
			vim.keymap.set("n", keys, func, {
				buf = bufnr,
				desc = "LSP: " .. desc,
			})
		end

		map("gD", lsp.declaration, "Go to declaration")
		map("<F2>", lsp.rename, "Rename symbol")
		map("<M-CR>", lsp.code_action, "Code action")
		map("<LocalLeader><F3>", function()
			lsp.format({ bufnr = bufnr })
		end, "Format buffer using LSP")

		if client:supports_method("textDocument/inlayHint", bufnr) then
			api.nvim_buf_create_user_command(bufnr, "ToggleInlay", function()
				local filter = { bufnr = bufnr }
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
			end, {
				desc = "Toggle inlay hints in this buffer",
				force = true,
			})
		end
	end,
})
