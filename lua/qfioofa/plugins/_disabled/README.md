# `plugins/_disabled/`

Plugin modules that are kept around but **not loaded**: `pluginManager/specs.lua`
only scans directories under `lua/qfioofa/plugins/` whose name does not start
with `_`, so everything in this folder is ignored by both backends (lazy.nvim
and vim.pack) and by `scripts/docs`.

Contents:

| Path | What it is |
| --- | --- |
| `common/conflira/` | Jira + Confluence client (was disabled in `7bcb1dc`). Works only with `$CONFLIRA_DIR` pointing at the Data Center fork; upstream is Cloud-only. |
| `common/dap/keymaps.lua`, `common/dap/options.lua` | Old `dapui` mappings, never wired into the active `plugins/dap/init.lua` (dapui is not installed). |
| `v012/avante/` | Avante AI agent (`v0.5.0`, needs Neovim 0.12+). |
| `v012/mcphub/` | MCPHub client + its `servers.json`. |
| `legacy/java.lua` | Superseded by `languages/java/init.lua`. Pure duplicate, kept only for reference. |

## Re-enabling a module

1. Move the directory back: `git mv lua/qfioofa/plugins/_disabled/v012/avante lua/qfioofa/plugins/avante`.
2. Fix module names if the group prefix is gone (`qfioofa.plugins.avante.*`
   already works for a flat `plugins/avante/`; `mcphub/options.lua` points at
   the old `servers.json` location and needs the path updated).
3. Run `make docs` — the inventory and BINDS will pick the module up again.

Alternatively, keep the module in `plugins/<name>/` and set `enabled = false`
in its spec: the module is then visible to the docs but never installed,
loaded or mapped.
