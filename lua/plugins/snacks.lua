return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		dashboard = {
			formats = {
				key = function(item)
					return { { "[", hl = "special" }, { item.key, hl = "key" }, { "]", hl = "special" } }
				end,
			},
			sections = {
				{ section = "header" },
				{ section = "startup" },
			},
		},
		lazygit = {},
		input = {},
		picker = {},
		terminal = {},
	},
	keys = {
		-- keymaps for the plugin
		-- you can use the string "<Plug>(snacks-<command>)" to map to the default keymaps
		-- or you can map to a custom keymap
		-- for example:
		-- ["n|<C-p>"] = "<Plug>(snacks-toggle)",
		-- ["n|<leader>g"] = "<Plug>(snacks-lazygit)",
		{
			"<leader>lg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
	},
}
