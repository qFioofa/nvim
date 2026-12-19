local function config()
	require("lsp_signature").setup(
		require("qfioofa.plugins.lsp_signature.options")
	)
end

return {
	"ray-x/lsp_signature.nvim",
	config = config,
}
