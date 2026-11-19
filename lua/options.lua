require "nvchad.options"

local o = vim.o

o.writebackup = false
o.mouse = ""
o.relativenumber = true
o.scrolloff = 8

o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldcolumn = "1"
o.foldlevel = 99
o.foldlevelstart = 99
