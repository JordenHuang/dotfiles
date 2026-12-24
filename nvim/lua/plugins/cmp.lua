local nvim_cmp = {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-cmdline",
    "hrsh7th/cmp-nvim-lsp",
    "L3MON4D3/LuaSnip",
    "hrsh7th/cmp-nvim-lua",
  },

  config = function()
    local cmp = require("cmp")
    local confirm_opts = {
      select = false, -- Don't automatically select the first item when there's no selection by the user
      behavior = cmp.ConfirmBehavior.Insert,
    }

    cmp.setup({
      experimental = {
        ghost_text = true,
      },
      preselect = cmp.PreselectMode.None,
      completion = {
        -- Disable automatically activating
        autocomplete = false,
      },
      window = {
        completion = { -- rounded border; thin-style scrollbar
          border = 'rounded',
          scrollbar = '║',
        },
        documentation = { -- rounded border; native-style scrollbar
          border = 'rounded',
          scrollbar = '',
        },
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-d>"] = cmp.mapping.scroll_docs(4),
        ["<C-u>"] = cmp.mapping.scroll_docs(-4),
        ["<Tab>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
        ["<S-Tab>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),

        ['<CR>'] = function(fallback)
          if cmp.visible() then
            cmp.confirm()
          else
            fallback() -- If you use vim-endwise, this fallback will behave the same as vim-endwise.
          end
        end,

        ["<C-Space>"] = cmp.mapping(cmp.mapping.complete({
          reason = cmp.ContextReason.Auto,
        }), { "i" }),

        ['<C-l>'] = cmp.mapping(function(fallback)
          if cmp.visible() then
            return cmp.complete_common_string()
          end
          fallback()
        end, { 'i' }),
      }),

      sources = {
        { name = 'nvim_lsp' },
        { name = "nvim_lua" },
        {
          name = 'buffer',
          option = {
            get_bufnrs = function()
              -- USE SOURCES IN ALL OPENED BUFFERS
              return vim.api.nvim_list_bufs()
              -- USE SOURCES ONLY IN OPENED WINDOWS
              -- local bufs = {}
              -- for _, win in ipairs(vim.api.nvim_list_wins()) do
              --   bufs[vim.api.nvim_win_get_buf(win)] = true
              -- end
              -- return vim.tbl_keys(bufs)
            end
          }
        },
        { name = 'path' },
      },
      snippet = {
        expand = function(args)
          require('luasnip').lsp_expand(args.body)
        end
      },
    })
  end
}

return {
  nvim_cmp
}
