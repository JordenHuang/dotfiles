-- local default_palette = {
--     bg         = "#101010",
--     fg         = "#b0b0b0",
--     dim        = "#474747",
--     line       = "#272727",
--     keyword    = "#777777",
--     type       = "#777777",
--     operator   = "#777777",
--     comment    = "#50585d",
--     border     = "#ffffff",
--     emphasis   = "#ffffff",
--     func       = "#ffffff",
--     string     = "#ffffff",
--     char       = "#ffffff",
--     special    = "#ffffff",
--     const      = "#d9ba73",
--     highlight  = "#458ee6",
--     info       = "#8ebeec",
--     success    = "#86cd82",
--     warning    = "#d9ba73",
--     danger     = "#ff7676",
--     green      = "#14ba19",
--     orange     = "#ff5733",
--     red        = "#701516",
--     pink       = "#f2a4db",
--     cyan       = "#5abfb5",
-- }

return {
    "oskarnurm/koda.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
        local Utils = require("koda.utils")
        require("koda").setup({
            cache = false,
            styles = {
                functions = { bold = false },
            },
            colors = {
                dark = {
                    bg         = "#101010",
                    fg         = "#bfbfbf",
                    func       = "#bfbfbf",
                    dim        = "#474747",
                    line       = "#272727",

                    operator   = "#bfbfbf",

                    keyword    = "#fcfcfc",
                    type       = "#fcfcfc",
                    border     = "#fcfcfc",
                    emphasis   = "#fcfcfc",
                    special    = "#fcfcfc",

                    highlight  = "#458ee6",
                    info       = "#8ebeec",

                    comment    = "#7eabce",

                    success    = "#86cd82",

                    string     = "#86c982",
                    char       = "#86c982",

                    const      = "#d9ba73",
                    warning    = "#d9ba73",
                    danger     = "#ff7676",
                    green      = "#14ba19",
                    orange     = "#ff5733",
                    red        = "#701516",
                    pink       = "#f2a4db",
                    cyan       = "#5abfb5",
                }
            },

            on_highlights = function(hl, c)
                hl.LineNr = { fg = c.fg } -- change a specific highlight to use a different palette color
                hl.MatchParen = { bg = Utils.blend(c.cyan, c.dim, 0.8), bold = true }
                hl.Visual = { bg = Utils.blend(c.cyan, c.dim, 0.3) }
                hl.CurSearch = { fg = c.bg, bg = c.const }
            end,
        })

        vim.cmd.colorscheme("koda")
    end,
}
