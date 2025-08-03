vim.pack.add{
	{src = 'https://github.com/ellisonleao/gruvbox.nvim'}
}

vim.o.signcolumn = "yes:1"
vim.o.relativenumber = true
vim.o.number = true
vim.cmd("colorscheme gruvbox");
vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })
