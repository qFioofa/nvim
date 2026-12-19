return {
	{
		"K",
		function()
			require("hover").open()
		end,
		desc = "hover.nvim (open)",
	},
	{
		"gK",
		function()
			require("hover").enter()
		end,
		desc = "hover.nvim (enter)",
	},
	{
		"<C-p>",
		function()
			require("hover").switch("previous")
		end,
		desc = "hover.nvim (previous source)",
	},
	{
		"<C-n>",
		function()
			require("hover").switch("next")
		end,
		desc = "hover.nvim (next source)",
	},
}
