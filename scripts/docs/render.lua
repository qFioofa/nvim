local M = {}

local function escape_md(value)
	value = tostring(value or "")
	value = value:gsub("|", "\\|")
	value = value:gsub("\n", " ")
	return value
end

local function code(value)
	return "`" .. tostring(value) .. "`"
end

local function mode_text(modes)
	return table.concat(modes or {}, ", ")
end

local function source_link(entry)
	local text = entry.source
	if entry.line then
		text = text .. ":" .. entry.line
	end
	return "["
		.. text
		.. "]("
		.. entry.source
		.. (entry.line and ("#L" .. entry.line) or "")
		.. ")"
end

local function scope_text(scope)
	local labels = {
		global = "глобально",
		lsp = "buffer: LSP",
		java = "buffer: Java",
		ruby = "buffer: Ruby",
		tree = "nvim-tree",
		buffers = "neo-tree",
		dashboard = "dashboard",
		cmp = "cmp",
		tabout = "tabout",
		telescope = "Telescope prompt",
		dapui = "dapui",
	}
	return labels[scope] or scope
end

local function list_dir(path)
	local out = {}
	local ok, iter, state = pcall(vim.fs.dir, path)
	if not ok then
		return out
	end
	for name, typ in iter, state do
		if name:sub(1, 1) ~= "." then
			out[#out + 1] = { name = name, type = typ }
		end
	end
	table.sort(out, function(a, b)
		return a.name < b.name
	end)
	return out
end

local function file_exists(path)
	local f = io.open(path, "r")
	if f then
		f:close()
		return true
	end
	return false
end

local function count_files(path)
	local count = 0
	for _, item in ipairs(list_dir(path)) do
		if item.type == "file" then
			count = count + 1
		elseif item.type == "directory" then
			count = count + count_files(path .. "/" .. item.name)
		end
	end
	return count
end

local function count_dirs(path)
	local count = 0
	for _, item in ipairs(list_dir(path)) do
		if item.type == "directory" then
			count = count + 1
		end
	end
	return count
end

local function plugin_inventory(data)
	local names = vim.tbl_keys(data.inventory)
	table.sort(names)
	local lines = {
		"| Module | Repository | Custom keys |",
		"| --- | --- | ---: |",
	}
	for _, name in ipairs(names) do
		local item = data.inventory[name]
		local repos = {}
		for _, repo in ipairs(item.repos) do
			repos[#repos + 1] = code(repo)
		end
		local repo_text = #repos > 0 and table.concat(repos, "<br>") or "—"
		lines[#lines + 1] = ("| %s | %s | %d |"):format(
			code(name),
			repo_text,
			item.keys
		)
	end
	return table.concat(lines, "\n")
end

local function project_table(root)
	local rows = {
		{ "lua/qfioofa/core", "shared helpers (utils, buffer order)" },
		{
			"lua/qfioofa/options",
			"global options, keymaps, commands, autocmds",
		},
		{
			"lua/qfioofa/pluginManager",
			"profile selection, spec loader, backends",
		},
		{ "lua/qfioofa/plugins", "one directory per plugin module" },
		{
			"lua/qfioofa/plugins/_disabled",
			"modules kept out of the load path",
		},
		{ "lua/qfioofa/languages", "one directory per language module" },
		{ "scripts", "deploy/cleanup and docs generator" },
		{ "scripts/docs", "collect/render AGENTS and BINDS" },
		{ "snippets", "LuaSnip snippets" },
		{ ".github/workflows", "CI checks" },
	}
	local lines = { "| Path | Files | Purpose |", "| --- | ---: | --- |" }
	for _, row in ipairs(rows) do
		local path = root .. "/" .. row[1]
		local count = count_files(path)
		if row[1] == "lua/qfioofa/plugins" then
			count = count
				.. " / "
				.. (count_dirs(path) - 1)
				.. " active plugin dirs"
		elseif row[1] == "lua/qfioofa/languages" then
			count = count .. " / " .. count_dirs(path) .. " language dirs"
		end
		lines[#lines + 1] = ("| %s | %s | %s |"):format(
			code(row[1]),
			count,
			row[2]
		)
	end
	return table.concat(lines, "\n")
end

local function render_binds(data, meta)
	local lines = {}
	local function add(line)
		lines[#lines + 1] = line or ""
	end

	add("# BINDS.md")
	add("")
	add(
		"> Карта кастомных клавиатурных сокращений этого Neovim-конфига."
	)
	add(">")
	add(
		"> Файл генерируется командой `make docs`; не редактируйте его вручную."
	)
	add(
		"> Источник данных — Lua-файлы конфига. Проверка синхронизации: `make check-docs`."
	)
	add("")
	add("## Легенда")
	add("")
	add('- `<leader>` — пробел (`vim.g.mapleader = " "`).')
	add(
		"- Режимы: `n` normal, `i` insert, `v` visual/select, `x` visual block, `o` operator-pending, `t` terminal, `c` command-line, `s` select."
	)
	add(
		"- Область: `глобально`, `buffer: LSP`, `buffer: Java`, `buffer: Ruby`, `nvim-tree`, `neo-tree`, `dashboard`, `cmp`, `tabout`, `Telescope prompt`, `dapui`."
	)
	add(
		"- В таблицах указаны только маппинги, которые заданы или переопределены этим конфигом; встроенные default-маппинги плагинов не перечислены."
	)
	add("")
	add("## Сводка")
	add("")
	add(
		"- Кастомных активных маппингов: **"
			.. data.stats.bindings
			.. "**"
	)
	add(
		"- Всего записей, включая неактивные и нейтрализованные: **"
			.. data.stats.all_entries
			.. "**"
	)
	add("- Секций: **" .. data.stats.sections .. "**")
	add("")

	for _, section in ipairs(meta.sections) do
		local entries = {}
		for _, entry in ipairs(data.entries) do
			if entry.section == section.id then
				entries[#entries + 1] = entry
			end
		end
		if #entries > 0 then
			add("## " .. section.title)
			add("")
			if section.id == "neutral" then
				add(
					"Эти клавиши намеренно отключены, чтобы не ждать `timeoutlen` или не конфликтовать с другим префиксом."
				)
				add("")
			elseif section.id == "inactive" then
				add(
					"Файлы/опции существуют в репозитории, но не подключены к активному конфигу. Раздел нужен, чтобы мёртвый код не терялся из виду."
				)
				add("")
			end
			add(
				"| Клавиши | Режим | Описание | Область | Источник |"
			)
			add("| --- | --- | --- | --- | --- |")
			for _, entry in ipairs(entries) do
				local desc = escape_md(entry.desc or "—")
				if entry.inactive then
					desc = desc .. " *(неактивно)*"
				end
				add(
					("| %s | %s | %s | %s | %s |"):format(
						code(entry.lhs),
						mode_text(entry.modes),
						desc,
						scope_text(entry.scope),
						source_link(entry)
					)
				)
			end
			add("")
		end
	end

	add("## which-key: группы префиксов")
	add("")
	add("| Префикс | Группа | Источник |")
	add("| --- | --- | --- |")
	for _, group in ipairs(data.groups) do
		add(
			("| %s | %s | %s |"):format(
				code(group.prefix),
				escape_md(group.label),
				source_link(group)
			)
		)
	end
	add("")

	add("## Пересечения клавиш")
	add("")
	if #data.overlaps == 0 then
		add("Не обнаружено.")
	else
		add(
			"| Клавиши | Режим | Контексты | Что перекрывается | Статус |"
		)
		add("| --- | --- | --- | --- | --- |")
		for _, overlap in ipairs(data.overlaps) do
			local items = {}
			for _, entry in ipairs(overlap.entries) do
				items[#items + 1] = ("%s — %s"):format(
					escape_md(entry.desc or "—"),
					source_link(entry)
				)
			end
			local status = overlap.reason
					and ("известно: " .. escape_md(overlap.reason))
				or "**ТРЕБУЕТ РЕШЕНИЯ**"
			add(
				("| %s | %s | %s | %s | %s |"):format(
					code(overlap.lhs),
					overlap.mode,
					table.concat(overlap.contexts, ", "),
					table.concat(items, "<br>"),
					status
				)
			)
		end
	end
	add("")

	if #data.unknown_groups > 0 then
		add("## Нет группы в which-key")
		add("")
		add(
			"Для этих `<leader>`-префиксов есть маппинги, но нет записи `group` в `which-key/options.lua`:"
		)
		add("")
		for _, prefix in ipairs(data.unknown_groups) do
			add("- `<leader>" .. prefix .. "`")
		end
		add("")
	end

	add("## Как обновлять")
	add("")
	add("1. Измените Lua-конфиг.")
	add("2. Запустите `make docs`.")
	add("3. Проверьте diff в `BINDS.md` и `AGENTS.md`.")
	add(
		"4. Запустите `make check-docs` (в CI это делается автоматически)."
	)
	add("")
	add(
		"Если маппинг задан через option-таблицу плагина (cmp, tabout, Telescope prompt, dapui), обновите `scripts/docs/meta.lua`: генератор специально падает, если описание или набор клавиш там устарели."
	)
	add("")

	return table.concat(lines, "\n")
end

local function list_dirs_with_init(path)
	local out = {}
	for _, item in ipairs(list_dir(path)) do
		if
			item.type == "directory"
			and item.name:sub(1, 1) ~= "_"
			and file_exists(path .. "/" .. item.name .. "/init.lua")
		then
			out[#out + 1] = item.name
		end
	end
	table.sort(out)
	return out
end

local function render_agents(data, root)
	local known_issues = {
		"- `<leader>rn` is buffer-local LSP rename in any LSP buffer, but Ruby also maps it to `rails test <file>:<line>`. Whichever attaches last wins; resolve the binding before relying on it.",
		"- `<leader>th` is the global toggleterm horizontal split, but LSP buffers shadow it with the inlay-hints toggle. The BINDS overlap table records both.",
		"- `<Tab>` and `<S-Tab>` are mapped by both cmp and tabout in insert mode; the last-loaded mapping wins. Resolve or document the intended precedence.",
		"- The pack backend is eager by design: it installs every enabled spec, runs `init`/`config` at startup and never lazy-loads. `keys` is the only lazy-loading mechanism that works on both profiles; `eager` only maps to `lazy = false` on the lazy profile.",
		"- The pack backend removes installed plugins that no enabled spec declares (`pluginManager/backends/pack.lua` `cleanup()`); a plugin disabled with `enabled = false` or moved to `plugins/_disabled/` disappears on the next start.",
		"- Modules under `plugins/_disabled/` are never scanned (`_disabled/README.md` explains how to bring one back: move the directory under `plugins/<name>/` and run `make docs`). `mcphub` stores its `servers.json` next to `options.lua`, so its `config` path needs updating after a move.",
		"- Disabled modules keep their upstream lists in `AGENTS.md` history only: `conflira` needs `$CONFLIRA_DIR` pointing at the Data Center fork (upstream is Cloud-only) and credentials via `JIRA_*`/`CONFLUENCE_*`/`ATLASSIAN_ENV_FILE`; `avante` v0.5.0 requires Neovim 0.12+ and builds from source; `mcphub` permissions match shell commands by pattern, so complex wrappers can bypass them.",
		"- `lspconfig/pickers.lua` and `telescope/keymaps.lua` both use `snacks` as the picker backend: the LSP/dashboard pickers are snacks, the remaining telescope bindings (`<leader>fF`, `<leader>fG`, git pickers) are telescope. This cross-plugin dependency is intentional and declared in the plugin inventory.",
		"- README mentions Neovim 0.11.5; the flake pins 0.11.7 for the lazy profile and 0.12.x for the pack profile. Treat the flake as the source of truth.",
		"- `nvim-pack-lock.json` and `lazy-lock.json` are gitignored because they are written at runtime; never hand-edit or commit them.",
		"- On NixOS, Mason servers need the FHS wrapper in `flake.nix`; Java needs JDK 21+ (`JAVA_HOME` or `JDTLS_JAVA_HOME`). The JDK search order lives in `languages/java/options.lua`.",
		"- Ruby LSP falls back to `BUNDLE_GEMFILE=/dev/null` when the project Ruby version does not match the running interpreter or the locked gems are not installed; core indexing/navigation keeps working, project-gem features do not.",
		"- `vim.tbl_flatten` is shimmed in `options/options.lua` for plugins that still call the removed API.",
		"- `languages/java` attach runs `M.build()` on every Java `FileType`, including the JDK search (`find_java`); `vim.g.jdtls_java` caches only the binary.",
	}
	if #data.unknown_groups > 0 then
		known_issues[#known_issues + 1] = "- Missing which-key group definitions for: "
			.. table.concat(data.unknown_groups, ", ")
			.. "."
	end

	local template = [==[
# AGENTS.md

This file is for coding agents working on this repository. Global agent rules live
in `~/.config/opencode/AGENTS.md`; this file adds project-specific facts and
constraints. `README.md` is for end users and installation; do not duplicate it.

> The "Repository map", "Plugin inventory", and "Current stats" blocks are
> generated by `make docs`. Hand-written rules live in `scripts/docs/render.lua`.
> Run `make docs` after any config change; `make check-docs` must pass before a PR.

## 1. Purpose

This is a personal Neovim configuration that supports two plugin backends over
one shared spec list (`pluginManager/specs.lua`):

- **lazy profile** (`<0.12`): `lazy.nvim` loads the spec list with its own
  lazy-loading (only `keys` lazy-loads; `eager = true` maps to `lazy = false`).
- **pack profile** (`>=0.12`): native `vim.pack` installs and configures every
  enabled spec at startup (no lazy-loading).

Select a backend with `NVIM_PROFILE=lazy|pack` or `vim.g.qfioofa_profile`.
The default is `pack` on Neovim 0.12+ and `lazy` otherwise. Unknown values fall
back to the default with a warning.

## 2. Repository map

<!-- BEGIN GENERATED: PROJECT MAP -->
__PROJECT_TABLE__
<!-- END GENERATED: PROJECT MAP -->

Fixed top-level layout:

```text
.
├── init.lua                 -- vim.loader.enable(); require("qfioofa.init")()
├── flake.nix / flake.lock   -- Nix packages and Home Manager module
├── lua/qfioofa/             -- all config modules (nothing lives outside it)
├── snippets/                -- LuaSnip snippets
├── scripts/                 -- deploy/cleanup + docs generator
├── Makefile                 -- fmt, lint, docs, check targets
├── AGENTS.md                -- this file
├── BINDS.md                 -- generated keymap reference
└── README.md                -- user-facing install/usage docs
```

### Plugin inventory

<!-- BEGIN GENERATED: PLUGIN INVENTORY -->
__PLUGIN_INVENTORY__
<!-- END GENERATED: PLUGIN INVENTORY -->

### Current stats

<!-- BEGIN GENERATED: STATS -->
__STATS__
<!-- END GENERATED: STATS -->

## 3. Boot flow

1. `init.lua` enables the Lua loader and calls `require("qfioofa.init")()`.
2. `lua/qfioofa/init.lua` loads, in order: `options`, `pluginManager`, `languages`.
3. `options/init.lua` loads `options`, `keymaps`, `commands`, `autocommand`.
4. `pluginManager/init.lua` reads the profile and calls the matching backend,
   which consumes `pluginManager/specs.lua` (scan `plugins/*/init.lua`, drop
   `enabled = false`, sort by `priority`).
5. `languages/init.lua` calls each language module's `setup()` once and registers
   a `FileType` autocmd that calls its `start()`.

`core.utils.save_init(module)` is the loader helper (takes a full module name;
a module that raises an error is re-raised). `core.utils.roots` owns module
prefixes (`options`, `plugins`, `pluginManager`, `languages`, `core`, `config`);
use it instead of hard-coded `"qfioofa."` strings in new code.

## 4. Module standard

Everything the editor runs lives under `lua/qfioofa/`:

```text
lua/qfioofa/
├── init.lua                  -- boot only
├── core/                     -- utils.lua, buffers.lua (no plugin knowledge!)
├── options/                  -- options, keymaps, commands, autocommand
├── pluginManager/            -- profile.lua, specs.lua, backends/{lazy,pack}.lua
├── languages/<ft>/           -- init.lua, options.lua, keymaps.lua (+ own submodules)
└── plugins/<name>/           -- init.lua, options.lua, keymaps.lua (+ allowed extras)
    └── _disabled/<name>/     -- never scanned or loaded
```

**Layer rules (enforced by `make check-docs`):**

- `core/`, `options/`, `languages/` must not `require("qfioofa.plugins....")` —
  the core never knows about plugins. Plugin-specific behaviour lives in the
  plugin module (e.g. `plugins/neo-tree` registers its buffer-order provider via
  `core.buffers.register`, `plugins/lspconfig/pickers.lua` owns the LSP pickers).
- A plugin directory contains only `init.lua`, `options.lua`, `keymaps.lua` plus
  files listed in `scripts/docs/meta.lua` → `M.plugin_files[name]`. Any other
  `.lua` file is a hard error.
- If a directory has `keymaps.lua` or `options.lua`, some file in that directory
  must require it (no orphans, nothing unused).

**Plugin module contract (`plugins/<name>/`):**

- `init.lua` — the only place with a spec; returns a spec table or an array of
  spec tables. It must not contain `vim.keymap.set`, inline options or setup
  logic (`config` may only delegate to a module).
- `options.lua` — plain data (or a table with small helper closures) passed to
  `setup()`. Never registers mappings.
- `keymaps.lua` — a `keys` spec table (`{ lhs, rhs, desc = ... }`, passed as
  `keys = require(...)`) or, for plugin-driven registration (LspAttach /
  `on_attach`), a module whose `setup()`/function the plugin's `config` calls.
  Its global keys are passed to the spec via `keys` (see
  `plugins/nvim-tree`: `keymaps.keys` + `keymaps.on_attach`).
- Extra submodules (`pickers.lua`, `render.lua`, `winbar.lua`, …) only when the
  plugin really needs them, declared in `meta.plugin_files`.

**Language module contract (`languages/<ft>/`):**

- `init.lua` returns `{ ft = { ... }, setup = optional, start = function() }`.
  `setup()` runs once at startup (filetype detection and the like), `start()`
  runs on every matching `FileType` and only touches the current buffer:
  buffer-local options (`vim.bo`) and `keymaps.lua` (`buffer = true`).
- `options.lua` — data: filetypes, indent, root markers, jdtls settings.
- `keymaps.lua` — buffer-local mappings via `setup()`.
- Registration is centralised in `languages/init.lua` (`LANGUAGES` list); there
  is no other list of languages.

**Naming and hygiene:**

- snake_case for locals, modules and public functions (`save_init`, `is_editable`,
  `find_source_file`); no camelCase helpers, no `javaDoc.lua`-style file names.
- Module tables are `M`; private helpers are `local function`.
- Errors: `pcall(require, "<pkg>")` for optional plugins, and report problems
  with `vim.notify(..., vim.log.levels.WARN|ERROR)` — never `print()`.
- Tabs, 80 columns, `stylua` with sorted requires; `luacheck std = "max"`.

## 5. Plugin spec contract

Allowed spec fields:

```lua
return {
	"owner/repo",            -- or { {repo, ...}, ... } for several plugins
	name = "...",            -- only when the plugin name differs from the repo
	dir = "...",             -- local checkout (used instead of the repo URL)
	version = "...",         -- pin (commit/tag/branch also accepted)
	eager = true,            -- load at startup instead of on keys (lazy only)
	enabled = false,         -- standard way to disable a plugin (see §6)
	priority = 50,           -- order (higher first), default 50
	dependencies = { "owner/dep", { "owner/dep2", build = "make" } },
	build = ":TSUpdate",     -- or a shell command
	keys = require("qfioofa.plugins.<name>.keymaps"),
	config = function()
		require("<pkg>").setup(require("qfioofa.plugins.<name>.options"))
	end,
	init = function() ... end, -- only for early side effects (undotree, notify)
}
```

Forbidden on purpose (hard error in `make check-docs`):

- `event`, `cmd`, `ft`, `lazy` — the pack backend ignores them, so they would
  silently do nothing on the default profile;
- `opts` and inline option/key tables — always use `options.lua` + an explicit
  `config` that calls `setup(require(...options))`; the pack backend then no
  longer has to guess the module name from the repo.

The pack backend supports `dir`, `name`, `version/commit/tag/branch`,
`dependencies`, `build`, `enabled`, `keys`, `config`, `init`. Optional plugin
dependencies must tolerate `pcall(require, ...)` failure.

## 6. Disabling a plugin

Two mechanisms, both code-only:

1. **`enabled = false` in the spec** (preferred): `specs.load()` drops the spec
   before either backend sees it — it is not installed, not configured and its
   `keys` are not registered. `make docs` still lists the module and marks its
   mappings inactive. Remove the line to enable it again.
2. **`lua/qfioofa/plugins/_disabled/<name>/`**: the whole module is moved out
   of the scanned tree (for code that is kept for reference). Move it back under
   `plugins/<name>/` to restore.

Never comment out a spec body or leave `return {}` behind: both hide the module
from the docs and make `make check-docs` drift.

## 7. Keymap contract

- Every custom mapping needs a `desc`. which-key and `:map` use it.
- Global editor mappings belong in `options/keymaps.lua`.
- Language and LSP mappings are **buffer-local** (`buffer = bufnr` or
  `buffer = true`); never register them from `LspAttach` without a buffer.
- Add a new `<leader>` prefix both to the mapping and to
  `plugins/which-key/options.lua` as a `group`.
- Do not introduce two mappings with the same `(mode, lhs)` in the same scope.
  Global vs buffer-local shadowing must be recorded in `BINDS.md` (the generator
  fails on undocumented overlaps).
- Mappings for plugin option tables (cmp, tabout, Telescope prompt) need an
  entry in `scripts/docs/meta.lua`; the generator validates both directions.
- After any keymap change: `make docs && make check-docs`.

## 8. Recipes

### Add a plugin

1. Create `lua/qfioofa/plugins/<name>/init.lua` (spec only).
2. Put options in `options.lua`, mappings in `keymaps.lua`, and pass them via
   `config` + `keys`.
3. If the plugin needs extra files, add them to `meta.plugin_files[name]`.
4. Verify both profiles: `NVIM_PROFILE=lazy nvim` and `NVIM_PROFILE=pack nvim`.
5. Add the plugin to a BINDS section in `scripts/docs/meta.lua` if it has custom
   mappings; otherwise it falls into "other". Run `make docs`.

### Add a keymap

1. Put it in the right scope (global editor vs language/LSP buffer).
2. Add `desc`.
3. Add the which-key group if you introduced a new prefix.
4. Run `make docs`; fix anything `make check-docs` reports.

### Add a language

1. Create `lua/qfioofa/languages/<ft>/{init,options,keymaps}.lua`; `init.lua`
   returns `{ ft = {...}, setup = optional, start = ... }`.
2. Append the module name to `LANGUAGES` in `languages/init.lua`.
3. Keep keymaps buffer-local; `make docs` collects them into the language
   section automatically.

### Add an option, autocmd, or command

- Global options: `options/options.lua`.
- Autocmds: `options/autocommand.lua` (global only — language settings belong to
  the language module).
- User commands: `options/commands.lua` or the owning module's `setup()`.

## 9. Commands

```bash
make docs          # regenerate AGENTS.md and BINDS.md
make check-docs    # fail if docs are stale, overlaps/metadata are wrong, or the module standard is violated
make self-test     # generator assertions + pack backend unit tests
make fmt           # stylua lua scripts
make fmt-check     # stylua --check lua scripts
make lint          # luacheck lua scripts
make check         # lint + check-docs

NVIM_PROFILE=lazy nvim
NVIM_PROFILE=pack nvim
nix run .#nvim-0_11
nix run .#nvim-0_12

bash scripts/deploy.sh -b
bash scripts/cleanup.sh
```

`stylua` and `luacheck` are not guaranteed to be on `PATH`. With Nix:

```bash
nix shell nixpkgs#stylua 'nixpkgs#luaPackages.luacheck' -c make check
```

On Windows, run the generator directly:

```powershell
nvim --clean -l scripts/gen_docs.lua --write
```

User commands owned by this config:

- `:JNew` — create a Java file with package, imports and a starter type
  (`languages/java/newfile.lua`).
- `:PackUpdate`, `:PackList`, `:PackDel` — native `vim.pack` management (pack profile).
- `:MasonToolsInstall` — install/update Mason tools when the LSP bootstrap asks for it.

## 10. Style and safety

- Lua with tabs, `stylua` config in `stylua.toml` (80 columns, sorted requires).
- `luacheck` uses `std = "max"` and global `vim`.
- Prefer `pcall(require, ...)` for optional plugins; never let a missing optional
  plugin abort startup.
- Do not edit `lazy-lock.json`, `nvim-pack-lock.json`, runtime data, or `result/`.
- Do not add secrets, tokens, or machine-specific absolute paths to the config;
  environment-specific paths come from `vim.env` (see `CONFLIRA_DIR`,
  `JAVA_HOME`/`JDTLS_JAVA_HOME`) or from an `options.lua`.
- Keep Windows compatibility: use `vim.fn.stdpath`, `vim.fs`, and the existing
  PowerShell branch in `options/options.lua`.
- Do not commit or push unless the user explicitly asks.

## 11. Known issues and caveats

__KNOWN_ISSUES__

## 12. Documentation sync contract

- The Lua config is the source of truth; `AGENTS.md` and `BINDS.md` are generated
  artifacts (except the hand-written prose templates in `scripts/docs/render.lua`).
- Never hand-edit generated blocks. Change the config or `scripts/docs/meta.lua`,
  then run `make docs`.
- `make check-docs` regenerates into a temporary file and diffs it against the
  repository. CI runs the same command and fails on drift.
- Hard failures: unknown overlaps, missing `desc`, stale internal metadata,
  missing which-key groups, forbidden spec fields, non-standard plugin files,
  `vim.keymap.set` in a plugin `init.lua`, core→plugin requires, orphaned
  `keymaps.lua`/`options.lua`, plugin or language modules without `init.lua`.
- If a new plugin/keymap does not fit an existing section, add the mapping to
  `scripts/docs/meta.lua` instead of accepting a misleading BINDS entry.

## 13. References

- `README.md` — installation, wipe, Nix, useful commands.
- `BINDS.md` — complete generated keymap reference.
- `flake.nix` — pinned Neovim builds, FHS wrapper, Home Manager module.
- `scripts/docs/meta.lua` — section order, plugin files, curated descriptions.
- `lua/qfioofa/plugins/_disabled/README.md` — how to re-enable disabled modules.
]==]

	local language_names = list_dirs_with_init(root .. "/lua/qfioofa/languages")
	for i, value in ipairs(language_names) do
		language_names[i] = code(value)
	end

	local disabled = {}
	for _, layer in ipairs({ "common", "v012", "legacy" }) do
		for _, item in
			ipairs(list_dir(root .. "/lua/qfioofa/plugins/_disabled/" .. layer))
		do
			if
				item.type == "directory"
				and file_exists(
					root
						.. "/lua/qfioofa/plugins/_disabled/"
						.. layer
						.. "/"
						.. item.name
						.. "/init.lua"
				)
			then
				disabled[#disabled + 1] = item.name
			end
		end
	end
	table.sort(disabled)

	local stats = {
		"- Active custom mappings: **" .. data.stats.bindings .. "**",
		"- All captured entries (including inactive/neutral): **"
			.. data.stats.all_entries
			.. "**",
		"- Plugin modules: **"
			.. #vim.tbl_keys(data.inventory)
			.. "** (disabled: "
			.. (#disabled > 0 and table.concat(disabled, ", ") or "none")
			.. ")",
		"- Language modules: " .. table.concat(language_names, ", "),
	}

	local text = template
	text = text:gsub("__PROJECT_TABLE__", function()
		return project_table(root)
	end)
	text = text:gsub("__PLUGIN_INVENTORY__", function()
		return plugin_inventory(data)
	end)
	text = text:gsub("__STATS__", function()
		return table.concat(stats, "\n")
	end)
	text = text:gsub("__KNOWN_ISSUES__", function()
		return table.concat(known_issues, "\n")
	end)
	return text
end

function M.render(data, meta, root)
	return {
		agents = render_agents(data, root),
		binds = render_binds(data, meta),
	}
end

return M
