return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- use latest release
  ft = "markdown",
  opts = {
    workspaces = {
      {
        name = "general",
        path = "~/vaults/general",
      },
    },
    legacy_commands = false,
  },
}

