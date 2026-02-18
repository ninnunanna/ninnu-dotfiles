vim.g.mapleader = " "

local keymap = vim.keymap

-- ----------插入模式-----------
keymap.set("i", "jj", "<ESC>")

-- ----------视觉模式----------
keymap.set("v", "J", ":m '>+1<CR>gv=gv")
keymap.set("v", "K", ":m '<+1<CR>gv=gv")

-- ----------正常模式----------
-- 窗口
keymap.set("n", "<leader>/", ":nohl<CR>")

keymap.set("n", "<C-h>", "<C-w>h", opts)
keymap.set("n", "<C-j>", "<C-w>j", opts)
keymap.set("n", "<C-k>", "<C-w>k", opts)
keymap.set("n", "<C-l>", "<C-w>l", opts)
vim.keymap.set("n", "<Leader>v", "<C-w>v", opt)
vim.keymap.set("n", "<Leader>s", "<C-w>s", opt)
vim.keymap.set("n", "<Leader>p", "<C-o>", opt)
vim.keymap.set("n", "<Leader>n", "<C-i>", opt)
vim.keymap.set("n", ";", ":")

-- Tabs
vim.keymap.set('n', 'tn', ':tabnew<CR>', { desc = 'New tab' })
vim.keymap.set('n', 'tj', ':tabnext<CR>', { desc = 'Previous tab' })
vim.keymap.set('n', 'tk', ':tabprevious<CR>', { desc = 'Next tab' })

-- 普通模式下格式化当前缓冲区
vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end, { desc = 'Format current buffer' })
