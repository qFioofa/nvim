local function config()
	local ok, nvim_tree = pcall(require, "nvim-tree")
	if not ok then
		return
	end

	local keymaps = require("qfioofa.plugins.nvim-tree.keymaps")
	local options = require("qfioofa.plugins.nvim-tree.options")
	options.on_attach = keymaps.on_attach

	nvim_tree.setup(options)
end

return {
	"nvim-tree/nvim-tree.lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	keys = require("qfioofa.plugins.nvim-tree.keymaps").keys,
	config = config,
}
