vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			workspace = { library = vim.api.nvim_get_runtime_file("", true) },
			telemetry = { enable = false },
		},
	},
})

vim.lsp.config("yamlls", {
	settings = {
		yaml = {
			schemas = {
				kubernetes = {
					"**/k8s/*.yaml",
					"**/k8s/*.yml",
					"**/kubernetes/*.yaml",
					"**/kubernetes/*.yml",
					"**/manifests/*.yaml",
					"**/manifests/*.yml",
					"*.k8s.yaml",
					"*.k8s.yml",
				},
			},
		},
	},
})

vim.lsp.enable({
	"lua_ls",
	"gopls",
	"clangd",
	"rust_analyzer",
	"bashls",
	"yamlls",
	"ansiblels",
	"taplo",
	"biome",
	"terraformls",
	"dockerls",
	"docker_compose_language_service",
})

require("luasnip.loaders.from_vscode").lazy_load()
