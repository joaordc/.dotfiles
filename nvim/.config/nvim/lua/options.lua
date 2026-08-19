-- options.lua: general built-in options, general keymaps and global environment configuration

-- tabulation / indentation
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2

-- UI
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.scrolloff = 10
vim.g.have_nerd_font = true

-- python provider
vim.g.python3_host_prog = vim.fn.expand("~/.virtualenvs/neovim/bin/python3")

-- clipboard (deferred)
vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

-- GENERAL KEYMAPS

-- visual indentation keymaps
vim.keymap.set("v", "<Tab>", ">gv")
vim.keymap.set("v", "<S-Tab>", "<gv")
