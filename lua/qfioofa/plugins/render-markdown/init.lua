local function config()
	require("render-markdown").setup(
		require("qfioofa.plugins.render-markdown.options")
	)
end

return {
	"meanderingprogrammer/render-markdown.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-mini/mini.nvim",
	},
	keys = require("qfioofa.plugins.render-markdown.keymaps"),
	config = config,
}
