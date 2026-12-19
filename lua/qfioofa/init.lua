local utils = require("qfioofa.core.utils")
local save_init = utils.save_init
local roots = utils.roots

local order = {
	roots.options .. "init",
	roots.pluginManager .. "init",
	roots.languages .. "init",
}

local function main()
	for _, module in ipairs(order) do
		save_init(module)
	end
end

return main
