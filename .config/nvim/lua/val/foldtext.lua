return function()
	local line = vim.api.nvim_buf_get_lines(0, vim.v.foldstart - 1, vim.v.foldstart, true)[1]
	return "▶ " .. line:gsub("^%s*", "")
end
