-- Active colorscheme. Alternatives (swap repo + options to switch):
--   oskarnurm/koda.nvim        (theme = { dark = "dark", light = "glade" })
--   ellisonleao/gruvbox.nvim
--   bettervim/yugen
--   rose-pine/neovim           (name = "rose-pine")
--   Mofiqul/vscode.nvim
local function config()
	require("yugen-ash").setup(require("qfioofa.plugins.colorscheme.options"))
	vim.cmd("colorscheme yugen-ash")
end

return {
	"qfioofa/yugen-ash.nvim",
	priority = 1000,
	eager = true,
	config = config,
}
