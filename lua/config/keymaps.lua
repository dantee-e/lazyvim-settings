-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Centralize the cursor after <C-d>" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Centralize the cursor after <C-u>" })

vim.keymap.set("n", "<leader>msle", function()
  vim.opt.spelllang = "en_us"
  vim.cmd("echo 'Spell language set to English'")
end, { desc = "[P] Spelling language English" })

vim.keymap.set("n", "<leader>msld", function()
  vim.opt.spelllang = "de_de"
  vim.cmd("echo 'Spell language set to German'")
end, { desc = "[P] Spelling language German" })

vim.keymap.set("n", "<leader>mslp", function()
  vim.opt.spelllang = "pt_br"
  vim.cmd("echo 'Spell language set to Portuguese'")
end, { desc = "[P] Spelling language Portuguese" })

vim.keymap.set("n", "<leader>msla", function()
  vim.opt.spelllang = { "en_us", "de_de", "pt_br" }
  vim.cmd("echo 'Spell language set to all'")
end, { desc = "[P] Spelling language all" })
