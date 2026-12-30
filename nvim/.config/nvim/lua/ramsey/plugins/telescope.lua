return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    {
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make'
    },
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files in current working director" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Find using grep" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find within buffer" },
    { "<leader>fc", "<cmd>Telescope current_buffer_fuzzy_find<CR>", desc = "Find within file" },
    { "<leader>fm", "<cmd>Telescope man_pages<CR>", desc = "Find man file" },
    { "<leader>fd", "<cmd>Telescope diagnostics<CR>", desc = "Find diagnostics", },
  },
}
