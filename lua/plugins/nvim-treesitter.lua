local parser_install_dir = vim.fn.stdpath("data") .. "/treesitter"

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "master",
	build = ":TSUpdate",
	event = { "BufReadPre", "BufNewFile" },
	cmd = { "TSInstall", "TSInstallSync", "TSUpdate", "TSUpdateSync", "TSUninstall" },
	opts = {
		parser_install_dir = parser_install_dir,
		highlight = { enable = true },
		indent = { enable = true },
		ensure_installed = {
			"bash",
			"c",
			"css",
			"gitignore",
			"hcl",
			"html",
			"htmldjango",
			"javascript",
			"json",
			"kotlin",
			"lua",
			"markdown",
			"markdown_inline",
			"prisma",
			"python",
			"query",
			"regex",
			"swift",
			"terraform",
			"tsx",
			"typescript",
			"vim",
			"vimdoc",
			"yaml",
			"svelte",
		},
		incremental_selection = {
			enable = true,
			keymaps = {
				init_selection = "<C-space>",
				node_incremental = "<C-space>",
				scope_incremental = false,
				node_decremental = "<BS>",
			},
		},
	},
	config = function(_, opts)
		vim.opt.runtimepath:append(parser_install_dir)
		require("nvim-treesitter.configs").setup(opts)

		-- The master branch's directive predates multi-node captures (nvim 0.10+),
		-- so match[id] is a list and it crashes with "attempt to call method 'range'".
		vim.treesitter.query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
			local nodes = match[pred[2]]
			local node = type(nodes) == "table" and nodes[1] or nodes
			if not node then
				return
			end
			local alias = vim.treesitter.get_node_text(node, bufnr):lower()
			metadata["injection.language"] = vim.treesitter.language.get_lang(alias) or alias
		end, { force = true, all = false })
	end,
}
