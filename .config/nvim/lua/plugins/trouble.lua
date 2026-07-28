return {
  "folke/trouble.nvim",
  cmd = { "Trouble", "TroubleToggle" },
  keys = {
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Trouble diagnostics" },
    { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Trouble buffer diagnostics" },
    { "<leader>xt", "<cmd>Trouble todo<CR>", desc = "Trouble todo" },
    { "<leader>xs", "<cmd>Trouble symbols toggle<CR>", desc = "Trouble symbols" },
    { "<leader>xl", "<cmd>Trouble loclist toggle<CR>", desc = "Trouble loclist" },
    { "<leader>xq", "<cmd>Trouble qflist toggle<CR>", desc = "Trouble quickfix" },
  },
  opts = {},
}
