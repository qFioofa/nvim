-- Shared snacks picker layout: J/K scroll the preview in input/list/preview
-- windows; the picker closes on confirm.
local M = {}

function M.opts(opts)
	opts = opts or {}
	opts.layout = opts.layout or { preset = "telescope", preview = true }
	opts.auto_close = true
	opts.jump = vim.tbl_extend("force", { close = true }, opts.jump or {})

	local win = opts.win or {}
	win.input = win.input or {}
	win.input.keys = vim.tbl_extend("force", {
		J = { "preview_scroll_down", mode = { "i", "n" } },
		K = { "preview_scroll_up", mode = { "i", "n" } },
	}, win.input.keys or {})
	win.list = win.list or {}
	win.list.keys = vim.tbl_extend("force", {
		J = "preview_scroll_down",
		K = "preview_scroll_up",
	}, win.list.keys or {})
	win.preview = win.preview or {}
	win.preview.keys = vim.tbl_extend("force", {
		J = "preview_scroll_down",
		K = "preview_scroll_up",
	}, win.preview.keys or {})
	opts.win = win
	return opts
end

return M
