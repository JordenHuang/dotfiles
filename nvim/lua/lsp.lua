-- LSP config
vim.lsp.config("*", {
    capabilities = vim.lsp.protocol.make_client_capabilities(),
})

-- Lua
vim.lsp.config("lua_ls", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = {
        ".luarc.json",
        ".luarc.jsonc",
        ".luacheckrc",
        ".stylua.toml",
        "stylua.toml",
        "selene.toml",
        "selene.yml",
        ".git",
    },
    settings = {
        -- https://luals.github.io/wiki/settings/
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            codeLens = {
                enable = true,
            },
            completion = {
                callSnippet = "Replace",
                keywordSnippet = "Replace",
            },
            hint = {
                enable = true,
                arrayIndex = true,
            },
            telemetry = {
                enable = false,
            },
            runtime = {
                version = "LuaJIT",
            },
            workspace = {
                library = {
                    [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                    [vim.fn.stdpath("config") .. "/lua"] = true,
                },
            },
        },
    },
    single_file_support = true,
    log_level = vim.lsp.protocol.MessageType.Warning,
})


local function opts(description)
    return { desc = description, noremap = true, silent = true }
end
vim.keymap.set("n", "<leader>K",  vim.lsp.buf.hover,            opts("LSP: Displays hover information about the symbol"))
vim.keymap.set("n", "<leader>lR", vim.lsp.buf.rename,           opts("LSP: Renames all references to the symbol"))
vim.keymap.set("n", "<leader>lt", vim.lsp.buf.type_definition,  opts("LSP: Jumps to the definition of the type of the symbol"))
vim.keymap.set("n", "<leader>li", vim.lsp.buf.implementation,   opts("LSP: Lists all the implementations for the symbol in the quickfix window"))
vim.keymap.set("n", "<leader>ld", vim.lsp.buf.definition,       opts("LSP: Jumps to the definition of the symbol"))
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.references,       opts("LSP: Lists all the references to the symbol"))
vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action,      opts("LSP: Selects a code action available"))

-- Errors
vim.keymap.set("n", "<leader>lf", vim.diagnostic.open_float,    opts("diagnostic open float"))
vim.keymap.set("n", "<leader>l]", vim.diagnostic.goto_next,     opts("diagnostic goto next"))
vim.keymap.set("n", "<leader>l[", vim.diagnostic.goto_prev,     opts("diagnostic goto prev"))
-- vim.keymap.set("n", "<leader>fd", "<cmd>Telescope diagnostics<cr>", opts("Telescope diagnostics"))
-- vim.keymap.set("n", "<leader>fd", "<cmd>FzfLua diagnostics_document<cr>", opts("FzfLua diagnostics_document"))

-- LSP completion
-- vim.api.nvim_create_autocmd("LspAttach", {
--   group = vim.api.nvim_create_augroup("lsp_completion", { clear = true }),
--   callback = function(args)
--     local client_id = args.data.client_id
--     if not client_id then
--       return
--     end
--
--     local client = vim.lsp.get_client_by_id(client_id)
--     if client and client:supports_method("textDocument/completion") then
--       -- Enable native LSP completion for this client + buffer
--       vim.lsp.completion.enable(true, client_id, args.buf, {
--         autotrigger = false,
--       })
--     end
--   end,
-- })

vim.lsp.enable({
    "lua_ls",
    "rust-analyzer",
    "clangd",
    -- "ts_ls",
})
