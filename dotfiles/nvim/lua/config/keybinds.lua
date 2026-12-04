--KEYBINDS--

--leader and explorer
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

--netrw
vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function()
    local opts = { buffer = true, remap = true }
    vim.keymap.set("n", "l", "<CR>", opts)
    vim.keymap.set("n", "h", "-", opts)
  end,
})
