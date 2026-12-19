-- Global autocmds. Language-specific settings (indentation, filetype
-- detection) live in lua/qfioofa/languages/<ft>/ — see AGENTS.md.

-- Briefly highlight yanked text as visual feedback.
vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})
