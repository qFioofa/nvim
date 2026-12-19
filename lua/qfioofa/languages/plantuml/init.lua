-- PlantUML language module: filetype detection + comment string.
local options = require("qfioofa.languages.plantuml.options")

local M = {}

M.ft = options.filetypes

function M.setup()
	vim.filetype.add({ extension = options.extensions })
end

function M.start()
	vim.bo.commentstring = options.commentstring
end

return M
