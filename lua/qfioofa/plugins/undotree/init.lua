return {
	"mbbill/undotree",
	init = function()
		vim.g.undotree_SetFocusWhenToggle = 1
	end,
	keys = require("qfioofa.plugins.undotree.keymaps"),
}
