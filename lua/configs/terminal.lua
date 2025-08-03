local opts = { noremap = true, silent = true }

vim.keymap.set('n', '<A-CR>', ':botright 10split | terminal<CR>')

vim.api.nvim_create_autocmd("WinClosed", {
    callback = function()
        vim.schedule(function()
            local wins = vim.api.nvim_list_wins()
            if #wins == 1 then
                local remaining_win = wins[1]
                local buf = vim.api.nvim_win_get_buf(remaining_win)
                local buftype = vim.api.nvim_get_option_value('buftype', { buf = buf })
                if buftype == "terminal" then
                    vim.cmd("qa!")
                end
            elseif #wins == 0 then
                vim.cmd("qa!")
            end
        end)
    end,
})

vim.api.nvim_create_autocmd({ "BufDelete", "BufWipeout" }, {
    callback = function(args)
        vim.schedule(function()
            local bufs = vim.api.nvim_list_bufs()
            local normal_bufs = 0
            for _, buf in ipairs(bufs) do
                if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf) then
                    local buftype = vim.api.nvim_get_option_value('buftype', { buf = buf })
                    local buflisted = vim.api.nvim_get_option_value('buflisted', { buf = buf })
                    if buftype == "" and buflisted then
                        normal_bufs = normal_bufs + 1
                    end
                end
            end
            if normal_bufs == 0 then
                vim.cmd("qa!")
            end
        end)
    end,
})

vim.api.nvim_create_autocmd("TermClose", {
    callback = function()
        vim.schedule(function()
            local bufs = vim.api.nvim_list_bufs()
            local normal_count = 0
            for _, buf in ipairs(bufs) do
                if vim.api.nvim_buf_is_valid(buf) then
                    local buftype = vim.api.nvim_get_option_value('buftype', { buf = buf })
                    local buflisted = vim.api.nvim_get_option_value('buflisted', { buf = buf })
                    local name = vim.api.nvim_buf_get_name(buf)
                    if buftype == "" and buflisted and name ~= "" then
                        normal_count = normal_count + 1
                    end
                end
            end
            if normal_count == 0 then
                vim.cmd("qa!")
            end
        end)
    end,
})

vim.api.nvim_create_autocmd({ 'TermOpen', 'BufEnter' }, {
    pattern = 'term://*',
    callback = function()
        vim.cmd('startinsert')
    end
})

vim.keymap.set('n', '<A-Up>', '<C-w>k', opts)
vim.keymap.set('n', '<A-Down>', '<C-w>j', opts)
vim.keymap.set('n', '<A-Left>', '<C-w>h', opts)
vim.keymap.set('n', '<A-Right>', '<C-w>l', opts)

-- Terminal mode window navigation
vim.keymap.set('t', '<A-Up>', [[<C-\><C-n><C-w>k]], opts)
vim.keymap.set('t', '<A-Down>', [[<C-\><C-n><C-w>j]], opts)
vim.keymap.set('t', '<A-Left>', [[<C-\><C-n><C-w>h]], opts)
vim.keymap.set('t', '<A-Right>', [[<C-\><C-n><C-w>l]], opts)


vim.keymap.set('n', '<leader>tq', function()
    local bufs = vim.api.nvim_list_bufs()
    local normal_count = 0
    print("=== Buffer Analysis ===")
    for _, buf in ipairs(bufs) do
        if vim.api.nvim_buf_is_valid(buf) then
            local buftype = vim.api.nvim_get_option_value('buftype', { buf = buf })
            local buflisted = vim.api.nvim_get_option_value('buflisted', { buf = buf })
            local name = vim.api.nvim_buf_get_name(buf)
            print(string.format("Buf %d: type='%s', listed=%s, name='%s'", buf, buftype, buflisted, name))
            if buftype == "" and buflisted and name ~= "" then
                normal_count = normal_count + 1
            end
        end
    end
    print("Normal buffers: " .. normal_count)
    if normal_count == 0 then
        print("Would quit now!")
        vim.cmd("qa!")
    end
end, opts)
