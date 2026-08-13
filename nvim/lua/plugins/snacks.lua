return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        indent = {
            enabled = false,
        },
        picker = {
            enabled = true,
            layout = {
                cycle = false,
                preset = "ivy",
            },
            sources = {
                files = {
                    hidden = true,
                    ignored = true,
                },
            },
        },
    },
    keys = {
        -- Pickers
        { "<leader>fp", function() Snacks.picker() end, desc = "Pick picker" },
        { "<leader>fs", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
        { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<leader>f:", function() Snacks.picker.command_history() end, desc = "Command History" },
        { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
        { "<leader>fcf", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
        { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },

        -- Grep
        { "<leader>fgg", function() Snacks.picker.grep() end, desc = "Grep" },
        { "<leader>fgB", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
        { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },

        -- search
        { '<leader>f"', function() Snacks.picker.registers() end, desc = "Registers" },
        { '<leader>f/', function() Snacks.picker.search_history() end, desc = "Search History" },
        { "<leader>fa", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
        { "<leader>fBl", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
        { "<leader>fcm", function() Snacks.picker.commands() end, desc = "Commands" },
        { "<leader>fds", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
        { "<leader>fdb", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
        { "<leader>fh", function() Snacks.picker.help() end, desc = "Help Pages" },
        { "<leader>fH", function() Snacks.picker.highlights() end, desc = "Highlights" },
        { "<leader>fic", function() Snacks.picker.icons() end, desc = "Icons" },
        { "<leader>fj", function() Snacks.picker.jumps() end, desc = "Jumps" },
        { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
        { "<leader>fl", function() Snacks.picker.loclist() end, desc = "Location List" },
        { "<leader>fm", function() Snacks.picker.marks() end, desc = "Marks" },
        { "<leader>fM", function() Snacks.picker.man() end, desc = "Man Pages" },
        { "<leader>fq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
        { "<leader>fR", function() Snacks.picker.resume() end, desc = "Resume" },
        { "<leader>fu", function() Snacks.picker.undo() end, desc = "Undo History" },
        { "<leader>fcs", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },

        -- Other
        { "<leader>fBd", function() Snacks.bufdelete() end, desc = "Delete Buffer" },
        { "<leader>flg", function() Snacks.lazygit() end, desc = "Lazygit" },

        { "<leader>fig", function()
print(Snacks.indent.enabled)
            if Snacks.indent.enabled == true then
                Snacks.indent.disable()
            else
                Snacks.indent.enable()
            end
        end, desc = "Toggle indent guide" },
    },
}
