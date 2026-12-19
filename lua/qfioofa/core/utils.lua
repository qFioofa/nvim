-- Shared helpers for the whole config. Kept tiny on purpose: everything that
-- is not a helper belongs to a module (core/buffers, options/, languages/,
-- plugins/).
local ROOTS = {
	config = "qfioofa.",
	core = "qfioofa.core.",
	options = "qfioofa.options.",
	plugins = "qfioofa.plugins.",
	pluginManager = "qfioofa.pluginManager.",
	languages = "qfioofa.languages.",
}

local M = {}

local function is_editable(bufnr)
	if bufnr == nil or bufnr == 0 then
		bufnr = vim.api.nvim_get_current_buf()
	end
	if not vim.api.nvim_buf_is_valid(bufnr) then
		return false
	end

	local bo = vim.bo[bufnr]
	if bo.buftype ~= "" or bo.readonly or not bo.modifiable then
		return false
	end

	local name = vim.api.nvim_buf_get_name(bufnr)
	if
		name:match("^diffview://")
		or name:match("^fugitive://")
		or name:match("^oil://")
		or name:match("^term://")
	then
		return false
	end

	return true
end

function M.warn(message)
	if not message or type(message) ~= "string" then
		vim.notify("warn: need message to display", vim.log.levels.ERROR)
		return
	end
	vim.notify(message, vim.log.levels.WARN)
end

-- Require `module` (a full module name, e.g. ROOTS.options .. "options")
-- and call it when it returns a function. A module that is simply missing
-- degrades to a warning; a module that raises an error is re-raised, so a
-- broken core module never boots a half-configured editor.
function M.save_init(module)
	if not module or type(module) ~= "string" or module == "" then
		M.warn("[save_init] module should be a non-empty string")
		return
	end

	local full_module_path = module
	local ok, result = pcall(require, full_module_path)

	if not ok then
		local message = tostring(result)
		if
			message:find(
				"module '" .. full_module_path .. "' not found",
				1,
				true
			)
		then
			M.warn("[save_init] | " .. full_module_path .. " | not found")
		else
			error("[save_init] | " .. full_module_path .. " | " .. message, 0)
		end
		return
	end

	if type(result) == "function" then
		result()
	end
end

M.is_editable = is_editable
M.roots = ROOTS

return M
