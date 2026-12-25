--KEYBINDS--

--leader
vim.g.mapleader = " "

local map = vim.keymap.set

-- Move between windows in normal mode
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Move between windows in terminal mode
map("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Go to Left Window" })
map("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Go to Lower Window" })
map("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Go to Upper Window" })
map("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Go to Right Window" })

-- NNN (file explorer)
map("n", "<leader>n", "<cmd>NnnPicker<CR>", { desc = "Nnn Picker" })
map("n", "<leader>N", "<cmd>NnnPicker %:p:h<CR>", { desc = "Nnn Picker (file dir)" })
map("n", "<leader>e", "<cmd>NnnExplorer<CR>", { desc = "Nnn Explorer" })
