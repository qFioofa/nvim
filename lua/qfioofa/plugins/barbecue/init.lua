local function config()
	local ok, barbecue = pcall(require, "barbecue")
	if not ok then
		return
	end

	barbecue.setup(require("qfioofa.plugins.barbecue.options"))
end

return {
	"utilyre/barbecue.nvim",
	name = "barbecue",
	dependencies = {
		"SmiteshP/nvim-navic",
		"nvim-tree/nvim-web-devicons",
	},
	config = config,
}
