local function config()
	local ok, context = pcall(require, "treesitter-context")
	if not ok then
		return
	end

	context.setup(require("qfioofa.plugins.treesitter-context.options"))
end

return {
	"nvim-treesitter/nvim-treesitter-context",
	keys = require("qfioofa.plugins.treesitter-context.keymaps"),
	config = config,
}
