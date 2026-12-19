vim.bo.tabstop = 2
vim.bo.shiftwidth = 2
vim.bo.softtabstop = 2
vim.bo.expandtab = true

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    if vim.fn.getline(1) == "---" then
      local end_line = vim.fn.search("^---$", "nW")
      if end_line > 1 then
        vim.opt_local.foldmethod = "manual"
        vim.cmd("1," .. end_line .. "fold")
      end
    end
  end,
})
