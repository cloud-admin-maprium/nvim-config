require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map("n", "<leader>n", function()
  vim.wo.number = not vim.wo.number
  vim.wo.relativenumber = vim.wo.number
end, { desc = "Toggle line numbers" })

map("n", "<leader>sp", function()
  vim.wo.spell = not vim.wo.spell
  vim.bo.spelllang = "en_gb"
end, { desc = "Toggle spell check" })

map("n", "<leader>tz", "<cmd>!zig test %<CR>", { desc = "Zig test current file" })
map("n", "<leader>rz", "<cmd>!zig build run<CR>", { desc = "Zig build and run exec" })
