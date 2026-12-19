local M = {}

function M.setup()
	local opts = require("qfioofa.plugins.avante.options")
	local shortcuts = require("qfioofa.plugins.avante.shortcuts")
	opts.shortcuts =
		vim.list_extend(vim.deepcopy(opts.shortcuts or {}), shortcuts.load())
	require("avante").setup(opts)
	require("qfioofa.plugins.avante.mode").apply()
end

return M
