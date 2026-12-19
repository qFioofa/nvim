---@module 'render-markdown'
---@type render.md.UserConfig
return {
	file_types = { "markdown", "Avante", "markdown.Avante" },
	heading = {
		width = "block",
		left_pad = 0,
		right_pad = 1,
	},
	code = {
		width = "block",
		right_pad = 1,
	},
	indent = { enabled = false },
	pipe_table = {
		preset = "round",
		cell = "padded",
		alignment_indicator = "─",
	},
}
