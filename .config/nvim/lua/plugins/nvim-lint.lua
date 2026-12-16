-- make ansible, yaml and docker compose be interpreted differently
vim.filetype.add({
	pattern = {
		[".*/playbooks/.*%.yml"] = "yaml.ansible",
		[".*/roles/.*%.yml"] = "yaml.ansible",
		[".*/docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
		[".*/compose%.ya?ml"] = "yaml.docker-compose",
	},
})

require("lint").linters_by_ft = { --some of these need to be installed from package manager
	c = { "cppcheck" },
	cpp = { "cppcheck" },
--	rust = { "clippy" },
	go = { "golangcilint" },
	lua = { "luacheck" },
	sh = { "shellcheck" },
	json = { "biomejs" },
	yaml = { "yamllint" },
	["yaml.ansible"] = { "ansible_lint" },
	["yaml.docker-compose"] = { "yamllint" },
	dockerfile = { "hadolint" },
	terraform = { "tflint", "terraform_validate" },
}

-- lints on close, see autocmd
