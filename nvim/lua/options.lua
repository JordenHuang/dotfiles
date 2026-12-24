if vim.fn.has("nvim-0.12") then
  require("vim._core.ui2").enable({})
end


vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.smarttab = true
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.cursorline = true
vim.opt.hlsearch = false

vim.opt.listchars = { tab = "> ", trail = "·", nbsp = "+" }
vim.opt.list = true
--vim.cmd([[
--    set listchars=tab:>\ ,trail:·,nbsp:+
--    set list
--]])

vim.opt.wrap = true
vim.opt.linebreak = true

-- Like emacs ctrl-l scroll
vim.opt.scrolljump = -50

vim.opt.signcolumn = "yes"

vim.opt.mouse = "a"

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.encoding = "utf-8"
vim.opt.clipboard = "unnamedplus"

vim.opt.virtualedit = "block"

vim.opt.completeopt = "fuzzy,menuone,noselect,nosort,popup" -- add 'popup' for docs (sometimes)
-- vim.opt.complete = "o,.,w,b,u,t"

vim.opt.wildmode = "full:longest:lastused,full"
vim.opt.wildoptions = "pum,tagfile,fuzzy"

vim.opt.inccommand = "split"

vim.opt.ignorecase = false

vim.opt.termguicolors = true


-- Cursor shape
vim.opt.guicursor = "n-v-c-i-sm:block,i-ci-ve:blinkwait700-blinkoff400-blinkon250,r-cr-o:hor20"
