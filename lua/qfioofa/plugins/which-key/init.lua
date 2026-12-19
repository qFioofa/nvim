local function config()
	require("which-key").setup(require("qfioofa.plugins.which-key.options"))
end

return {
	"folke/which-key.nvim",
	config = config,
}
