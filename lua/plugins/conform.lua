local conform = require("conform")
conform.setup({
	notify_on_error = false,
	format_on_save = function(bufnr)
		local ft = vim.bo[bufnr].filetype
		if ft ~= "c" and ft ~= "cpp" then
			return { timeout_ms = 500, lsp_format = "fallback" }
		end
	end,
	formatters_by_ft = {
		lua = { "stylua" },
		go = { "gofmt" },
	},
})

vim.keymap.set("", "<leader>f", function()
	conform.format({ async = true, lsp_format = "fallback" })
end, { desc = "[F]ormat buffer" })
