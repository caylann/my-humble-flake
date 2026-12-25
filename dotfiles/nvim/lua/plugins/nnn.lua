return {
  "luukvbaal/nnn.nvim",
  lazy = false,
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
  },
}
