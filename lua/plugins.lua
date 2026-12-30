-- Register builds before vim.pack installs anything from the lockfile.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(event)
		local data = event.data
		if data.kind == "delete" then
			return
		end
		if data.spec.name == "telescope-fzf-native.nvim" and vim.fn.executable("make") == 1 then
			local result = vim.system({ "make" }, { cwd = data.path }):wait()
			if result.code ~= 0 then
				vim.notify(result.stderr, vim.log.levels.WARN)
			end
		elseif data.spec.name == "nvim-treesitter" and data.kind == "update" then
			vim.cmd.TSUpdate()
		end
	end,
})

local function github(repo)
	return "https://github.com/" .. repo
end

vim.pack.add({
	github("nvim-lua/plenary.nvim"),
	github("nvim-tree/nvim-web-devicons"),
	github("nvim-telescope/telescope.nvim"),
	github("nvim-telescope/telescope-fzf-native.nvim"),
	github("nvim-telescope/telescope-ui-select.nvim"),
	{ src = github("nvim-treesitter/nvim-treesitter"), version = "main" },
	github("neovim/nvim-lspconfig"),
	github("mason-org/mason.nvim"),
	github("mason-org/mason-lspconfig.nvim"),
	github("j-hui/fidget.nvim"),
	github("folke/lazydev.nvim"),
	{ src = github("saghen/blink.cmp"), version = vim.version.range("1.*") },
	github("stevearc/conform.nvim"),
	github("stevearc/dressing.nvim"),
	github("nvim-mini/mini.nvim"),
	github("lewis6991/gitsigns.nvim"),
	github("tpope/vim-sleuth"),
	github("folke/todo-comments.nvim"),
	github("folke/which-key.nvim"),
	{ src = github("rose-pine/neovim"), name = "rose-pine" },
	github("datsfilipe/vesper.nvim"),
}, { confirm = false })

require("plugins.mini")
require("plugins.telescope")
require("plugins.blink")
require("plugins.conform")
require("plugins.gitsigns")
require("dressing").setup()

require("todo-comments").setup({ signs = false })
require("which-key").setup({
	delay = 0,
	icons = { mappings = vim.g.have_nerd_font },
	spec = {
		{ "<leader>s", group = "[S]earch" },
		{ "<leader>t", group = "[T]oggle" },
		{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } },
	},
})
