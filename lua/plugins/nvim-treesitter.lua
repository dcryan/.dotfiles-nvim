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

		-- Swift's default branch has no generated parser, and the frozen master branch
		-- runs `tree-sitter generate --no-bindings`, a flag current CLIs have dropped.
		-- Upstream's pre-generated commit needs no CLI. Stay on 0.7.0: 0.7.1 dropped the
		-- "#available" node that master's highlights.scm uses, which breaks highlighting.
		local swift = require("nvim-treesitter.parsers").get_parser_configs().swift
		swift.install_info.revision = "fadd0a0188f4bff57bdfc9ba829ae71b7b01488b" -- 0.7.0, generated
		swift.install_info.requires_generate_from_grammar = false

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
