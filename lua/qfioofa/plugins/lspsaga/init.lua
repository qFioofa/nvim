local function config()
	require("lspsaga").setup(require("qfioofa.plugins.lspsaga.options"))
end

return {
	"nvimdev/lspsaga.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	keys = require("qfioofa.plugins.lspsaga.keymaps"),
	config = config,
}
