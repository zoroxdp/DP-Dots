return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "night",
        transparent = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
        },
        on_highlights = function(hl, c)
          hl.NvimTreeNormal = { bg = "NONE", ctermbg = "NONE" }
        end,
      })
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}