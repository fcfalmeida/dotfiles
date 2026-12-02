return {
	{
		"echasnovski/mini.ai",
		version = false,
		opts = {},
	},
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false, -- lsp/*.lua configs must be on rtp at startup
		dependencies = { "saghen/blink.cmp" },
		keys = {
			{
				"<leader>sa",
				"<cmd>lua vim.lsp.buf.code_action()<cr>",
				desc = "[S]earch Code [A]ctions for Current Line",
			},
		},
	},
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
}
