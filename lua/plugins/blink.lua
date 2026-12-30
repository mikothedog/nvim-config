require("blink.cmp").setup({
	sources = {
		default = { "lsp", "path", "snippets", "lazydev" },
		providers = {
			lazydev = { module = "lazydev.integrations.blink", score_offset = 100 },
		},
	},
	completion = { documentation = { auto_show = false, auto_show_delay_ms = 500 } },
	fuzzy = { implementation = "lua" },
	signature = { enabled = true },
})
