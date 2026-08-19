return {
  "catppuccin/nvim", 
  name = "catppuccin", 
  priority = 1000,
  config = function()
    require("catppuccin").setup({
      custom_highlights = function(colors)
        return {
          -- active line number
          CursorLineNr = { fg = colors.peach, bold = true },
        }
      end,
    })

    vim.cmd.colorscheme "catppuccin-mocha"
  end
}

