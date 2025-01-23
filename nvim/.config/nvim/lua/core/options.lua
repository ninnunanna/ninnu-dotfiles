local opt = vim.opt

--行号
opt.relativenumber = true
opt.number = true

--缩进
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

--防包裹
opt.wrap = false

--光标行
opt.cursorline = true

--鼠标
opt.mouse:append("a")

--剪切板
opt.clipboard:append("unnamedplus")

--新窗口
opt.splitbelow = true
opt.splitright = true

--搜索
opt.incsearch = true
-- opt.hlsearch = false
opt.ignorecase = true
opt.smartcase = true

--外观
opt.termguicolors = true
--opt.signcolumn = "yes"
