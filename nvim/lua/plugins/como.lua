local function opts(description)
    return { desc = description, noremap = true, silent = true }
end

local compilation_mode = {
    -- 'JordenHuang/como.nvim',
    dir = '~/mnvp/neovim_and_lua/como.nvim/',
    event = "VeryLazy",
    config = function()
        require('como').setup({
            show_last_cmd = true,
            auto_scroll = true,
            preferred_win_pos = "bottom",
            custom_matchers = {
                my = {
                    pattern = "(%S+)-(%d+)-(%d+)-(%S+)-(.+)",
                    part_map = { "filename", "lnum", "col", "etype", "message" }
                }
            },
            set_buf_keymap_cb = function(buf_nr)
                vim.api.nvim_buf_set_keymap(buf_nr, 'n', 'q', ":q<CR>", {silent=true, noremap=true, desc="close como window"})
                -- Pressing r to recompile
                vim.api.nvim_buf_set_keymap(buf_nr, 'n', 'r', ":Como recompile<CR>", {silent=true, noremap=true, desc="como recompile"})
                -- Jump to file when hit enter
                vim.api.nvim_buf_set_keymap(buf_nr, 'n', "<CR>", ":Como jump_to_file<CR>", {silent=true, noremap=true, desc="como jump to file"})
                -- Quit program when hit Ctrl+c
                vim.api.nvim_buf_set_keymap(buf_nr, 'n', "<C-c>", ":Como kill_compilation<CR>", {silent=true, noremap=true, desc="como interrupt program"})
            end
        })

        vim.api.nvim_set_keymap("n", "<leader>cc", ":Como compile<CR>", opts("Como compile"))
        vim.api.nvim_set_keymap("n", "<leader>cr", ":Como recompile<CR>", opts("Como recompile"))
        vim.api.nvim_set_keymap("n", "<leader>cb", ":Como open<CR>", opts("Como focus como buffer"))
        vim.api.nvim_set_keymap("n", "<leader>cv", ":Como toggle<CR>", opts("Como toggle como buffer"))
    end
}

return {
    compilation_mode,
}
