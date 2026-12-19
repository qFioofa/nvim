-- Profile selection: NVIM_PROFILE / vim.g.qfioofa_profile override the default,
-- which is `pack` on Neovim 0.12+ and `lazy` otherwise. Unknown values fall
-- back to the default instead of crashing the boot.
local VALID = { lazy = true, pack = true }

local function default()
	return vim.fn.has("nvim-0.12") == 1 and "pack" or "lazy"
end

local override = vim.env.NVIM_PROFILE or vim.g.qfioofa_profile
if override and override ~= "" then
	if VALID[override] then
		return override
	end
	vim.notify(
		("[profile] unknown NVIM_PROFILE=%q (expected lazy|pack), using %s"):format(
			tostring(override),
			default()
		),
		vim.log.levels.WARN
	)
end

return default()
