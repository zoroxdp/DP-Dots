-- lua/plugins/lualine.lua

local colors = {
  blue = "#80a0ff",
  cyan = "#79dac8",
  black = "#080808",
  white = "#c6c6c6",
  red = "#ff5189",
  violet = "#d183e8",
  grey = "#303030",
  gray = "#303030",
  normal = "#1e1e2e",
  insert = "#1e1e2e",
  visual = "#1e1e2e",
  replace = "#1e1e2e",
  command = "#1e1e2e",
  outerbg = "#1e1e2e",
  innerbg = "#1a1b26",
}
local theme = {
  inactive = {
    a = { fg = colors.gray, bg = colors.outerbg, gui = "bold" },
    b = { fg = colors.gray, bg = colors.outerbg },
    c = { fg = colors.gray, bg = colors.innerbg },
  },
  visual = {
    a = { fg = "#dc5492", bg = colors.visual, gui = "bold" },
    b = { fg = colors.gray, bg = colors.outerbg },
    c = { fg = colors.gray, bg = colors.innerbg },
  },
  replace = {
    a = { fg = "#dd3333", bg = colors.replace, gui = "bold" },
    b = { fg = colors.gray, bg = colors.outerbg },
    c = { fg = colors.gray, bg = colors.innerbg },
  },
  normal = {
    a = { fg = "#0077aa", bg = colors.normal, gui = "bold" },
    b = { fg = colors.gray, bg = colors.outerbg },
    c = { fg = colors.gray, bg = colors.innerbg },
  },
  insert = {
    a = { fg = "#00aa55", bg = colors.insert, gui = "bold" },
    b = { fg = colors.gray, bg = colors.outerbg },
    c = { fg = colors.gray, bg = colors.innerbg },
  },
  command = {
    a = { fg = "#faf800", bg = colors.command, gui = "bold" },
    b = { fg = colors.gray, bg = colors.outerbg },
    c = { fg = colors.gray, bg = colors.innerbg },
  },
}

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local noice = require("noice")

    -- 1. LOGIC: Track Last Saved Time
    local augroup = vim.api.nvim_create_augroup("LualineDate", { clear = true })

    -- Helper to get time string
    local function get_time_str(seconds)
      return os.date("%H:%M:%S", seconds)
    end

    -- Update on file open
    vim.api.nvim_create_autocmd({ "BufReadPost", "BufEnter" }, {
      group = augroup,
      callback = function()
        if vim.b.last_saved then return end
        local file = vim.api.nvim_buf_get_name(0)
        if file ~= "" then
          local f = vim.uv.fs_stat(file)
          if f then vim.b.last_saved = get_time_str(f.mtime.sec) end
        end
      end,
    })

    -- Update on Save (:w)
    vim.api.nvim_create_autocmd("BufWritePost", {
      group = augroup,
      callback = function()
        vim.b.last_saved = get_time_str(os.time())
      end,
    })

    -- 2. SETUP LUALINE
    require("lualine").setup({
      options = {
        theme = theme,
        globalstatus = true,
        component_separators = "",
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = {
           "%=",
          {
            "buffers",
            buffers_color = {
              active = { bg = colors.outerbg, fg = colors.white, gui = "bold" },
              inactive = { bg = colors.outerbg, fg = "#888888", gui = "italic" },
            },
            symbols = {
              modified = " ●",
              alternate_file = "",
              directory = "",
            },
            mode = 2,
            separator = { left = "", right = "" },
            component_separators = { left = "", right = "" },
          },
        },
        lualine_x = {
          {
             -- LAST SAVED COMPONENT
             function()
                return "󰆓 " .. (vim.b.last_saved or "New")
             end,
             cond = function() return vim.api.nvim_buf_get_name(0) ~= "" end,
             color = { fg = "#9ece6a", gui = "bold" }
          },
          -- Removed LSP Client component
          "fileformat",
          "filetype"
        },
        lualine_y = {
          -- CLOCK: Current time (Hour:Min only)
          {
            function() return " " .. os.date("%H:%M") end,
          },
          "progress"
        },
        lualine_z = {
          {
            require("opencode").statusline,
          },
          -- COMPACT LOCATION
          {
            function()
              local line = vim.fn.line(".")
              local col = vim.fn.col(".")
              local total = vim.api.nvim_buf_line_count(0)
              return string.format("%d:%d/%d", line, col, total)
            end,
            padding = { left = 1, right = 1 }
          }
        },
      },
    })
  end,
}