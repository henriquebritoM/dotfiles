local treesitter = require("nvim-treesitter")

treesitter.setup()

local parsers = {
	"bash",
	"c",
	"css",
	"cpp",
	"go",
	"html",
	"java",
	"javascript",
	"json",
	"lua",
	"markdown",
	"markdown_inline",
	"python",
	"rust",
	"toml",
	"tsx",
	"typescript",
	"dockerfile",
	"hcl",
	"terraform",
	"yaml",
}

treesitter.install(parsers)

vim.api.nvim_create_autocmd("FileType", {
	pattern = parsers,
	callback = function()
		vim.treesitter.start()
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
