vim.pack.add{
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" }
}

require('nvim-treesitter.configs').setup({
	auto_install = true,
	ensure_installed = { 'lua', 'zig' },
	highlight = { enable = true },
	sync_install = false,
	ignore_install = {},
	modules = {}
})
