local picker_opts = require("qfioofa.plugins.snacks.picker_opts").opts

local M = {}

function M.find_files()
	require("snacks").picker.explorer(picker_opts({
		title = " Files ",
		focus = "input",
		follow_file = false,
		hidden = false,
		ignored = false,
		layout = { preset = "default", preview = true },
	}))
end

function M.find_config()
	require("snacks").picker.explorer(picker_opts({
		title = " Config ",
		focus = "input",
		follow_file = false,
		hidden = false,
		ignored = false,
		cwd = vim.fn.stdpath("config"),
	}))
end

function M.grep()
	require("snacks").picker.pick(
		"grep_grouped",
		picker_opts({
			title = " Grep ",
		})
	)
end

return M
