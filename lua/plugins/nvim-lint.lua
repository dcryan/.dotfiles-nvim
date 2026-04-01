return {
	"mfussenegger/nvim-lint",
	event = {
		"BufReadPre",
		"BufNewFile",
	},
	opts = {
		linters_by_ft = {
			bash = { "shellcheck" },
			css = { "stylelint" },
			dockerfile = { "hadolint" },
			html = { "stylelint" },
			java = { "checkstyle" },
			javascript = { "eslint" },
			javascriptreact = { "eslint" },
			json = { "jsonlint" },
			jsonc = { "jsonlint" },
			lua = { "luacheck" },
			markdown = { "markdownlint-cli2" },
			python = { "flake8" },
			sh = { "shellcheck" },
			svelte = { "eslint" },
			terraform = { "tflint" },
			typescript = { "eslint" },
			typescriptreact = { "eslint" },
			yaml = { "yamllint" },
			zsh = { "shellcheck" },
		},
	},
	config = function(_, opts)
		local lint = require("lint")

		lint.linters_by_ft = opts.linters_by_ft

		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave", "TextChanged" }, {
			group = lint_augroup,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
