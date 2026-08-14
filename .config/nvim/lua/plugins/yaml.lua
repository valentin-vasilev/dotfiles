return {
	{
		"neovim/nvim-lspconfig",
		ft = { "yaml" },
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			local function is_helm_chart(fname)
				local dir = vim.fn.fnamemodify(fname, ":h")
				while dir ~= "/" and dir ~= "" do
					if vim.fn.filereadable(dir .. "/Chart.yaml") == 1 then
						return true
					end
					local parent = vim.fn.fnamemodify(dir, ":h")
					if parent == dir then
						break
					end
					dir = parent
				end
				return false
			end

			vim.lsp.config("yamlls", {
				capabilities = capabilities,
				filetypes = { "yaml" },
				root_dir = function(bufnr, on_dir)
					local fname = vim.api.nvim_buf_get_name(bufnr)
					if is_helm_chart(fname) then
						return
					end
					local root = vim.fs.dirname(vim.fs.find({ ".git" }, { path = fname, upward = true })[1])
						or vim.fn.fnamemodify(fname, ":h")
					on_dir(root)
				end,
				settings = {
					yaml = {
						validate = true,
						hover = true,
						completion = true,
						format = {
							enable = false,
						},
						schemaStore = {
							enable = false,
							url = "",
						},
						schemas = {
							-- Kubernetes — all resource types via direct schema URL
							["https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.31.0-standalone-strict/all.json"] = {
								"**/*.yaml",
								"**/*.yml",
							},
							-- Helm
							["https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/chart.json"] = "Chart.yaml",
							["https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/helmvalues.json"] = {
								"values.yaml",
								"values-*.yaml",
								"*/values/*.yaml",
							},
							-- Argo Workflows
							["https://raw.githubusercontent.com/argoproj/argo-workflows/master/api/jsonschema/schema.json"] = {
								"*workflow*.yaml",
								"*workflows*.yaml",
							},
							-- ArgoCD
							["https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/argoproj.io/application_v1alpha1.json"] = "*application*.yaml",
							["https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/argoproj.io/appproject_v1alpha1.json"] = "*appproject*.yaml",
							-- Argo Rollouts
							["https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/argoproj.io/rollout_v1alpha1.json"] = "*rollout*.yaml",
							-- Argo Events
							["https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/argoproj.io/eventsource_v1alpha1.json"] = "*eventsource*.yaml",
							["https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/argoproj.io/sensor_v1alpha1.json"] = "*sensor*.yaml",
							-- GitHub Actions
							["https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/github-workflow.json"] = {
								".github/workflows/*.yaml",
								".github/workflows/*.yml",
							},
							-- Docker Compose
							["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = {
								"docker-compose*.yaml",
								"docker-compose*.yml",
								"compose*.yaml",
								"compose*.yml",
							},
							-- Kustomize
							["https://raw.githubusercontent.com/SchemaStore/schemastore/master/src/schemas/json/kustomization.json"] = {
								"kustomization.yaml",
								"kustomization.yml",
							},
						},
					},
				},
			})
			vim.lsp.enable({ "yamlls" })
		end,
	},
}
