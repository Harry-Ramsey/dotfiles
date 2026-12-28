return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
	keys = {
		{ "<leader>ee", "<cmd>NvimTreeFocus<CR>", desc = "Toggle file explorer" },
	},
	dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup({
      update_focused_file = {
        enable = true,
        update_root = false,
      },
    })
  end,
}
