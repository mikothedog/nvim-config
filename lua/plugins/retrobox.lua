return {
	"retrobox",
	virtual = true, -- Retrobox ships with Neovim.
	lazy = false,
	priority = 1000,
	config = function()
		vim.cmd.colorscheme("retrobox")
	end,
}
