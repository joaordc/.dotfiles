return {
  "benlubas/molten-nvim",
  version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
  dependencies = { "3rd/image.nvim" },
  keys = {
    { "n", "<localleader>ip", function()
      local venv = os.getenv("VIRTUAL_ENV") or os.getenv("CONDA_PREFIX")
        if venv ~= nil then
          -- in the form of /home/benlubas/.virtualenvs/VENV_NAME
          venv = string.match(venv, "/.+/(.+)")
          vim.cmd(("MoltenInit %s"):format(venv))
        else
          vim.cmd("MoltenInit python3")
        end
      end, { desc = "Initialize Molten for python3", silent = true }
    },
    { "n", "<localleader>e", ":MoltenEvaluateOperator<CR>", { desc = "evaluate operator", silent = true }},
    { "n", "<localleader>os", ":noautocmd MoltenEnterOutput<CR>", { desc = "open output window", silent = true }},
    { "<localleader>rr", ":MoltenReevaluateCell<CR>", desc = "re-eval cell", mode = "n", silent = true },
    { "<localleader>r", ":<C-u>MoltenEvaluateVisual<CR>gv", desc = "execute visual selection", mode = "v", silent = true },
    { "<localleader>oh", ":MoltenHideOutput<CR>", desc = "close output window", mode = "n", silent = true },
    { "<localleader>md", ":MoltenDelete<CR>", desc = "delete Molten cell", mode = "n", silent = true },
  },
  init = function()
    vim.g.molten_image_provider = "image.nvim"
    vim.g.molten_output_win_max_height = 20
    vim.g.molten_auto_open_output = false

    -- wrapping
    vim.g.molten_wrap_output = true

    -- output as virtual text
    vim.g.molten_virt_text_output = true

    -- this will make it so the output shows up below the ``` cell delimiter
    vim.g.molten_virt_lines_off_by_1 = true
  end,
  build = ":UpdateRemotePlugins",
}
