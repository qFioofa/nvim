-- LSP pickers backed by snacks.picker (the same picker the dashboard uses).
-- Lives in the lspconfig module so the LSP keymaps do not depend on the
-- dashboard module.
local picker_opts = require("qfioofa.plugins.snacks.picker_opts").opts

local M = {}

local function picker(source, title, extra)
	return function()
		local opts = picker_opts({ title = title })
		for key, value in pairs(extra or {}) do
			opts[key] = value
		end
		require("snacks").picker[source](opts)
	end
end

-- Snacks applies a built-in per-filetype kind filter for lsp symbols. Override
-- every entry so classes/functions/methods from all buffers survive.
local ALL_KINDS = {
	default = true,
	lua = true,
	markdown = true,
	help = true,
}

local TYPE_KINDS = {
	"Class",
	"Enum",
	"Interface",
	"Module",
	"Namespace",
	"Object",
	"Package",
	"Struct",
	"TypeParameter",
}

local TYPE_FILTER = {
	default = TYPE_KINDS,
	lua = TYPE_KINDS,
	markdown = TYPE_KINDS,
	help = TYPE_KINDS,
}

M.lsp_definitions = picker("lsp_definitions", " Definitions ")
M.lsp_references = picker("lsp_references", " References ")
M.lsp_implementations = picker("lsp_implementations", " Implementations ")
M.lsp_symbols = picker("lsp_symbols", " Symbols ", {
	filter = ALL_KINDS,
})
M.lsp_workspace_symbols =
	picker("lsp_workspace_symbols", " Workspace Symbols ", {
		filter = ALL_KINDS,
	})
M.lsp_types = picker("lsp_workspace_symbols", " Types ", {
	filter = TYPE_FILTER,
})

return M
