local function config()
	require("flash").setup(require("qfioofa.plugins.flash.options"))
end

-- Disabled on purpose: `<leader>s`-prefixed jumps are handled by snacks/telescope.
return {
	"folke/flash.nvim",
	enabled = false,
	keys = require("qfioofa.plugins.flash.keymaps"),
	config = config,
}
