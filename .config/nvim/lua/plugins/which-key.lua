return {
	-- [[ Install and configure which-key ]]
	-- Useful plugin to show you pending keybinds.
	"folke/which-key.nvim",
	event = "VeryLazy",
	init = function()
		vim.o.timeout = true
		vim.o.timeoutlen = 300
	end,
	opts = {},
	config = function()
		require("which-key").setup({
			preset = "modern",
			icons = {
				breadcrumb = " ",
				separator = " ",
				group = " ",
			},
			win = {
				no_overlap = true,
				border = "rounded",
				padding = { 1, 2 },
				title = true,
				title_pos = "center",
				zindex = 1000,
				wo = {
					winblend = 0,
				},
			},
			layout = {
				height = { min = 4, max = 25 },
				width = { min = 20, max = 50 },
				spacing = 3,
				align = "center",
			},
		})
		local wk = require("which-key")
		-- buffer keymaps
		wk.add({
			{ "<leader>b", icon = " ", group = "buffer" },
			{ "<leader>bk", "<cmd>bd!<cr>", desc = "buffer kill" },
			{ "<leader>bc", "<cmd>close<cr>", desc = "buffer close" },
			{ "<leader>bn", "<cmd>bn<cr>", desc = "buffer next" },
			{ "<leader>bp", "<cmd>bp<cr>", desc = "buffer previous" },
			{ "<leader>br", "<cmd>edit<cr>", noremap = true, silent = true, desc = "buffer reload" },
		})
		-- yank keymaps
		wk.add({
			{ "<leader>y", icon = "󰆏 ", group = "yank" },
			{ "<leader>yr", "<cmd>CopyRegexMatchesToRegister<cr>", desc = "yank regex search matches to register" },
		})
		-- file explorer keymaps
		local netrw_win = nil

		local function toggle_netrw_left()
			-- If netrw is already open and valid, close it
			if netrw_win and vim.api.nvim_win_is_valid(netrw_win) then
				vim.api.nvim_win_close(netrw_win, true)
				netrw_win = nil
				return
			end

			-- Open vertical split on the far left
			vim.cmd("topleft vsplit")
			vim.cmd("vertical resize 35")

			-- Open netrw in the split
			vim.cmd("Explore")

			-- Store the window id
			netrw_win = vim.api.nvim_get_current_win()
		end

		wk.add({
			{
				"<leader>e",
				toggle_netrw_left,
				desc = "Toggle Netrw Explorer",
			},
		})
		-- lsp keymaps
		wk.add({
			{ "<leader>l", icon = " ", group = "lsp" },
			{ "<leader>la", icon = " ", "<cmd>lua vim.lsp.buf.code_action()<cr>", desc = "code action" },
			{ "<leader>lh", icon = "󰘥 ", "<cmd>lua vim.lsp.buf.hover({ border = 'rounded' })<cr>", desc = "hover" },
			{ "<leader>lr", icon = "󱖘 ", "<cmd>lua vim.lsp.buf.rename()<cr>", desc = "rename" },
			{
				"<leader>ls",
				icon = "󰘥 ",
				"<cmd>lua vim.lsp.buf.signature_help({ border = 'rounded' })<cr>",
				desc = "signature help",
			},
			{
				"<leader>li",
				icon = " ",
				function()
					vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
				end,
				desc = "toggle inlay hints",
			},
		})
		-- diagnostics keymaps
		wk.add({
			{ "<leader>d", icon = "󰁨 ", group = "diagnostics" },
			{
				"<leader>dn",
				icon = "󱖘 ",
				"<cmd>lua vim.diagnostic.jump({ count = 1, float = true })<cr>",
				desc = "diagnostics next",
			},
			{
				"<leader>dp",
				icon = "󱖚 ",
				"<cmd>lua vim.diagnostic.jump({ count = -1, float = true })<cr>",
				desc = "diagnostics previous",
			},
		})
		-- gitops keymaps [gitsigns and neogit]
		wk.add({
			{ "<leader>g", icon = " ", group = "gitops" },
			{ "<leader>gd", group = "diff" },
			{
				"<leader>gdo",
				function()
					local commit = vim.fn.input("Enter index to diff (default origin/master): ", "origin/master")
					vim.cmd("DiffviewOpen " .. commit)
				end,
				desc = "diffview open",
			},
			{
				"<leader>gdc",
				"<cmd>set hidden<cr><cmd>DiffviewClose<cr><cmd>set nohidden<cr>",
				desc = "diffview close",
			},
			{
				"<leader>gdf",
				"<cmd>set hidden<cr><cmd>DiffviewFileHistory %<cr><cmd>set nohidden<cr>",
				desc = "diffview current file history",
			},
			{ "<leader>gb", "<cmd>lua require('gitsigns').blame_line()<cr>", desc = "blame line" },
			{ "<leader>gf", "<cmd>lua require('gitsigns').diffthis('~1')<cr>", desc = "diff this" },
			{
				"<leader>gg",
				"<cmd>:Neogit<cr>",
				desc = "git status neogit",
				remap = false,
			},
			{ "<leader>gn", "<cmd>lua require('gitsigns').nav_hunk('next')<cr>", desc = "next hunk" },
			{ "<leader>gp", "<cmd>lua require('gitsigns').nav_hunk('prev')<cr>", desc = "previous hunk" },
			{ "<leader>gv", "<cmd>lua require('gitsigns').preview_hunk()<cr>", desc = "preview hunk" },
			{ "<leader>gr", "<cmd>lua require('gitsigns').reset_hunk()<cr>", desc = "reset hunk" },
			{ "<leader>gs", "<cmd>lua require('gitsigns').stage_hunk()<cr>", desc = "stage hunk" },
			{ "<leader>gu", "<cmd>lua require('gitsigns').undo_stage_hunk()<cr>", desc = "undo stage hunk" },
		})
		-- telescope search keymaps
		wk.add({
			{ "<leader>s", icon = " ", group = "search" },
			{
				"<leader>s/",
				icon = "󰮗 ",
				"<cmd>lua require('telescope.builtin').current_buffer_fuzzy_find()<cr>",
				desc = "search in current buffer",
			},
			{
				"<leader>so",
				icon = " ",
				"<cmd>lua require('telescope.builtin').buffers()<cr>",
				desc = "search opened buffers",
			},
			{
				"<leader>s?",
				icon = " ",
				"<cmd>lua require('telescope.builtin').oldfiles()<cr>",
				desc = "search old files",
			},
			{
				"<leader>sd",
				icon = " ",
				"<cmd>lua require('telescope.builtin').lsp_definitions()<cr>",
				desc = "search definitions",
			},
			{
				"<leader>sf",
				icon = " ",
				"<cmd>lua require('telescope.builtin').find_files()<cr>",
				desc = "search files",
			},
			{
				"<leader>sg",
				icon = "󰱽 ",
				"<cmd>lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>",
				desc = "search by grep",
			},
			{
				"<leader>sh",
				icon = "󰘥 ",
				"<cmd>lua require('telescope.builtin').help_tags()<cr>",
				desc = "search help",
			},
			{
				"<leader>si",
				icon = " ",
				"<cmd>lua require('telescope.builtin').diagnostics()<cr>",
				desc = "search diagnostics",
			},
			{
				"<leader>sk",
				icon = " ",
				"<cmd>lua require('telescope.builtin').keymaps()<cr>",
				desc = "search keymaps",
			},
			{
				"<leader>sm",
				icon = " ",
				"<cmd>lua require('telescope.builtin').marks()<cr>",
				desc = "search marks",
			},
			{
				"<leader>sr",
				icon = " ",
				"<cmd>lua require('telescope.builtin').lsp_references()<cr>",
				desc = "search references",
			},
			{
				"<leader>ss",
				icon = " ",
				"<cmd>lua require('telescope.builtin').lsp_document_symbols()<cr>",
				desc = "search symbols",
			},
			{
				"<leader>sw",
				"<cmd>lua require('telescope.builtin').grep_string()<cr>",
				icon = "󰱽 ",
				desc = "search current word",
			},
		})
		-- trouble keymaps
		wk.add({
			{ "<leader>x", icon = "󱖫 ", group = "diagnostics" },
			{
				"<leader>xx",
				"<cmd>Trouble diagnostics toggle<cr>",
				desc = "diagnostics (trouble)",
			},
			{
				"<leader>xX",
				"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
				desc = "buffer diagnostics (trouble)",
			},
			{
				"<leader>cs",
				"<cmd>Trouble symbols toggle focus=false<cr>",
				desc = "symbols (trouble)",
			},
			{
				"<leader>cl",
				"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
				desc = "lsp definitions / references / ... (trouble)",
			},
			{
				"<leader>xL",
				"<cmd>Trouble loclist toggle<cr>",
				desc = "location list (trouble)",
			},
			{
				"<leader>xQ",
				"<cmd>Trouble qflist toggle<cr>",
				desc = "quickfix list (trouble)",
			},
		})
		wk.add({
			{ "<leader>k", icon = " ", group = "keys" },
			{ "<leader>ks", "<cmd>ShowkeysToggle<cr>", desc = "Toggle showkeys" },
		})
		wk.add({
			{ "<leader>q", icon = "󱡠 ", desc = "Quickfix" },
			{ "<leader>qt", "<cmd>Ctoggle<cr>", desc = "Quickfix toggle" },
			{ "<leader>qn", "<cmd>cnext<cr>", desc = "Quickfix next" },
			{ "<leader>qp", "<cmd>cprevious<cr>", desc = "Quickfix previous" },
		})
	end,
}
