-- Detects each file's existing indentation (tabs vs spaces, width) on open and
-- sets expandtab/shiftwidth/tabstop to match. The defaults in
-- options/options.lua (shiftwidth/tabstop = 4) still apply to brand-new files;
-- guess-indent only overrides when a file has a clear style.
local function config()
	require("guess-indent").setup(
		require("qfioofa.plugins.guess-indent.options")
	)
end

return {
	"NMAC427/guess-indent.nvim",
	config = config,
}
