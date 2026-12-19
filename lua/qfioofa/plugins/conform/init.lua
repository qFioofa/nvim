local function config()
	require("conform").setup(require("qfioofa.plugins.conform.options"))
end

return {
	"stevearc/conform.nvim",
	keys = require("qfioofa.plugins.conform.keymaps"),
	config = config,
}
