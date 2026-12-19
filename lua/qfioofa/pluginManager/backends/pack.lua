-- vim.pack backend. It has no lazy-loading semantics: every enabled spec is
-- installed, its `init`/`config` runs at startup and its `keys` are registered
-- immediately. The spec list comes from pluginManager/specs.lua, the same one
-- the lazy backend uses.
local specs_loader = require("qfioofa.pluginManager.specs")

local function url(repo)
	-- Absolute paths, ~-relative checkouts and explicit URLs are used verbatim,
	-- so a local fork (`dir`) needs no special casing downstream.
	if
		repo:match("^%a[%w+.-]*://")
		or repo:sub(1, 1) == "/"
		or repo:sub(1, 2) == "~/"
	then
		return repo
	end
	return "https://github.com/" .. repo
end

local function pin(spec)
	local version = spec.version
	if version == "*" then
		version = nil
	end
	return version or spec.commit or spec.tag or spec.branch
end

local function collect(spec, out, builds, seen)
	if type(spec) == "string" then
		spec = { spec }
	end
	local repo = spec.dir or spec[1]
	if type(repo) ~= "string" then
		return
	end

	for _, dep in ipairs(spec.dependencies or {}) do
		collect(dep, out, builds, seen)
	end

	local name = spec.name or repo:match("[^/]+$")
	if spec.build then
		builds[name] = spec.build
	end

	local existing = seen[repo]
	if existing then
		for k, v in pairs(spec) do
			if existing.spec[k] == nil then
				existing.spec[k] = v
			end
		end
		existing.entry.name = existing.entry.name or spec.name
		existing.entry.version = existing.entry.version or pin(spec)
		return
	end

	local item = {
		spec = spec,
		entry = { src = url(repo), name = spec.name, version = pin(spec) },
	}
	seen[repo] = item
	out[#out + 1] = item
end

local function run_setup(spec)
	if type(spec.init) == "function" then
		spec.init()
	end

	if type(spec.config) == "function" then
		spec.config()
	end

	for _, key in ipairs(spec.keys or {}) do
		if type(key) == "table" and key[2] ~= nil then
			vim.keymap.set(key.mode or "n", key[1], key[2], {
				desc = key.desc,
				silent = key.silent,
				expr = key.expr,
			})
		end
	end
end

local function orphans(ordered, installed)
	local want = {}
	for _, item in ipairs(ordered) do
		want[item.entry.name or item.entry.src:match("[^/]+$")] = true
	end
	local gone = {}
	for _, name in ipairs(installed) do
		if not want[name] then
			gone[#gone + 1] = name
		end
	end
	return gone
end

-- Declarative cleanup: anything installed that no enabled spec asks for is
-- removed (a plugin disabled via `enabled = false` or moved to `_disabled/`
-- disappears on the next start).
local function cleanup(ordered)
	local installed = {}
	for _, p in ipairs(vim.pack.get()) do
		installed[#installed + 1] = p.spec.name
	end
	local gone = orphans(ordered, installed)
	if #gone > 0 then
		vim.notify(
			"[pack] removing plugins not in specs: " .. table.concat(gone, ", "),
			vim.log.levels.INFO
		)
		pcall(vim.pack.del, gone)
	end
end

local function register_builds(builds)
	local group = vim.api.nvim_create_augroup("qfioofa_pack_builds", {
		clear = true,
	})
	vim.api.nvim_create_autocmd("PackChanged", {
		group = group,
		callback = function(ev)
			local build = builds[ev.data.spec.name]
			if
				not build
				or (ev.data.kind ~= "install" and ev.data.kind ~= "update")
			then
				return
			end
			if not ev.data.active then
				pcall(vim.cmd.packadd, ev.data.spec.name)
			end
			if build:sub(1, 1) == ":" then
				vim.cmd(build:sub(2))
			else
				local result = vim.system(
					vim.split(build, "%s+", { trimempty = true }),
					{ cwd = ev.data.path }
				):wait()
				if result.code ~= 0 then
					vim.notify(
						"[pack] build failed: "
							.. ev.data.spec.name
							.. "\n"
							.. (result.stderr or ""),
						vim.log.levels.ERROR
					)
				end
			end
		end,
	})
end

local function register_commands()
	local function names()
		local out = {}
		for _, p in ipairs(vim.pack.get()) do
			out[#out + 1] = p.spec.name
		end
		return out
	end
	local function complete(arglead)
		return vim.tbl_filter(function(n)
			return n:find(arglead, 1, true) == 1
		end, names())
	end

	-- :PackUpdate [names...]  (! = apply without the confirm buffer)
	vim.api.nvim_create_user_command("PackUpdate", function(o)
		vim.pack.update(#o.fargs > 0 and o.fargs or nil, { force = o.bang })
	end, {
		nargs = "*",
		bang = true,
		complete = complete,
		desc = "Update plugins (! skips confirm buffer)",
	})

	-- :PackList  — show installed plugins + pinned version
	vim.api.nvim_create_user_command("PackList", function()
		local lines = {}
		for _, p in ipairs(vim.pack.get()) do
			lines[#lines + 1] = ("%-32s %s"):format(
				p.spec.name,
				p.spec.version or ""
			)
		end
		table.sort(lines)
		vim.notify(
			table.concat(lines, "\n"),
			vim.log.levels.INFO,
			{ title = "Installed plugins (" .. #lines .. ")" }
		)
	end, { desc = "List installed plugins" })

	-- :PackDel <names...>  — remove plugin(s)
	vim.api.nvim_create_user_command("PackDel", function(o)
		vim.pack.del(o.fargs)
	end, {
		nargs = "+",
		complete = complete,
		desc = "Remove plugin(s)",
	})
end

local function main()
	local ordered, builds, seen = {}, {}, {}
	for _, spec in ipairs(specs_loader.load()) do
		collect(spec, ordered, builds, seen)
	end

	register_builds(builds)

	local add = {}
	for _, item in ipairs(ordered) do
		add[#add + 1] = item.entry
	end
	vim.pack.add(add)
	cleanup(ordered)
	register_commands()

	for _, item in ipairs(ordered) do
		local ok, err = pcall(run_setup, item.spec)
		if not ok then
			vim.notify(
				"[pack] setup failed: "
					.. (item.spec.dir or item.spec[1])
					.. "\n"
					.. tostring(err),
				vim.log.levels.ERROR
			)
		end
	end
end

local function demo()
	assert(url("folke/flash.nvim") == "https://github.com/folke/flash.nvim")
	assert(url("/home/me/fork.nvim") == "/home/me/fork.nvim")
	assert(url("~/fork.nvim") == "~/fork.nvim")
	assert(url("https://gitlab.com/a/b") == "https://gitlab.com/a/b")

	local fork = {}
	collect(
		{ "owner/fork.nvim", dir = "/home/me/fork.nvim", name = "fork.nvim" },
		fork,
		{},
		{}
	)
	assert(
		fork[1].entry.src == "/home/me/fork.nvim",
		"dir wins over the upstream slug"
	)

	local out, builds, seen = {}, {}, {}
	collect({
		"a/main",
		commit = "deadbee",
		build = ":TSUpdate",
		dependencies = { "a/dep", { "a/dep2", build = "make" } },
	}, out, builds, seen)
	assert(out[1].spec[1] == "a/dep")
	assert(out[3].spec[1] == "a/main")
	assert(out[3].entry.version == "deadbee")
	assert(builds["main"] == ":TSUpdate" and builds["dep2"] == "make")

	local star = {}
	collect({ "a/wild", version = "*" }, star, {}, {})
	assert(star[1].entry.version == nil)

	local m, _, ms = {}, {}, {}
	collect("a/ts", m, {}, ms)
	collect({ "a/ts", branch = "master", opts = { x = 1 } }, m, {}, ms)
	assert(#m == 1, "merged, not duplicated")
	assert(m[1].entry.version == "master")

	local gone = orphans({
		{ entry = { name = "keep", src = "https://github.com/a/keep" } },
		{ entry = { src = "https://github.com/a/derived.nvim" } },
	}, { "keep", "derived.nvim", "stale" })
	assert(#gone == 1 and gone[1] == "stale")

	print("pack.demo: ok")
end

return setmetatable({ demo = demo }, { __call = main })
