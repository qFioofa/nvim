local utils = require("qfioofa.core.utils")
local root = utils.roots.options
local save_init = utils.save_init

local MODULES = { "options", "keymaps", "commands", "autocommand" }

local function main()
	for _, name in ipairs(MODULES) do
		save_init(root .. name)
	end
end

return main
