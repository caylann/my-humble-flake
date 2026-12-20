require("config.options")
require("config.keybinds")
require("config.autocmds")
require("config.lazy")
require('lualine').setup {
  options = {
    section_separators = { left = '', right = ''},
    component_separators = { left = '│', right = '│'},
  },
}
require("telescope").setup({
  defaults = {
    border = true,
    borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
  },
})
require("transparent").setup({
  exclude_groups = { "CursorLine" },
})
