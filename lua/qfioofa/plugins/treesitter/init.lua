local function main_branch()
	return vim.fn.has("nvim-0.12") == 1
end

return {
	"nvim-treesitter/nvim-treesitter",
	branch = main_branch() and "main" or "master",
	build = ":TSUpdate",
	config = function()
		require("qfioofa.plugins.treesitter.config").setup()
	end,
}
