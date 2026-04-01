return {
	{
		"blakedietz/tokyonight.nvim",
		branch = "feat/colors-chemes/dracula-pro",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
			dim_inactive = true,
			on_highlights = function(hl, c)
				-- Make borders slightly more legible VertSplit didn't seem to do anything
				hl.WinSeparator = {
					fg = c.cyan,
				}
			end,
		},
	},
}
