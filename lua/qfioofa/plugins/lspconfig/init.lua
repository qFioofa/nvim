-- nvim-lspconfig + Mason. Capabilities come from cmp_nvim_lsp (nvim-cmp lives
-- in plugins/cmp); everything else is shared.
local function config()
	local capabilities = require("cmp_nvim_lsp").default_capabilities()
	require("qfioofa.plugins.lspconfig.shared")(capabilities)
end

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{
			"williamboman/mason.nvim",
			config = function()
				require("mason").setup()
			end,
		},
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		{
			"j-hui/fidget.nvim",
			config = function()
				require("fidget").setup({})
			end,
		},
		{
			"folke/neodev.nvim",
			config = function()
				require("neodev").setup({})
			end,
		},
	},
	config = config,
}
