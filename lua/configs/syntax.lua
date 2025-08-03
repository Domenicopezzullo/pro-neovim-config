vim.pack.add {
	{ src = "https://github.com/windwp/nvim-autopairs" }
}

vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.shiftwidth = 4   -- Number of spaces for each indentation level
vim.opt.tabstop = 4      -- Number of spaces that a <Tab> counts for
vim.opt.softtabstop = 4  -- Makes <Tab> feel like it's inserting 4 spaces


local autopairs = require("nvim-autopairs")
autopairs.setup({
	check_ts = true,   -- Skip String/Comment via Treesitter
	disable_filetype = { "TelescopePrompt", "spectre_panel" },
	map_cr = true,     -- Auto-wrap on <CR>
	map_bs = true,     -- Backspace deletes pair
	enable_moveright = true, -- Type `)` to skip over
	enable_afterquote = true,
	enable_check_bracket_line = true,
})
