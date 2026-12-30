local signs = {
	delete = { text = "_" },
	topdelete = { text = "‾" },
	untracked = { text = "┆" },
}

require("gitsigns").setup({
	signs = signs,
	signs_staged = signs,
	current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
})
