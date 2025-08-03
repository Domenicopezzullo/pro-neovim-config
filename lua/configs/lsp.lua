vim.pack.add {
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/mason-org/mason.nvim' },
	{ src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
	{ src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
	{ src = 'https://github.com/ellisonleao/gruvbox.nvim' },
	{ src = 'https://github.com/saghen/blink.cmp', version = '1.*'},
}

local group = vim.api.nvim_create_augroup('LspFormatOnSave', {})
vim.api.nvim_create_autocmd('LspAttach', {
	group = group,
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		local bufnr = args.buf
		if client and client.server_capabilities.documentFormattingProvider then
			vim.api.nvim_clear_autocmds({ group = group, buffer = bufnr })
			vim.api.nvim_create_autocmd('BufWritePre', {
				group = group,
				buffer = bufnr,
				desc = "Auto-format via lsp",
				callback = function()
					vim.lsp.buf.format({
						async = false,
						bufnr = bufnr,
						filter = function(c) return c.id == client.id end,
					})
				end
			})
		end
	end
})


-- Show signs + underlines, disable inline text
vim.diagnostic.config {
  virtual_text     = false,
  underline        = true,
  signs            = true,
  update_in_insert = false,
  severity_sort    = true,
  float = {
    border      = "rounded",
    source      = "if_many",
    header      = "",
    prefix      = "",
    max_width   = 60,        -- soft cap on width
    focusable   = false,     -- don't steal focus
    -- floating opts like scope, severity_sort, etc. are applied here or in open_float
  },
}

-- Use a shorter updatetime for faster floats
vim.o.updatetime = 200

vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  callback = function()
    local row = vim.api.nvim_win_get_cursor(0)[1] - 1
    if vim.tbl_isempty(vim.diagnostic.get(0, { lnum = row })) then
      return
    end

    -- Open the float at cursor with desired options
    local _, winid = vim.diagnostic.open_float(nil, {
      scope     = "cursor",
      focusable = false,
      border    = "rounded",
      source    = "if_many",
      header    = "",
      prefix    = "",
      max_width = 60,
    })

    if not winid or not vim.api.nvim_win_is_valid(winid) then
      return
    end

    -- Compute final width
    local width = vim.api.nvim_win_get_width(winid)
    -- Optional: enforce a minimum or maximum if you want
    -- width = math.min(width, vim.o.columns - 10)

    -- Reposition the float: anchor NE at (0, columns - width)
    vim.api.nvim_win_set_config(winid, {
      relative = "editor",
      win      = nil,
      anchor   = "NE",
      row      = 0,
      col      = vim.o.columns - width,
      width    = width,
      -- height stays as computed by open_float
    })
  end,
})



require('mason').setup()
require('mason-lspconfig').setup({
	ensure_installed = {
		"zls"
	}
})

require('blink.cmp').setup({
	fuzzy = { implementation = 'lua' },
	sources = {defult = {"lsp"}},
	keymap = { preset = 'enter' },
})

vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT',
			},
			diagnostics = {
				globals = {
					'vim',
					'require'
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})
