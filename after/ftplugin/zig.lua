vim.cmd.compiler "zig_test"

vim.keymap.set("n", "<leader>tz", function()
  vim.cmd.make()
  vim.cmd.cwindow()
end, { buffer = true, desc = "Zig test current file" })

vim.keymap.set("n", "<leader>rz", function()
  vim.cmd.split()
  vim.cmd.terminal "zig build run"
end, { buffer = true, desc = "Zig build and run exec" })
