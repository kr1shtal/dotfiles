local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2

opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Search
opt.hlsearch = true
opt.incsearch = true

opt.ignorecase = true
opt.smartcase = true

opt.inccommand = "split"

-- Windows
opt.splitbelow = true
opt.splitright = true

opt.equalalways = false

-- Editing
opt.wrap = false
opt.linebreak = true

opt.backspace = "indent,eol,start"

opt.virtualedit = "block"

-- Cursor
opt.cursorline = true

opt.scrolloff = 10
opt.sidescrolloff = 8

-- UI
opt.termguicolors = true
opt.signcolumn = "yes"
opt.colorcolumn = "120"

opt.cmdheight = 1
-- opt.showmode = false
-- opt.laststatus = 3

-- Files
opt.swapfile = false
opt.backup = false
opt.writebackup = false

opt.undofile = true

-- Clipboard
opt.clipboard:append("unnamed,unnamedplus") -- , if lin + osx *

-- Encoding
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

-- Misc
opt.mouse = "a"
opt.more = false
opt.title = true
opt.titlestring = '%t%( %M%)%( (%{expand("%:~:h")})%)%a (nvim)'
opt.confirm = true

-- Performance
-- opt.lazyredraw = true
-- opt.ttyfast = true
-- opt.synmaxcol = 240
opt.updatetime = 250
opt.timeoutlen = 500
opt.redrawtime = 10000
