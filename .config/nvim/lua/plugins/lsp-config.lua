return {
	{
		-- [[ Install and config mason ]]
		"williamboman/mason.nvim",
		lazy = false,
		config = function()
			require("mason").setup({
				ui = {
					border = "rounded",
				},
			})
		end,
	},
	{
		-- [[ Install and configure mason-lspconfig ]]
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"bashls",
					"clangd",
					"docker_compose_language_service",
					"dockerls",
					"golangci_lint_ls",
					"gopls",
					"groovyls",
					"helm_ls",
					"jsonls",
					"lua_ls",
					"terraformls",
					"yamlls",
				},
				automatic_enable = {
					exclude = { "lua_ls", "gopls", "ruff", "basedpyright", "yamlls" },
				},
			})
		end,
		opts = {
			auto_install = true,
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					"basedpyright",
					"black",
					"goimports",
					"hadolint",
					"ruff",
					"shfmt",
					"stylua",
					"prettier",
					"clang-format",
				},
			})
		end,
	},
	{
		-- [[ Install and configure nvim-lspconfig ]]
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		lazy = false,
		event = { "BufReadPre", "BufNewFile", "BufEnter" },
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			vim.lsp.config("bashls", {
				capabilities = capabilities,
			})
			vim.lsp.enable({ "bashls" })

			vim.lsp.config("dockerls", {
				capabilities = capabilities,
			})
			vim.lsp.enable({ "dockerls" })

			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
			})

			vim.lsp.config("terraformls", {
				capabilities = capabilities,
			})

			vim.lsp.enable({ "lua_ls" })

			vim.lsp.config("basedpyright", {
				capabilities = capabilities,
				settings = {
					basedpyright = {
						disableOrganizeImports = true,
						disableDiagnostics = true,
						analysis = {
							typeCheckingMode = "basic",
							inlayHints = {
								variableTypes = true,
								functionReturnTypes = true,
								parameterTypes = true,
								callArgumentNames = true,
							},
						},
					},
				},
			})
			vim.lsp.enable({ "basedpyright" })

			vim.lsp.config("ruff", {
				capabilities = capabilities,
			})
			vim.lsp.enable({ "ruff" })

			vim.lsp.config("gopls", {
				capabilities = capabilities,
				settings = {
					gopls = {
						hints = {
							assignVariableTypes = true,
							compositeLiteralFields = true,
							constantValues = true,
							functionTypeParameters = true,
							parameterNames = true,
							rangeVariableTypes = true,
						},
					},
				},
			})
			vim.lsp.enable({ "gopls" })

			vim.lsp.config("clangd", {
				capabilities = capabilities,
			})
			vim.lsp.enable({ "clangd" })

			vim.lsp.config("golangci_lint_ls", {
				capabilities = capabilities,
				cmd = { "golangci-lint-langserver" },
				filetypes = { "go", "gomod" },
				init_options = {
					command = {
						"golangci-lint",
						"run",
						"--output.json.path",
						"stdout",
						"--show-stats=false",
						"--issues-exit-code=1",
					},
				},
			})
			vim.lsp.enable({ "golangci_lint_ls" })

			vim.lsp.config("helm_ls", {
				capabilities = capabilities,
				settings = {
					["helm-ls"] = {
						yamlls = {
							path = "yaml-language-server",
						},
					},
				},
				filetypes = { "helm" },
				root_dir = function(bufnr, on_dir)
					local fname = vim.api.nvim_buf_get_name(bufnr)
					local root = vim.fs.dirname(
						vim.fs.find({ "Chart.yaml" }, { path = fname, upward = true })[1]
					)
					if root then on_dir(root) end
				end,
			})
			vim.lsp.enable({ "helm_ls" })

			vim.lsp.config("groovyls", {
				capabilities = capabilities,
				cmd = { "groovy-language-server" },
				filetypes = { "groovy" },
				root_dir = function(bufnr, on_dir)
					local fname = vim.api.nvim_buf_get_name(bufnr)
					local root = vim.fs.dirname(
						vim.fs.find({ "settings.gradle", "build.gradle", ".git" }, { path = fname, upward = true })[1]
					)
					if root then on_dir(root) end
				end,
			})
			vim.lsp.enable({ "groovyls" })

			require("val.yaml").setup(capabilities)
		end,
	},
}
