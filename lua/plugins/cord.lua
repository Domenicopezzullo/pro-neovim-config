vim.pack.add {
	{ src = "https://github.com/vyfor/cord.nvim" }
}

require('cord').setup({
	build = ":Cord update",
	event = "VeryLazy",
})
