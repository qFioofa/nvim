local M = {}

local function main_branch()
	return vim.fn.has("nvim-0.12") == 1
end

local function config_master()
	require("qfioofa.plugins.treesitter.plantuml").register_master()
	require("nvim-treesitter.configs").setup(
		require("qfioofa.plugins.treesitter.options")
	)
	if main_branch() then
		require("qfioofa.plugins.treesitter.patch")()
	end
end

local function config_main()
	require("qfioofa.plugins.treesitter.main")()
end

local function has_main_api()
	local ok, ts = pcall(require, "nvim-treesitter")
	return ok and type(ts.install) == "function"
end

function M.setup()
	if has_main_api() then
		config_main()
	else
		config_master()
	end
end

return M
