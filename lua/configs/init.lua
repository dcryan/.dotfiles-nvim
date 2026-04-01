require("configs.set")
require("configs.remap")

vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
		vim.opt_local.spell = true
		vim.opt_local.textwidth = 80
		vim.opt_local.linebreak = true
	end,
})

-- Jump to first diff when entering diff mode
vim.api.nvim_create_autocmd("OptionSet", {
	pattern = "diff",
	callback = function()
		vim.notify("Diff option changed to: " .. tostring(vim.v.option_new))
		if vim.v.option_new == true then
			vim.notify("Jumping to first diff")
			vim.defer_fn(function()
				vim.cmd("normal! gg")
				vim.cmd("normal! ]c")
			end, 100)
		end
	end,
})
