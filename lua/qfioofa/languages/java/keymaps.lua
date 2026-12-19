-- Buffer-local Java keymaps. Two flavours: the full nvim-jdtls action set and
-- a code-lens fallback used when nvim-jdtls is not installed.
local M = {}

local function map(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

local function class_lnum()
	for i = 1, vim.api.nvim_buf_line_count(0) do
		local line = vim.api.nvim_buf_get_lines(0, i - 1, i, false)[1] or ""
		if line:match("^%s*[%w_%s<>?,%.]*%s+class%s+[%w_]+") then
			return i
		end
	end
end

local function run_lens_at(lnum)
	if lnum then
		vim.api.nvim_win_set_cursor(0, { lnum, 0 })
	end
	vim.lsp.codelens.run()
end

function M.jdtls(jdtls)
	map("<leader>jc", jdtls.test_class, "Java: test class")
	map("<leader>jm", jdtls.test_nearest_method, "Java: test nearest method")
	map("<leader>jt", jdtls.pick_test, "Java: pick test")
	map("<leader>jo", jdtls.organize_imports, "Java: organize imports")
	map(
		"<leader>jp",
		jdtls.update_project_config,
		"Java: reload project config"
	)
	map("<leader>jb", jdtls.compile, "Java: build workspace")
	map(
		"<leader>js",
		jdtls.extended_symbols,
		"Java: extended symbols (incl. inherited)"
	)
	map(
		"<leader>jS",
		jdtls.super_implementation,
		"Java: go to super implementation"
	)
end

function M.native()
	map("<leader>jo", function()
		vim.lsp.buf.code_action({
			context = { only = { "source.organizeImports" } },
			apply = true,
		})
	end, "Java: organize imports")
	map("<leader>jc", function()
		run_lens_at(class_lnum())
	end, "Java: test class (code lens)")
	map("<leader>jm", function()
		run_lens_at(vim.api.nvim_win_get_cursor(0)[1])
	end, "Java: test nearest method (code lens)")
end

return M
