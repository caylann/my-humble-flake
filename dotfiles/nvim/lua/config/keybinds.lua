--KEYBINDS--

--leader
vim.g.mapleader = " "

local map = vim.keymap.set

-- Move between windows in normal mode
map("<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Move between windows in terminal mode
map("<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Go to Left Window" })
map("<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Go to Lower Window" })
map("<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Go to Upper Window" })
map("<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Go to Right Window" })
