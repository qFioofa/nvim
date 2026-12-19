local function config()
	require("notify").setup(require("qfioofa.plugins.notify.options"))
end

return {
	"rcarriga/nvim-notify",
	keys = require("qfioofa.plugins.notify.keymaps"),
	init = function()
		-- Override vim.notify early, so startup messages use nvim-notify.
		vim.notify = require("notify")
	end,
	config = config,
}
