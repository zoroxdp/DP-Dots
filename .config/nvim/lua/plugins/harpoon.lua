return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  keys = function()
    local harpoon = require("harpoon")
    local conf = require("harpoon"):setup()
    return {
      { "<leader>a", function() harpoon:list():add() end, desc = "Harpoon Add file" },
      { "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, desc = "Harpoon Quick menu" },
      { "<C-1>", function() harpoon:list():select(1) end, desc = "Harpoon file 1" },
      { "<C-2>", function() harpoon:list():select(2) end, desc = "Harpoon file 2" },
      { "<C-3>", function() harpoon:list():select(3) end, desc = "Harpoon file 3" },
      { "<C-4>", function() harpoon:list():select(4) end, desc = "Harpoon file 4" },
    }
  end,
}
