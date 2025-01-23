vim.g.mapleader = " "

local keymap = vim.keymap

-- ----------插入模式----------
keymap.set("i", "jkl", "<ESC>")
keymap.set("i", "jlk", "<ESC>")
keymap.set("i", "kjl", "<ESC>")
keymap.set("i", "klj", "<ESC>")
keymap.set("i", "ljk", "<ESC>")
keymap.set("i", "lkj", "<ESC>")

-- ----------视觉模式----------
keymap.set("v", "J", ":m '>+1<CR>gv=gv")
keymap.set("v", "K", ":m '<+1<CR>gv=gv")

-- ----------正常模式----------
-- 窗口
keymap.set("n", "<leader>sv", "<C-w>v")
keymap.set("n", "<leader>sh", "<C-w>s")

keymap.set("n", "<leader>/", ":nohl<CR>")

-- ----------命令模式----------
keymap.set("n", "<C-h>", "<C-w>h", opts)
keymap.set("n", "<C-j>", "<C-w>j", opts)
keymap.set("n", "<C-k>", "<C-w>k", opts)
keymap.set("n", "<C-l>", "<C-w>l", opts)


