local function config()
	local ok, auto_save = pcall(require, "auto-save")
	if not ok then
		return
	end

	auto_save.setup(require("qfioofa.plugins.auto-save.options"))
end

return {
	"okuuva/auto-save.nvim",
	eager = true,
	keys = require("qfioofa.plugins.auto-save.keymaps"),
	config = config,
}
