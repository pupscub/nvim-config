-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Make shifted movement keys behave like a typical editor selection model.
vim.opt.keymodel:append({ "startsel", "stopsel" })
vim.opt.selectmode:append({ "key" })

-- Use fixed zero-based line numbers instead of LazyVim's moving relative numbers.
vim.opt.number = false
vim.opt.relativenumber = false
vim.opt.numberwidth = 4
vim.opt.statuscolumn = [[%C%s%=%{v:lnum - 1} ]]
