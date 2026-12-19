-- Shared plugin spec loader. Both backends (lazy.nvim and vim.pack) consume
-- the same list, so a plugin behaves identically on both profiles:
--
--   * every directory under lua/qfioofa/plugins/ is one plugin module; its
--     init.lua returns a spec or an array of specs;
--   * directories starting with `_` (e.g. `_disabled/`) are never scanned;
--   * a spec with `enabled = false` is dropped here: it is not installed, not
--     loaded and its `keys` are never registered.
--
-- The list is sorted by `priority` (desc, default 50); ties keep the
-- alphabetical directory order, so the result is deterministic.
local M = {}

local function plugin_root()
	return vim.fn.stdpath("config") .. "/lua/qfioofa/plugins"
end

local function list_plugin_dirs()
	local dirs = {}
	local fs = vim.uv.fs_scandir(plugin_root())
	while fs do
		local name, typ = vim.uv.fs_scandir_next(fs)
		if not name then
			break
		end
		if typ == "directory" and name:sub(1, 1) ~= "_" then
			dirs[#dirs + 1] = name
		end
	end
	table.sort(dirs)
	return dirs
end

local function as_specs(mod)
	if type(mod) ~= "table" then
		return {}
	end
	if type(mod[1]) == "string" then
		return { mod }
	end
	local out = {}
	for _, spec in ipairs(mod) do
		if type(spec) == "table" and type(spec[1]) == "string" then
			out[#out + 1] = spec
		end
	end
	return out
end

-- Returns the flattened, enabled, priority-sorted spec list.
function M.load()
	local specs = {}
	local errors = {}

	for _, name in ipairs(list_plugin_dirs()) do
		local ok, mod = pcall(require, "qfioofa.plugins." .. name)
		if not ok then
			errors[#errors + 1] = "[plugins] failed to load "
				.. name
				.. "\n"
				.. tostring(mod)
		else
			for _, spec in ipairs(as_specs(mod)) do
				if spec.enabled ~= false then
					specs[#specs + 1] = spec
				end
			end
		end
	end

	if #errors > 0 then
		vim.notify(table.concat(errors, "\n"), vim.log.levels.ERROR)
	end

	local indexed = {}
	for i, spec in ipairs(specs) do
		indexed[i] = { spec = spec, order = i }
	end
	table.sort(indexed, function(a, b)
		local pa, pb = a.spec.priority or 50, b.spec.priority or 50
		if pa ~= pb then
			return pa > pb
		end
		return a.order < b.order
	end)
	for i, item in ipairs(indexed) do
		specs[i] = item.spec
	end
	return specs
end

return M
