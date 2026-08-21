vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = { "*/templates/*.yaml", "*/templates/*.tpl", "*.tpl", "helmfile*.yaml" },
	callback = function(args)
		local fname = vim.fn.fnamemodify(args.file, ":t")
		if fname:match("workflow") then
			vim.bo.filetype = "yaml"
		else
			vim.bo.filetype = "helm"
		end
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "helm", "yaml" },
	callback = function(args)
		local parser = vim.bo[args.buf].filetype == "helm" and "helm" or "yaml"
		vim.treesitter.start(args.buf, parser)
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "yaml", "helm" },
	callback = function(args)
		vim.opt_local.foldmethod = "expr"
		vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
		vim.opt_local.foldlevel = 1
		vim.opt_local.foldlevelstart = 1
		vim.opt_local.foldenable = true
		vim.opt_local.foldtext = "v:lua.require('val.foldtext')()"
		vim.opt_local.fillchars:append({ fold = " " })
	end,
})

vim.api.nvim_create_autocmd("BufWinEnter", {
	pattern = { "*.yaml", "*.yml" },
	callback = function(args)
		if vim.bo[args.buf].filetype ~= "yaml" and vim.bo[args.buf].filetype ~= "helm" then
			return
		end
		vim.opt_local.foldmethod = "expr"
		vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
		vim.opt_local.foldlevel = 1
		vim.opt_local.foldlevelstart = 1
		vim.opt_local.foldenable = true
		vim.opt_local.foldtext = "v:lua.require('val.foldtext')()"
		vim.opt_local.fillchars:append({ fold = " " })
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		vim.opt_local.spell = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "netrw",
	callback = function()
		vim.keymap.set("n", "%", function()
			local filename = vim.fn.input("New file: ")
			if filename == "" then
				return
			end

			-- current netrw directory
			local dir = vim.b.netrw_curdir or vim.fn.getcwd()
			local filepath = dir .. "/" .. filename

			-- create empty file if it doesn't exist
			if vim.fn.filereadable(filepath) == 0 then
				vim.fn.writefile({}, filepath)
			end

			-- go to previous window and open file there
			vim.cmd("wincmd p")
			vim.cmd("edit " .. vim.fn.fnameescape(filepath))

			-- optionally return focus to netrw sidebar:
			-- vim.cmd("wincmd p")
		end, {
			buffer = true,
			desc = "Create file and open outside netrw",
		})
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client then
			client.server_capabilities.documentHighlightProvider = false
		end
	end,
})

local group = vim.api.nvim_create_augroup("RestoreCursorPosition", { clear = true })

vim.api.nvim_create_autocmd("BufReadPost", {
	group = group,
	callback = function(event)
		local bt = vim.bo[event.buf].buftype

		if bt ~= "" then
			return
		end

		local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
		local line_count = vim.api.nvim_buf_line_count(event.buf)

		if mark[1] > 0 and mark[1] <= line_count then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})
