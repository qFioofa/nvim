-- Ruby / Rails language module: buffer-local indentation and keymaps.
local keymaps = require("qfioofa.languages.ruby.keymaps")
local options = require("qfioofa.languages.ruby.options")

local M = {}

M.ft = options.filetypes

function M.start()
	for name, value in pairs(options.indent) do
		vim.bo[name] = value
	end
	keymaps.setup()
end

return M
