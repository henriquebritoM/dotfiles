require("nvim-tree").setup({
	view = {
		-- width = 25,
		side = "left",
	},
	sync_root_with_cwd = true, --fix to open cwd with tree
	respect_buf_cwd = true,
	update_cwd = true,
	update_focused_file = {
		enable = true,
		update_cwd = true,
		update_root = true,
	},

	git = {
		ignore = false,
	},
})

vim.g.nvim_tree_respect_buf_cwd = 1
