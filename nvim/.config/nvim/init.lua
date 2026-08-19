-- init.lua: leader key setup, core file imports, and lazy.nvim plugin manager initialization

-- leader key setup
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- core options
require("options")

-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.ystem({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- appending system luarocks path
package.path = package.path .. ";" .. vim.fn.expand("~/.luarocks/share/lua/5.1/?.lua")
package.path = package.path .. ";" .. vim.fn.expand("~/.luarocks/share/lua/5.1/?/init.lua")

-- plugin manager (lazy) setup
require('lazy').setup({
  rocks = {
    hererocks = false
  },
  spec = {
    { import = "plugins" },
  },
})
