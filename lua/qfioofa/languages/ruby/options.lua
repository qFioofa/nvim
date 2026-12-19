-- Ruby / Rails: 2-space indentation is the community standard.
local M = {}

M.filetypes = { "ruby", "eruby", "haml", "slim" }

M.indent = {
	expandtab = true,
	shiftwidth = 2,
	tabstop = 2,
	softtabstop = 2,
}

return M
