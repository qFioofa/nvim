-- Java language module: jdtls attach (nvim-jdtls when installed, native
-- vim.lsp.start otherwise), DAP wiring and buffer-local keymaps.
local keymaps = require("qfioofa.languages.java.keymaps")
local options = require("qfioofa.languages.java.options")

local M = {}

M.ft = { "java" }

local function java_major(bin)
	local out = vim.fn.system({ bin, "-version" })
	local v = out:match('version%s+"([^"]+)"')
	if not v then
		return 0
	end
	return tonumber(v:match("^1%.(%d+)") or v:match("^(%d+)")) or 0
end

local function jdk_candidates()
	local list, seen = {}, {}
	local function add(path)
		if path and path ~= "" and not seen[path] then
			seen[path] = true
			list[#list + 1] = path
		end
	end
	for _, candidate in ipairs(options.jdk_candidates) do
		if candidate.env then
			local home = vim.env[candidate.env]
			add(home and (home .. "/bin/java"))
		elseif candidate.path then
			add(candidate.path)
		elseif candidate.exe then
			add(vim.fn.exepath(candidate.exe))
		elseif candidate.glob then
			for _, match in ipairs(vim.fn.glob(candidate.glob, false, true)) do
				add(match)
			end
		end
	end
	return list
end

local function find_java(min)
	for _, bin in ipairs(jdk_candidates()) do
		if vim.fn.executable(bin) == 1 and java_major(bin) >= min then
			return bin
		end
	end
end

function M.bundles(mason)
	local bundles = {}
	for _, pattern in ipairs(options.bundle_globs) do
		vim.list_extend(
			bundles,
			vim.split(
				vim.fn.glob(mason .. pattern, true),
				"\n",
				{ trimempty = true }
			)
		)
	end
	return bundles
end

function M.build()
	local java_bin = vim.g.jdtls_java or find_java(options.min_java)
	if not java_bin then
		vim.notify(
			"jdtls: no JDK 21+ found. Set $JAVA_HOME (or $JDTLS_JAVA_HOME) to a JDK 21+.",
			vim.log.levels.ERROR
		)
		return nil
	end
	vim.g.jdtls_java = java_bin
	local java_home = vim.fn.fnamemodify(java_bin, ":h:h")

	local mason = vim.fn.stdpath("data") .. "/" .. options.mason_dir
	local jdtls_pkg = mason .. options.jdtls_package
	if vim.fn.isdirectory(jdtls_pkg) == 0 then
		vim.notify(
			"jdtls not installed yet — run :MasonToolsInstall, then reopen.",
			vim.log.levels.WARN
		)
		return nil
	end

	local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
	local workspace_dir = vim.fn.stdpath("cache")
		.. "/"
		.. options.workspace_dir
		.. "/"
		.. project_name

	local system_os = "linux"
	if vim.fn.has("mac") == 1 then
		system_os = "mac"
	elseif vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
		system_os = "win"
	end

	local launcher = vim.fn.glob(jdtls_pkg .. options.launcher_glob)
	local lombok = jdtls_pkg .. options.lombok

	local cmd = { java_bin }
	vim.list_extend(cmd, options.cmd_args)
	vim.list_extend(cmd, {
		"-jar",
		launcher,
		"-configuration",
		jdtls_pkg .. "/config_" .. system_os,
		"-data",
		workspace_dir,
	})
	if vim.fn.filereadable(lombok) == 1 then
		table.insert(cmd, 8, "-javaagent:" .. lombok)
	end

	local settings = vim.deepcopy(options.settings)
	settings.java.home = java_home

	return {
		java_bin = java_bin,
		mason = mason,
		cmd = cmd,
		root_dir = vim.fs.root(0, options.root_markers),
		settings = settings,
	}
end

-- Fallback-only helper (used when nvim-jdtls isn't installed).
local function setup_native_dap()
	local ok, dap = pcall(require, "dap")
	if not ok or dap.adapters.java then
		return
	end
	dap.adapters.java = function(callback)
		vim.lsp.buf_request(0, "workspace/executeCommand", {
			command = "vscode.java.startDebugSession",
		}, function(err, port)
			if err then
				vim.notify("jdtls: " .. err.message, vim.log.levels.ERROR)
				return
			end
			callback({ type = "server", host = "127.0.0.1", port = port })
		end)
	end
	if not dap.configurations.java then
		dap.configurations.java = {
			{
				type = "java",
				request = "attach",
				name = "Debug (Attach) - Current",
				hostName = "localhost",
				port = 5005,
			},
			{
				type = "java",
				request = "launch",
				name = "Debug (Launch) - Current File",
				mainClass = "${file}",
			},
		}
	end
end

function M.start()
	local cfg = M.build()
	if not cfg then
		return
	end

	local has_jdtls, jdtls = pcall(require, "jdtls")
	if has_jdtls then
		-- Full nvim-jdtls path: test class/method, DAP, extended symbols and
		-- jdtls:// sources.
		jdtls.start_or_attach(vim.tbl_extend("force", {
			cmd = cfg.cmd,
			root_dir = cfg.root_dir,
			settings = cfg.settings,
			capabilities = (function()
				local has_cmp, cmp = pcall(require, "cmp_nvim_lsp")
				return has_cmp and cmp.default_capabilities()
					or vim.lsp.protocol.make_client_capabilities()
			end)(),
			init_options = {
				bundles = M.bundles(cfg.mason),
				extendedClientCapabilities = jdtls.extendedClientCapabilities,
			},
		}, {
			on_attach = function()
				pcall(jdtls.setup_dap, { hotcodereplace = "auto" })
				pcall(require("jdtls.dap").setup_dap_main_class_configs)
			end,
			-- jdtls echoes its "0% Starting Java Language Server" / "Ready" /
			-- "ServiceReady" status lines via `:echo`, which noice then renders
			-- as notification popups. The status is redundant (lualine/navic
			-- show the important state), so swallow it. The ServiceReady
			-- source-path wiring still runs inside nvim-jdtls itself.
			handlers = {
				["language/status"] = function() end,
			},
		}))

		keymaps.jdtls(jdtls)
		return
	end

	-- Fallback: nvim-jdtls not installed. Bundle the debug/test extensions so
	-- the java-test code lens ("run tests | debug tests") and DAP still work.
	vim.lsp.start({
		name = "jdtls",
		cmd = cfg.cmd,
		root_dir = cfg.root_dir,
		settings = cfg.settings,
		capabilities = vim.lsp.protocol.make_client_capabilities(),
		init_options = { bundles = M.bundles(cfg.mason) },
	})
	setup_native_dap()
	keymaps.native()
end

return M
