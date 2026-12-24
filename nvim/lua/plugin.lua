local M  = {}

local function spec(path)
  path = "plugins." .. path
  local status, plugin = pcall(require, path)
  if not status then
    print(string.format("[ERROR] plugin: %s", plugin))
  else
    table.insert(M, plugin)
  end
end

--===== Plugins =====
spec("koda-theme")
spec("cmp")
spec("colorizer")
spec("snacks")
spec("lua_line")
spec("multi_cursor")
spec("oil_nvim")
spec("todo_highlight")
spec("treesitter")
spec("which_key")
spec("yazi")

-- Language server
-- spec("lsp.mason")
-- spec("lsp.nvim_lsp")

spec("como")
spec("neogit")

-- Return to lazynvim.lua
return M
