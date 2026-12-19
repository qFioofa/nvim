-- lazy.nvim backend: bootstrap lazy itself, then hand it the shared spec list
-- (see pluginManager/specs.lua — the same list the pack backend uses).
local specs = require("qfioofa.pluginManager.specs")

local LAZY_URL = "https://github.com/folke/lazy.nvim.git"

local function bootstrap()
	local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

	if not vim.uv.fs_stat(lazypath) then
		vim.notify("Installing lazy.nvim...", vim.log.levels.INFO)
		vim.fn.system({
			"git",
			"clone",
			"--filter=blob:none",
			"--branch=stable",
			LAZY_URL,
			lazypath,
		})
		vim.notify(
			"lazy.nvim installed. Please restart Neovim.",
			vim.log.levels.WARN
		)
	end

	vim.opt.rtp:prepend(lazypath)
end

-- `eager = true` is the backend-neutral way to say "load at startup"; lazy.nvim
-- spells it `lazy = false`. Everything else in a spec is already lazy-shaped.
local function to_lazy(spec)
	if spec.eager then
		spec.eager = nil
		spec.lazy = false
	end
	return spec
end

local function main()
	bootstrap()
	require("lazy").setup({ spec = vim.tbl_map(to_lazy, specs.load()) })
end

return main
