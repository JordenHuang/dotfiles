local catppuccin_theme = {
    "catppuccin/nvim", name = "catppuccin", priority = 1000,
    lazy = false,
    config = function()
        local frappe = {
            rosewater = "#f2d5cf",
            flamingo = "#eebebe",
            pink = "#f4b8e4",
            mauve = "#ca9ee6",
            red = "#e78284",
            maroon = "#ea999c",
            peach = "#ef9f76",
            yellow = "#e5c890",
            green = "#a6d189",
            teal = "#81c8be",
            sky = "#99d1db",
            sapphire = "#85c1dc",
            blue = "#8caaee",
            lavender = "#babbf1",
            text = "#c6d0f5",
            subtext1 = "#b5bfe2",
            subtext0 = "#a5adce",
            overlay2 = "#949cbb",
            overlay1 = "#838ba7",
            overlay0 = "#737994",
            surface2 = "#626880",
            surface1 = "#51576d",
            surface0 = "#414559",
            base = "#303446",
            mantle = "#292c3c",
            crust = "#232634",
        }

        require("catppuccin").setup {
            background = { -- :h background
                light = "latte",
                dark = "frappe",
            },
            color_overrides = {
                latte = {
                    text = "#000000",
                    base = "#fbfbfb",
                    mantle = "#ededed",
                    crust = "#d0d0d0",
                    blue = "#6390e9",
                },
            },

            custom_highlights = function(colors)
                local u = require("catppuccin.utils.colors")
                return {
                    Comment = { fg = u.darken(frappe.green, 0.70, "#203050") }, -- just comments
                    Operator = { fg = colors.text }
                }
            end,
        }

        vim.cmd.colorscheme("catppuccin")
    end
}


return{
    catppuccin_theme
}
