local function config()
	local ok, plugin = pcall(require, "physical-keyboard")
	if not ok then
		return
	end

	plugin.setup(require("qfioofa.plugins.physical-keyboard.options"))
end

return {
	"qFioofa/physical-keyboard.nvim",
	keys = require("qfioofa.plugins.physical-keyboard.keymaps"),
	config = config,
}
