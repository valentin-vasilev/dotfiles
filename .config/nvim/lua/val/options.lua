-- [[ Setting options ]]
-- See `:help vim.o`

-- Set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Set tab and indentation settings
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.smartindent = true
vim.opt.autoindent = true

-- Make line numbers default
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"

-- Enable mouse mode
vim.opt.mouse = "a"

-- Sync clipboard between OS and Neovim.
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case insensitive searching UNLESS /C or capital in search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Open vertical splits to the right
vim.opt.splitright = true

-- Scroll off
vim.opt.scrolloff = 15
vim.opt.sidescrolloff = 10

vim.opt.showmatch = true
vim.opt.swapfile = false
vim.opt.autoread = true
vim.opt.autowrite = false
vim.opt.cursorline = true
-- vim.opt.colorcolumn = "100"

-- Decrease update time
vim.opt.updatetime = 250
vim.opt.timeout = true
vim.opt.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.opt.completeopt = "menuone,noselect"

-- Set support for terminal gui colors
vim.opt.termguicolors = true
vim.opt.showtabline = 0

-- Display characters as dots in visual mode
vim.opt.list = false
vim.opt.listchars = {
	tab = "  ",
	multispace = ".",
	extends = "»",
	precedes = "«",
	trail = "•",
}

-- Netrw options
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 25
vim.g.netrw_browse_split = 4

-- Spell check language (spell itself is enabled per-filetype in autocmd.lua)
vim.opt.spelllang = "en_us"
