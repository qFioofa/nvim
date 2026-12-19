local function config()
	require("diffview").setup(require("qfioofa.plugins.diffview.options"))
end

return {
	"sindrets/diffview.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = require("qfioofa.plugins.diffview.keymaps"),
	config = config,
}
