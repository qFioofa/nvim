local function config()
	require("nvim-ts-autotag").setup(
		require("qfioofa.plugins.nvim-ts-autotag.options")
	)
end

return {
	"windwp/nvim-ts-autotag",
	config = config,
}
