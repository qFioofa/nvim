local function config()
	local ok, noice = pcall(require, "noice")
	if not ok then
		return
	end

	noice.setup(require("qfioofa.plugins.noice.options"))
end

return {
	"folke/noice.nvim",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"rcarriga/nvim-notify",
	},
	keys = require("qfioofa.plugins.noice.keymaps"),
	config = config,
}
