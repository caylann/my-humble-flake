return {
  {
    "fxn/vim-monochrome",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
    config = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "monochrome",
        callback = function()
          local black = "#0f1011"

          vim.api.nvim_set_hl(0, "Normal", { fg = "#F5F5F5", bg = black })
	  vim.api.nvim_set_hl(0, "NormalNC", { fg = "#F5F5F5", bg = black })
          vim.api.nvim_set_hl(0, "Comment", { fg = "#666666", italic = true })
          vim.api.nvim_set_hl(0, "CursorLine", { bg = "#333333" })
          vim.api.nvim_set_hl(0, "StatusLine", { fg = "#F5F5F5", bg = "#222222" })
          vim.api.nvim_set_hl(0, "LineNr", { fg = "#444444", bg = black })
          vim.api.nvim_set_hl(0, "PmenuSel", { fg = black, bg = "#F5F5F5", bold = true })
          vim.api.nvim_set_hl(0, "NormalFloat", { bg = black, fg = "#F5F5F5" })
	  vim.api.nvim_set_hl(0, "Directory", { fg = "#778899" })
	  vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = "#333333" })
        end,
      })
      vim.cmd.colorscheme("monochrome")
    end,
  },
}
