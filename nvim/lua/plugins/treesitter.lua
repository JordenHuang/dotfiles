local nvim_treesitter = {
  -- NOTE: treesitter CLI installation needed
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  -- config = function ()
  --   local install = require("nvim-treesitter.install")
  --   install.compilers = { "clang", "gcc" }
  --
  --   local configs = require("nvim-treesitter.configs")
  --
  --   configs.setup({
  --     ensure_installed = {
  --       "c", "lua", "vim", "vimdoc", "query",
  --       "javascript", "html", "python", "cpp", "markdown", "yaml", "toml", "bash"
  --     },
  --     sync_install = false,
  --     highlight = { enable = false },
  --     indent = { enable = true },
  --   })
  -- end
}


return {
  nvim_treesitter
}
