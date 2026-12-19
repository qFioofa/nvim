local function config()
	require("toggleterm").setup(require("qfioofa.plugins.toggleterm.options"))
end

return {
	"akinsho/toggleterm.nvim",
	keys = require("qfioofa.plugins.toggleterm.keymaps"),
	config = config,
}
