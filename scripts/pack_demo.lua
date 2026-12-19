-- Unit tests for the pack backend's pure helpers (`make self-test`).
-- Run with: nvim --clean -l scripts/pack_demo.lua
local root = vim.fn.getcwd()
package.path = root
	.. "/lua/?.lua;"
	.. root
	.. "/lua/?/init.lua;"
	.. package.path

require("qfioofa.pluginManager.backends.pack").demo()
