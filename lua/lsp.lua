require("fidget").setup()
require("lazydev").setup({
	library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } },
})

vim.lsp.config("lua_ls", {
	settings = { Lua = { completion = { callSnippet = "Replace" } } },
})

local severity = vim.diagnostic.severity
vim.diagnostic.config({
	severity_sort = true,
	float = { border = "rounded", source = "if_many" },
	underline = { severity = severity.ERROR },
	signs = vim.g.have_nerd_font and {
		text = {
			[severity.ERROR] = "󰅚 ",
			[severity.WARN] = "󰀪 ",
			[severity.INFO] = "󰋽 ",
			[severity.HINT] = "󰌶 ",
		},
	} or {},
	virtual_text = { source = "if_many", spacing = 2 },
})

local highlights = vim.api.nvim_create_augroup("lsp-highlight", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not client then
			return
		end
		local buf = event.buf
		local function map(keys, action, desc)
			vim.keymap.set("n", keys, action, { buffer = buf, desc = "LSP: " .. desc })
		end

		local telescope = require("telescope.builtin")
		map("grr", telescope.lsp_references, "[G]oto [R]eferences")
		map("gri", telescope.lsp_implementations, "[G]oto [I]mplementation")
		map("grd", telescope.lsp_definitions, "[G]oto [D]efinition")
		map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
		map("gO", telescope.lsp_document_symbols, "Open Document Symbols")
		map("gW", telescope.lsp_dynamic_workspace_symbols, "Open Workspace Symbols")
		map("grt", telescope.lsp_type_definitions, "[G]oto [T]ype Definition")

		if client:supports_method("textDocument/inlayHint", buf) then
			map("<leader>th", function()
				local hint = vim.lsp.inlay_hint
				hint.enable(not hint.is_enabled({ bufnr = buf }))
			end, "[T]oggle Inlay [H]ints")
		end

		if client:supports_method("textDocument/documentHighlight", buf) then
			vim.api.nvim_clear_autocmds({ group = highlights, buffer = buf })
			vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
				group = highlights,
				buffer = buf,
				callback = vim.lsp.buf.document_highlight,
			})
			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
				group = highlights,
				buffer = buf,
				callback = vim.lsp.buf.clear_references,
			})
		end
	end,
})

vim.api.nvim_create_autocmd("LspDetach", {
	callback = function(event)
		local clients = vim.lsp.get_clients({ bufnr = event.buf, method = "textDocument/documentHighlight" })
		for _, client in ipairs(clients) do
			if client.id ~= event.data.client_id then
				return
			end
		end
		vim.api.nvim_buf_call(event.buf, vim.lsp.buf.clear_references)
		vim.api.nvim_clear_autocmds({ group = highlights, buffer = event.buf })
	end,
})

require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = { "cssls", "gopls", "html", "jsonls", "lua_ls", "marksman", "stylua", "ts_ls" },
})
