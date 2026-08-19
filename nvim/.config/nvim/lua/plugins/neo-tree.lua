return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons"
    },
    lazy = false,
    config = function()
      vim.keymap.set("n", "<leader>e", function()
        require("neo-tree.command").execute({
          toggle = true,
          source = "filesystem",
          position = "left",
        })
      end, { desc = "Toggle Neo-tree" })
      require("neo-tree").setup({
        filesystem = {
          filtered_items = {
            visible = true, -- This makes hidden items visible but dimmed
            hide_dotfiles = false,
            hide_gitignored = false,
          }
        }
      })
      end
  }
}
