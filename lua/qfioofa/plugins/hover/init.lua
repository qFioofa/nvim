local function config()
	local ok, hover = pcall(require, "hover")
	if not ok then
		return
	end

	hover.config(require("qfioofa.plugins.hover.options"))
	vim.o.mousemoveevent = true
end

return {
	"lewis6991/hover.nvim",
	keys = require("qfioofa.plugins.hover.keymaps"),
	config = config,
}
