-- Keymaps for better default experience

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')

-- Disable the default behavior of the space bar in normal and visual modes
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Keep cursor in the same place when J
vim.keymap.set("n", "J", "mzJ`z", { silent = true })

-- Center screen when scrolling down by half screen
vim.keymap.set("n", "<C-d>", "<C-d>:normal zz<CR>", { noremap = true, silent = true })
vim.keymap.set("v", "<C-d>", "<C-c>:normal zz<CR>", { noremap = true, silent = true })

-- Center screen when scrolling up by half screen
vim.keymap.set("n", "<C-u>", "<C-u>:normal zz<CR>", { noremap = true, silent = true })
vim.keymap.set("v", "<C-u>", "<C-c>:normal zz<CR>", { noremap = true, silent = true })

-- Center screen when jumping on search results
vim.keymap.set("n", "n", "nzzzv", { silent = true })
vim.keymap.set("n", "N", "Nzzzv", { silent = true })

-- Dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Replace the selected text with the content of the unnamed register, essentially acting as a cut-and-replace
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Move highlight text in visual mode with J and K
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { silent = true })
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { silent = true })

-- Use C-c as Esc in inser mode
vim.keymap.set("i", "<C-c>", "<Esc>")
-- Disable "s" in normal mode
vim.keymap.set("n", "s", "<Nop>", { noremap = true, silent = true })
vim.keymap.set("n", "K", function()
	vim.lsp.buf.hover({
		border = "rounded",
	})
end)

vim.keymap.set("i", "<C-k>", function()
	vim.lsp.buf.signature_help({ border = "rounded" })
end)

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

local function toggle_qf()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local bufnr = vim.api.nvim_win_get_buf(win)
		if vim.bo[bufnr].buftype == "quickfix" then
			vim.cmd("cclose")
			return
		end
	end
	vim.cmd("copen")
end

vim.api.nvim_create_user_command("Ctoggle", toggle_qf, {})

vim.keymap.set("n", "<leader>R", function()
	local session = vim.fn.stdpath("state") .. "/restart.vim"

	vim.cmd("silent! mksession! " .. vim.fn.fnameescape(session))
	vim.cmd("restart source " .. vim.fn.fnameescape(session))
end, { desc = "restart Neovim preserving session" })

vim.keymap.set("n", "<leader>yp", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	vim.notify("Copied: " .. path)
end, { desc = "yank absolute path of current buffer" })
