local languages = {
	"python",
	"javascript",
	"rust",
	"cpp",
	"lua",
	"go",
	"bash",
	"dockerfile",
	"svelte",
	"html",
	"css",
	"typescript",
}

return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install(languages)
		vim.api.nvim_create_autocmd("FileType", {
			pattern = vim.iter(languages):map(vim.treesitter.language.get_filetypes):flatten():totable(),
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
