return {
	{
		"<leader>eb",
		function()
			require("neo-tree.command").execute({
				toggle = true,
				source = "buffers",
				position = "right",
			})
		end,
		desc = "Toggle buffer explorer",
	},
}
