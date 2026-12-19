return {
  "luukvbaal/nnn.nvim",
  lazy = false,
  keys = {
    { "<leader>n", "<cmd>NnnPicker<CR>", desc = "Nnn Picker" },
    { "<leader>N", "<cmd>NnnPicker %:p:h<CR>", desc = "Nnn Picker (file dir)" },
    { "<leader>e", "<cmd>NnnExplorer<CR>", desc = "Nnn Explorer" },
  },
  opts = {
    explorer = {
      cmd = "nnn -H",
    },
    picker = {
      cmd = "nnn -H",
      style = {
        width = 0.8,
        height = 0.8,
        border = "single",
      },
    },
    replace_netrw = "picker",
    auto_close = true,
  },
}
