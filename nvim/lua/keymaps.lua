local function opts(description)
  return { desc = description, noremap = true, silent = true }
end


-- leader key is <SPACE>
vim.g.mapleader = " "

-- Move within visual lines
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- clear search highlight (<CR> means carriage return)
vim.keymap.set("n", "<leader>nh", ":nohl<CR>", opts("Clear search highlight"))
-- vim.keymap.set("n", "<Esc>", "<Esc><cmd>nohl<CR>", opts("Clear search highlight"))

-- Show buffer names to quick jump to it
vim.keymap.set("n", "<leader>bb", ":buffer <C-d>", { desc="Show buffer names", noremap=true, silent=false })
vim.keymap.set("n", "<leader>bn", ":bnext<CR>",     { desc="Go to next buffer", noremap=true, silent=false })
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc="Go to prev buffer", noremap=true, silent=false })

-- Quick exit INSERT mode
vim.keymap.set("i", "kj", "<Esc>", opts("Exit insert mode"))

-- Move text up and down (<A> means Alt key)
vim.keymap.set("n", "<A-C-j>", ":m +1<CR>==", opts("Move text up"))
vim.keymap.set("n", "<A-C-k>", ":m -2<CR>==", opts("Move text down"))

-- Shift visual selected lines up and down
vim.keymap.set("v", "<A-C-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<A-C-k>", ":m '<-2<CR>gv=gv")

-- Window easy navigation
vim.keymap.set("n", "<A-h>", "<C-w>h", opts("Nevigate to left(h) window"))
vim.keymap.set("n", "<A-j>", "<C-w>j", opts("Nevigate to lower(j) window"))
vim.keymap.set("n", "<A-k>", "<C-w>k", opts("Nevigate to upper(k) window"))
vim.keymap.set("n", "<A-l>", "<C-w>l", opts("Nevigate to right(l) window"))

-- Shortcut for typing ":w" to save file
vim.keymap.set("n", "<leader><C-s>", ":w<CR>", { desc = "Save file", noremap = true, silent = true })

-- Tab and Shift-Tab indent and unindent
vim.keymap.set("v", "<Tab>", ">gv", opts("Indent, visual mode"))
vim.keymap.set("v", "<S-Tab>", "<gv", opts("Unindent, visual mode"))

vim.keymap.set('n', "gp", "`[v`]", opts("Select last paste text"))
vim.keymap.set('n', "<leader>cw", "*``cgn", opts("Change text"))
vim.keymap.set('v', "<leader>cw", 'y/<C-R>"<CR>``cgn', opts("Change selected text"))

-- Command mode navigation
vim.cmd('cnoremap <expr> <C-A> pumvisible() ? "\\<C-a>" : "\\<Home>"')
vim.cmd('cnoremap <expr> <C-E> pumvisible() ? "\\<C-e>" : "\\<End>"')

-- Terminal mode
-- vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", opts("leave terminal mode"))
