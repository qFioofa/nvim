-- Language registry. One module per language under lua/qfioofa/languages/<name>/
-- (see AGENTS.md "Module standard"): init.lua returns
--   { ft = { ... }, setup = optional, start = function() ... end }
-- `setup()` runs once at startup (filetype registration and the like),
-- `start()` runs on every FileType match (buffer-local options and keymaps).
local LANGUAGES = { "java", "plantuml", "ruby" }

local function main()
	local group = vim.api.nvim_create_augroup("qfioofa-languages", {
		clear = true,
	})
	local modules = {}
	for _, name in ipairs(LANGUAGES) do
		modules[#modules + 1] = require("qfioofa.languages." .. name)
	end

	for _, module in ipairs(modules) do
		if type(module.setup) == "function" then
			module.setup()
		end
	end

	for _, module in ipairs(modules) do
		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = module.ft,
			callback = function()
				module.start()
			end,
		})
	end
end

return main
