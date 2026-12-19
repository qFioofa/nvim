# BINDS.md

> Карта кастомных клавиатурных сокращений этого Neovim-конфига.
>
> Файл генерируется командой `make docs`; не редактируйте его вручную.
> Источник данных — Lua-файлы конфига. Проверка синхронизации: `make check-docs`.

## Легенда

- `<leader>` — пробел (`vim.g.mapleader = " "`).
- Режимы: `n` normal, `i` insert, `v` visual/select, `x` visual block, `o` operator-pending, `t` terminal, `c` command-line, `s` select.
- Область: `глобально`, `buffer: LSP`, `buffer: Java`, `buffer: Ruby`, `nvim-tree`, `neo-tree`, `dashboard`, `cmp`, `tabout`, `Telescope prompt`, `dapui`.
- В таблицах указаны только маппинги, которые заданы или переопределены этим конфигом; встроенные default-маппинги плагинов не перечислены.

## Сводка

- Кастомных активных маппингов: **218**
- Всего записей, включая неактивные и нейтрализованные: **233**
- Секций: **21**

## Редактор, файлы, буферы, окна

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<C-q>` | n | Quit all (force) | глобально | [lua/qfioofa/options/keymaps.lua:58](lua/qfioofa/options/keymaps.lua#L58) |
| `<C-w>` | n | Write file (force) | глобально | [lua/qfioofa/options/keymaps.lua:61](lua/qfioofa/options/keymaps.lua#L61) |
| `<C-s>` | n, i | Write file | глобально | [lua/qfioofa/options/keymaps.lua:65](lua/qfioofa/options/keymaps.lua#L65) |
| `<leader>x` | n | Buffer: close | глобально | [lua/qfioofa/options/keymaps.lua:66](lua/qfioofa/options/keymaps.lua#L66) |
| `q` | n | Buffer: close | глобально | [lua/qfioofa/options/keymaps.lua:67](lua/qfioofa/options/keymaps.lua#L67) |
| `<C-;>` | n, v | Enter command mode | глобально | [lua/qfioofa/options/keymaps.lua:68](lua/qfioofa/options/keymaps.lua#L68) |
| `Y` | n | Yank to end of line | глобально | [lua/qfioofa/options/keymaps.lua:69](lua/qfioofa/options/keymaps.lua#L69) |
| `gx` | n | Open link/file under cursor | глобально | [lua/qfioofa/options/keymaps.lua:70](lua/qfioofa/options/keymaps.lua#L70) |
| `<leader>w-` | n | Split: horizontal | глобально | [lua/qfioofa/options/keymaps.lua:73](lua/qfioofa/options/keymaps.lua#L73) |
| `<leader>w|` | n | Split: vertical | глобально | [lua/qfioofa/options/keymaps.lua:74](lua/qfioofa/options/keymaps.lua#L74) |
| `<C-h>` | n | Window: focus left | глобально | [lua/qfioofa/options/keymaps.lua:77](lua/qfioofa/options/keymaps.lua#L77) |
| `<C-j>` | n | Window: focus down | глобально | [lua/qfioofa/options/keymaps.lua:78](lua/qfioofa/options/keymaps.lua#L78) |
| `<C-k>` | n | Window: focus up | глобально | [lua/qfioofa/options/keymaps.lua:79](lua/qfioofa/options/keymaps.lua#L79) |
| `<C-l>` | n | Window: focus right | глобально | [lua/qfioofa/options/keymaps.lua:80](lua/qfioofa/options/keymaps.lua#L80) |
| `<leader>dd` | n | Delete entire buffer | глобально | [lua/qfioofa/options/keymaps.lua:81](lua/qfioofa/options/keymaps.lua#L81) |
| `<leader>yy` | n | Yank entire buffer | глобально | [lua/qfioofa/options/keymaps.lua:82](lua/qfioofa/options/keymaps.lua#L82) |
| `<C-Up>` | n | Resize: decrease height | глобально | [lua/qfioofa/options/keymaps.lua:84](lua/qfioofa/options/keymaps.lua#L84) |
| `<C-Down>` | n | Resize: increase height | глобально | [lua/qfioofa/options/keymaps.lua:85](lua/qfioofa/options/keymaps.lua#L85) |
| `<C-Left>` | n | Resize: increase width | глобально | [lua/qfioofa/options/keymaps.lua:86](lua/qfioofa/options/keymaps.lua#L86) |
| `<C-Right>` | n | Resize: decrease width | глобально | [lua/qfioofa/options/keymaps.lua:87](lua/qfioofa/options/keymaps.lua#L87) |
| `<S-l>` | n | Buffer: next | глобально | [lua/qfioofa/options/keymaps.lua:91](lua/qfioofa/options/keymaps.lua#L91) |
| `<S-h>` | n | Buffer: previous | глобально | [lua/qfioofa/options/keymaps.lua:94](lua/qfioofa/options/keymaps.lua#L94) |
| `<leader>fn` | n | New file | глобально | [lua/qfioofa/options/keymaps.lua:100](lua/qfioofa/options/keymaps.lua#L100) |
| `<leader>uh` | n | Clear search highlight | глобально | [lua/qfioofa/options/keymaps.lua:114](lua/qfioofa/options/keymaps.lua#L114) |
| `<leader>uw` | n | Toggle line wrap | глобально | [lua/qfioofa/options/keymaps.lua:118](lua/qfioofa/options/keymaps.lua#L118) |
| `<` | v | Indent left (keep selection) | глобально | [lua/qfioofa/options/keymaps.lua:126](lua/qfioofa/options/keymaps.lua#L126) |
| `>` | v | Indent right (keep selection) | глобально | [lua/qfioofa/options/keymaps.lua:127](lua/qfioofa/options/keymaps.lua#L127) |
| `<A-j>` | v | Move line down | глобально | [lua/qfioofa/options/keymaps.lua:129](lua/qfioofa/options/keymaps.lua#L129) |
| `<A-k>` | v | Move line up | глобально | [lua/qfioofa/options/keymaps.lua:130](lua/qfioofa/options/keymaps.lua#L130) |
| `p` | v | Paste without overwriting register | глобально | [lua/qfioofa/options/keymaps.lua:131](lua/qfioofa/options/keymaps.lua#L131) |
| `J` | x | Move selection down | глобально | [lua/qfioofa/options/keymaps.lua:134](lua/qfioofa/options/keymaps.lua#L134) |
| `K` | x | Move selection up | глобально | [lua/qfioofa/options/keymaps.lua:135](lua/qfioofa/options/keymaps.lua#L135) |
| `<A-j>` | x | Move selection down | глобально | [lua/qfioofa/options/keymaps.lua:136](lua/qfioofa/options/keymaps.lua#L136) |
| `<A-k>` | x | Move selection up | глобально | [lua/qfioofa/options/keymaps.lua:137](lua/qfioofa/options/keymaps.lua#L137) |
| `<C-h>` | t | Terminal: focus left window | глобально | [lua/qfioofa/options/keymaps.lua:140](lua/qfioofa/options/keymaps.lua#L140) |
| `<C-j>` | t | Terminal: focus down window | глобально | [lua/qfioofa/options/keymaps.lua:141](lua/qfioofa/options/keymaps.lua#L141) |
| `<C-k>` | t | Terminal: focus up window | глобально | [lua/qfioofa/options/keymaps.lua:142](lua/qfioofa/options/keymaps.lua#L142) |
| `<C-l>` | t | Terminal: focus right window | глобально | [lua/qfioofa/options/keymaps.lua:143](lua/qfioofa/options/keymaps.lua#L143) |
| `<Esc>` | t | Terminal: exit to normal mode | глобально | [lua/qfioofa/options/keymaps.lua:144](lua/qfioofa/options/keymaps.lua#L144) |
| `<Esc>` | n | Hide highlight | глобально | [lua/qfioofa/options/keymaps.lua:160](lua/qfioofa/options/keymaps.lua#L160) |

## Поиск и навигация

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `s` | n, x, o | Flash *(неактивно)* | глобально | [lua/qfioofa/plugins/flash/keymaps.lua:7](lua/qfioofa/plugins/flash/keymaps.lua#L7) |
| `S` | n, x, o | Flash Treesitter *(неактивно)* | глобально | [lua/qfioofa/plugins/flash/keymaps.lua:15](lua/qfioofa/plugins/flash/keymaps.lua#L15) |
| `r` | o | Remote Flash *(неактивно)* | глобально | [lua/qfioofa/plugins/flash/keymaps.lua:23](lua/qfioofa/plugins/flash/keymaps.lua#L23) |
| `R` | o, x | Treesitter Search *(неактивно)* | глобально | [lua/qfioofa/plugins/flash/keymaps.lua:31](lua/qfioofa/plugins/flash/keymaps.lua#L31) |
| `<c-s>` | c | Toggle Flash Search *(неактивно)* | глобально | [lua/qfioofa/plugins/flash/keymaps.lua:39](lua/qfioofa/plugins/flash/keymaps.lua#L39) |
| `K` | n | hover.nvim (open) | глобально | [lua/qfioofa/plugins/hover/keymaps.lua:3](lua/qfioofa/plugins/hover/keymaps.lua#L3) |
| `gK` | n | hover.nvim (enter) | глобально | [lua/qfioofa/plugins/hover/keymaps.lua:10](lua/qfioofa/plugins/hover/keymaps.lua#L10) |
| `<C-p>` | n | hover.nvim (previous source) | глобально | [lua/qfioofa/plugins/hover/keymaps.lua:17](lua/qfioofa/plugins/hover/keymaps.lua#L17) |
| `<C-n>` | n | hover.nvim (next source) | глобально | [lua/qfioofa/plugins/hover/keymaps.lua:24](lua/qfioofa/plugins/hover/keymaps.lua#L24) |
| `<leader>ff` | n | Find Files (tree) | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:11](lua/qfioofa/plugins/telescope/keymaps.lua#L11) |
| `<leader>fF` | n | Find Files (flat) | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:12](lua/qfioofa/plugins/telescope/keymaps.lua#L12) |
| `<leader>fg` | n | Find in Files (grouped) | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:13](lua/qfioofa/plugins/telescope/keymaps.lua#L13) |
| `<leader>fG` | n | Find in Files (flat) | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:14](lua/qfioofa/plugins/telescope/keymaps.lua#L14) |
| `<leader>fw` | n | Find Word (under cursor) | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:15](lua/qfioofa/plugins/telescope/keymaps.lua#L15) |
| `<leader>fb` | n | Find in Buffer | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:17](lua/qfioofa/plugins/telescope/keymaps.lua#L17) |
| `<leader>fr` | n | Recent Files | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:21](lua/qfioofa/plugins/telescope/keymaps.lua#L21) |
| `<leader>fh` | n | Help Tags | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:22](lua/qfioofa/plugins/telescope/keymaps.lua#L22) |
| `<leader>fc` | n | Commands | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:23](lua/qfioofa/plugins/telescope/keymaps.lua#L23) |
| `<leader>fk` | n | Keymaps | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:24](lua/qfioofa/plugins/telescope/keymaps.lua#L24) |
| `<leader>fl` | n | List Buffers | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:25](lua/qfioofa/plugins/telescope/keymaps.lua#L25) |
| `<leader>fs` | n | Treesitter Symbols | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:26](lua/qfioofa/plugins/telescope/keymaps.lua#L26) |
| `<leader>fd` | n | Diagnostics | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:27](lua/qfioofa/plugins/telescope/keymaps.lua#L27) |
| `<leader>fm` | n | Media Files | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:29](lua/qfioofa/plugins/telescope/keymaps.lua#L29) |
| `<leader>gf` | n | Git Files | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:35](lua/qfioofa/plugins/telescope/keymaps.lua#L35) |
| `<leader>gs` | n | Git Status | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:36](lua/qfioofa/plugins/telescope/keymaps.lua#L36) |
| `<leader>gc` | n | Git Commits | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:37](lua/qfioofa/plugins/telescope/keymaps.lua#L37) |
| `<leader>gb` | n | Git Branches | глобально | [lua/qfioofa/plugins/telescope/keymaps.lua:38](lua/qfioofa/plugins/telescope/keymaps.lua#L38) |

## Git и история

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>gv` | n | Diffview: working tree | глобально | [lua/qfioofa/plugins/diffview/keymaps.lua:11](lua/qfioofa/plugins/diffview/keymaps.lua#L11) |
| `<leader>gV` | n | Diffview: close | глобально | [lua/qfioofa/plugins/diffview/keymaps.lua:15](lua/qfioofa/plugins/diffview/keymaps.lua#L15) |
| `<leader>gF` | n | Diffview: file history | глобально | [lua/qfioofa/plugins/diffview/keymaps.lua:17](lua/qfioofa/plugins/diffview/keymaps.lua#L17) |
| `<leader>gH` | n | Diffview: repo history | глобально | [lua/qfioofa/plugins/diffview/keymaps.lua:24](lua/qfioofa/plugins/diffview/keymaps.lua#L24) |
| `<leader>go` | n | Diffview: open revision | глобально | [lua/qfioofa/plugins/diffview/keymaps.lua:28](lua/qfioofa/plugins/diffview/keymaps.lua#L28) |
| `[c` | n | Prev hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:14](lua/qfioofa/plugins/gitsigns/keymaps.lua#L14) |
| `]c` | n | Next hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:14](lua/qfioofa/plugins/gitsigns/keymaps.lua#L14) |
| `<leader>hp` | n | Preview hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:46](lua/qfioofa/plugins/gitsigns/keymaps.lua#L46) |
| `<leader>hi` | n | Preview hunk inline | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:48](lua/qfioofa/plugins/gitsigns/keymaps.lua#L48) |
| `<leader>hb` | n | Blame line | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:53](lua/qfioofa/plugins/gitsigns/keymaps.lua#L53) |
| `<leader>hB` | n | Blame file | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:59](lua/qfioofa/plugins/gitsigns/keymaps.lua#L59) |
| `<leader>hd` | n | Diff this file | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:60](lua/qfioofa/plugins/gitsigns/keymaps.lua#L60) |
| `<leader>hD` | n | Diff against HEAD~ | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:62](lua/qfioofa/plugins/gitsigns/keymaps.lua#L62) |
| `<leader>hq` | n | Hunks to quickfix | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:68](lua/qfioofa/plugins/gitsigns/keymaps.lua#L68) |
| `<leader>hQ` | n | All hunks to quickfix | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:69](lua/qfioofa/plugins/gitsigns/keymaps.lua#L69) |
| `<leader>hs` | n, v | Stage hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:71](lua/qfioofa/plugins/gitsigns/keymaps.lua#L71) |
| `<leader>hr` | n, v | Reset hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:77](lua/qfioofa/plugins/gitsigns/keymaps.lua#L77) |
| `<leader>hS` | n | Stage buffer | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:82](lua/qfioofa/plugins/gitsigns/keymaps.lua#L82) |
| `<leader>hR` | n | Reset buffer | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:83](lua/qfioofa/plugins/gitsigns/keymaps.lua#L83) |
| `<leader>hu` | n | Undo stage hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:84](lua/qfioofa/plugins/gitsigns/keymaps.lua#L84) |
| `ih` | o, x | Select hunk | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:86](lua/qfioofa/plugins/gitsigns/keymaps.lua#L86) |
| `<leader>tb` | n | Toggle line blame | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:93](lua/qfioofa/plugins/gitsigns/keymaps.lua#L93) |
| `<leader>tw` | n | Toggle word diff | глобально | [lua/qfioofa/plugins/gitsigns/keymaps.lua:98](lua/qfioofa/plugins/gitsigns/keymaps.lua#L98) |
| `<leader>lg` | n | LazyGit | глобально | [lua/qfioofa/plugins/lazygit/keymaps.lua:2](lua/qfioofa/plugins/lazygit/keymaps.lua#L2) |

## LSP и код

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>cf` | n, v | Format buffer/selection | глобально | [lua/qfioofa/plugins/conform/keymaps.lua:4](lua/qfioofa/plugins/conform/keymaps.lua#L4) |
| `<leader>tl` | n | LSP: toggle (detach/reload) | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:9](lua/qfioofa/plugins/lspconfig/keymaps.lua#L9) |
| `<leader>to` | n | LSP: open error messages | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:22](lua/qfioofa/plugins/lspconfig/keymaps.lua#L22) |
| `<leader>te` | n | LSP: toggle errors visibility | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:29](lua/qfioofa/plugins/lspconfig/keymaps.lua#L29) |
| `gd` | n | LSP: [G]oto [D]efinition | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:48](lua/qfioofa/plugins/lspconfig/keymaps.lua#L48) |
| `gr` | n | LSP: [G]oto [R]eferences | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:49](lua/qfioofa/plugins/lspconfig/keymaps.lua#L49) |
| `gI` | n | LSP: [G]oto [I]mplementation | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:50](lua/qfioofa/plugins/lspconfig/keymaps.lua#L50) |
| `<leader>D` | n | LSP: Type Search ([D], global) | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:51](lua/qfioofa/plugins/lspconfig/keymaps.lua#L51) |
| `<leader>ds` | n | LSP: [D]ocument [S]ymbols | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:52](lua/qfioofa/plugins/lspconfig/keymaps.lua#L52) |
| `<leader>ws` | n | LSP: [W]orkspace [S]ymbols | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:53](lua/qfioofa/plugins/lspconfig/keymaps.lua#L53) |
| `gT` | n | LSP: [G]oto [T]ype Definition | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:58](lua/qfioofa/plugins/lspconfig/keymaps.lua#L58) |
| `<leader>rn` | n | LSP: [R]e[n]ame | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:72](lua/qfioofa/plugins/lspconfig/keymaps.lua#L72) |
| `<leader>ca` | n | LSP: [C]ode [A]ction | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:73](lua/qfioofa/plugins/lspconfig/keymaps.lua#L73) |
| `<leader>ca` | v, x | LSP: [C]ode [A]ction (range) | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:77](lua/qfioofa/plugins/lspconfig/keymaps.lua#L77) |
| `<leader>sh` | n | LSP: [S]ignature [H]elp | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:84](lua/qfioofa/plugins/lspconfig/keymaps.lua#L84) |
| `gD` | n | LSP: [G]oto [D]eclaration | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:90](lua/qfioofa/plugins/lspconfig/keymaps.lua#L90) |
| `<leader>cl` | n | LSP: [C]ode [L]ens run | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:95](lua/qfioofa/plugins/lspconfig/keymaps.lua#L95) |
| `<leader>th` | n | LSP: [T]oggle Inlay [H]ints | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:103](lua/qfioofa/plugins/lspconfig/keymaps.lua#L103) |
| `<leader>po` | n | LSP: [P]ython [O]rganize imports | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:118](lua/qfioofa/plugins/lspconfig/keymaps.lua#L118) |
| `<leader>pa` | n | LSP: [P]ython [A]dd missing imports | buffer: LSP | [lua/qfioofa/plugins/lspconfig/keymaps.lua:126](lua/qfioofa/plugins/lspconfig/keymaps.lua#L126) |
| `<leader>sd` | n | Saga: buffer diagnostics (float) | глобально | [lua/qfioofa/plugins/lspsaga/keymaps.lua:7](lua/qfioofa/plugins/lspsaga/keymaps.lua#L7) |
| `<leader>sw` | n | Saga: workspace diagnostics (float) | глобально | [lua/qfioofa/plugins/lspsaga/keymaps.lua:12](lua/qfioofa/plugins/lspsaga/keymaps.lua#L12) |
| `<leader>so` | n | Saga: symbols outline | глобально | [lua/qfioofa/plugins/lspsaga/keymaps.lua:17](lua/qfioofa/plugins/lspsaga/keymaps.lua#L17) |
| `<leader>sf` | n | Saga: finder (refs/defs/impl) | глобально | [lua/qfioofa/plugins/lspsaga/keymaps.lua:22](lua/qfioofa/plugins/lspsaga/keymaps.lua#L22) |
| `<leader>nd` | n | Generate doc comment | глобально | [lua/qfioofa/plugins/neogen/keymaps.lua:2](lua/qfioofa/plugins/neogen/keymaps.lua#L2) |
| `<leader>jd` | n | Java: generate Javadoc | глобально | [lua/qfioofa/plugins/neogen/keymaps.lua:3](lua/qfioofa/plugins/neogen/keymaps.lua#L3) |

## Отладка (DAP)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>db` | n | Debug: toggle breakpoint | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:3](lua/qfioofa/plugins/dap/keymaps.lua#L3) |
| `<leader>dc` | n | Debug: continue / start | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:8](lua/qfioofa/plugins/dap/keymaps.lua#L8) |
| `<leader>do` | n | Debug: step over | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:12](lua/qfioofa/plugins/dap/keymaps.lua#L12) |
| `<leader>di` | n | Debug: step into | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:13](lua/qfioofa/plugins/dap/keymaps.lua#L13) |
| `<leader>du` | n | Debug: step out | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:14](lua/qfioofa/plugins/dap/keymaps.lua#L14) |
| `<leader>dr` | n | Debug: toggle REPL | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:15](lua/qfioofa/plugins/dap/keymaps.lua#L15) |
| `<leader>dx` | n | Debug: terminate | глобально | [lua/qfioofa/plugins/dap/keymaps.lua:16](lua/qfioofa/plugins/dap/keymaps.lua#L16) |

## Java (buffer-local)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>jc` | n | Java: test class | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:26](lua/qfioofa/languages/java/keymaps.lua#L26) |
| `<leader>jm` | n | Java: test nearest method | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:27](lua/qfioofa/languages/java/keymaps.lua#L27) |
| `<leader>jt` | n | Java: pick test | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:28](lua/qfioofa/languages/java/keymaps.lua#L28) |
| `<leader>jo` | n | Java: organize imports | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:29](lua/qfioofa/languages/java/keymaps.lua#L29) |
| `<leader>jp` | n | Java: reload project config | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:31](lua/qfioofa/languages/java/keymaps.lua#L31) |
| `<leader>jb` | n | Java: build workspace | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:35](lua/qfioofa/languages/java/keymaps.lua#L35) |
| `<leader>js` | n | Java: extended symbols (incl. inherited) | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:37](lua/qfioofa/languages/java/keymaps.lua#L37) |
| `<leader>jS` | n | Java: go to super implementation | buffer: Java | [lua/qfioofa/languages/java/keymaps.lua:42](lua/qfioofa/languages/java/keymaps.lua#L42) |

## Ruby / Rails (buffer-local)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>rr` | n | Ruby: run file | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:9](lua/qfioofa/languages/ruby/keymaps.lua#L9) |
| `<leader>rt` | n | Rails: run tests | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:13](lua/qfioofa/languages/ruby/keymaps.lua#L13) |
| `<leader>rn` | n | Rails: run nearest test | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:17](lua/qfioofa/languages/ruby/keymaps.lua#L17) |
| `<leader>rg` | n | Rails: generate | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:21](lua/qfioofa/languages/ruby/keymaps.lua#L21) |
| `<leader>rs` | n | Rails: server | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:28](lua/qfioofa/languages/ruby/keymaps.lua#L28) |
| `<leader>rc` | n | Rails: console | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:32](lua/qfioofa/languages/ruby/keymaps.lua#L32) |
| `<leader>rk` | n | Rubocop: autocorrect file | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:39](lua/qfioofa/languages/ruby/keymaps.lua#L39) |
| `<leader>rd` | n | Ruby: debug file | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:43](lua/qfioofa/languages/ruby/keymaps.lua#L43) |
| `<leader>rb` | n | RSpec: run nearest spec | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:47](lua/qfioofa/languages/ruby/keymaps.lua#L47) |
| `<leader>ra` | n | RSpec: run all specs | buffer: Ruby | [lua/qfioofa/languages/ruby/keymaps.lua:56](lua/qfioofa/languages/ruby/keymaps.lua#L56) |

## Дерево файлов (nvim-tree)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<C-e>` | n | Toggle file tree | глобально | [lua/qfioofa/plugins/nvim-tree/init.lua](lua/qfioofa/plugins/nvim-tree/init.lua) |
| `<CR>` | n | nvim-tree: Open | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:10](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L10) |
| `w` | n | nvim-tree: Open | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:10](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L10) |
| `h` | n | nvim-tree: Close folder | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:15](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L15) |
| `<BS>` | n | nvim-tree: Close folder | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:20](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L20) |
| `<Tab>` | n | nvim-tree: Preview file | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:35](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L35) |
| `<C-]>` | n | nvim-tree: CD into folder | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:37](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L37) |
| `-` | n | nvim-tree: CD up | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:41](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L41) |
| `+` | n | nvim-tree: Create file/folder | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:44](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L44) |
| `r` | n | nvim-tree: Rename | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:46](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L46) |
| `<C-r>` | n | nvim-tree: Rename: full path | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:47](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L47) |
| `x` | n | nvim-tree: Cut | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:48](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L48) |
| `C` | n | nvim-tree: Copy relative path | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:53](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L53) |
| `Y` | n | nvim-tree: Copy absolute path | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:58](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L58) |
| `E` | n | nvim-tree: Expand all | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:64](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L64) |
| `W` | n | nvim-tree: Collapse all | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:65](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L65) |
| `R` | n | nvim-tree: Refresh tree | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:66](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L66) |
| `H` | n | nvim-tree: Toggle hidden files | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:68](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L68) |
| `I` | n | nvim-tree: Toggle git ignored | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:73](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L73) |
| `gi` | n | nvim-tree: Toggle git changed only | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:78](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L78) |
| `f` | n | nvim-tree: Live filter | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:82](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L82) |
| `F` | n | nvim-tree: Clear live filter | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:83](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L83) |
| `S` | n | nvim-tree: Search | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:84](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L84) |
| `K` | n | nvim-tree: File info | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:85](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L85) |
| `g?` | n | nvim-tree: Show help | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:86](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L86) |
| `q` | n | nvim-tree: Close tree | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:87](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L87) |
| `bd` | n | nvim-tree: Delete bookmarked | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:91](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L91) |
| `bm` | n | nvim-tree: Move bookmarked | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:92](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L92) |
| `a` | n | nvim-tree: Create file/folder | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `c` | n | nvim-tree: Copy filename | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `d` | n | nvim-tree: Delete | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `m` | n | nvim-tree: Toggle bookmark | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `o` | n | nvim-tree: Open | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `p` | n | nvim-tree: Paste | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `s` | n | nvim-tree: Open: horizontal split | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `t` | n | nvim-tree: Open: new tab | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `v` | n | nvim-tree: Open: vertical split | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |
| `y` | n | nvim-tree: Copy | nvim-tree | [lua/qfioofa/plugins/nvim-tree/keymaps.lua:131](lua/qfioofa/plugins/nvim-tree/keymaps.lua#L131) |

## Буферы (neo-tree)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>eb` | n | Toggle buffer explorer | глобально | [lua/qfioofa/plugins/neo-tree/keymaps.lua:3](lua/qfioofa/plugins/neo-tree/keymaps.lua#L3) |

## Dashboard (snacks)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `f` | n | Find File | dashboard | [lua/qfioofa/plugins/snacks/options.lua:140](lua/qfioofa/plugins/snacks/options.lua#L140) |
| `n` | n | New File | dashboard | [lua/qfioofa/plugins/snacks/options.lua:146](lua/qfioofa/plugins/snacks/options.lua#L146) |
| `g` | n | Find Text | dashboard | [lua/qfioofa/plugins/snacks/options.lua:152](lua/qfioofa/plugins/snacks/options.lua#L152) |
| `r` | n | Recent Files | dashboard | [lua/qfioofa/plugins/snacks/options.lua:158](lua/qfioofa/plugins/snacks/options.lua#L158) |
| `c` | n | Config | dashboard | [lua/qfioofa/plugins/snacks/options.lua:164](lua/qfioofa/plugins/snacks/options.lua#L164) |
| `q` | n | Quit | dashboard | [lua/qfioofa/plugins/snacks/options.lua:168](lua/qfioofa/plugins/snacks/options.lua#L168) |

## Терминал (toggleterm)

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>tt` | n | Terminal: floating | глобально | [lua/qfioofa/plugins/toggleterm/keymaps.lua:5](lua/qfioofa/plugins/toggleterm/keymaps.lua#L5) |
| `<leader>th` | n | Terminal: horizontal split | глобально | [lua/qfioofa/plugins/toggleterm/keymaps.lua:11](lua/qfioofa/plugins/toggleterm/keymaps.lua#L11) |
| `<leader>tv` | n | Terminal: vertical split | глобально | [lua/qfioofa/plugins/toggleterm/keymaps.lua:17](lua/qfioofa/plugins/toggleterm/keymaps.lua#L17) |

## UI и уведомления

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<S-Enter>` | c | Redirect Cmdline | глобально | [lua/qfioofa/plugins/noice/keymaps.lua:3](lua/qfioofa/plugins/noice/keymaps.lua#L3) |
| `<leader>nl` | n | Noice Last Message | глобально | [lua/qfioofa/plugins/noice/keymaps.lua:11](lua/qfioofa/plugins/noice/keymaps.lua#L11) |
| `<leader>nh` | n | Noice History | глобально | [lua/qfioofa/plugins/noice/keymaps.lua:18](lua/qfioofa/plugins/noice/keymaps.lua#L18) |
| `<leader>na` | n | Noice All | глобально | [lua/qfioofa/plugins/noice/keymaps.lua:25](lua/qfioofa/plugins/noice/keymaps.lua#L25) |
| `<leader>un` | n | Dismiss All Notifications | глобально | [lua/qfioofa/plugins/notify/keymaps.lua:3](lua/qfioofa/plugins/notify/keymaps.lua#L3) |
| `<leader>.` | n | Toggle top context | глобально | [lua/qfioofa/plugins/treesitter-context/keymaps.lua:4](lua/qfioofa/plugins/treesitter-context/keymaps.lua#L4) |

## Сессии и auto-save

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>as` | n | Toggle auto-save | глобально | [lua/qfioofa/plugins/auto-save/keymaps.lua:3](lua/qfioofa/plugins/auto-save/keymaps.lua#L3) |
| `<leader>ss` | n | Session: save | глобально | [lua/qfioofa/plugins/auto-session/keymaps.lua:4](lua/qfioofa/plugins/auto-session/keymaps.lua#L4) |
| `<leader>sr` | n | Session: restore | глобально | [lua/qfioofa/plugins/auto-session/keymaps.lua:5](lua/qfioofa/plugins/auto-session/keymaps.lua#L5) |

## Markdown, undo и прочее

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>tm` | n | Toggle markdown render | глобально | [lua/qfioofa/plugins/render-markdown/keymaps.lua:3](lua/qfioofa/plugins/render-markdown/keymaps.lua#L3) |
| `<leader>U` | n | [U]ndo tree | глобально | [lua/qfioofa/plugins/undotree/keymaps.lua:2](lua/qfioofa/plugins/undotree/keymaps.lua#L2) |

## Внутренние маппинги плагинов

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<C-k>` | i, c | Выбрать предыдущий пункт | cmp | [lua/qfioofa/plugins/cmp/options.lua:40](lua/qfioofa/plugins/cmp/options.lua#L40) |
| `<C-j>` | i, c | Выбрать следующий пункт | cmp | [lua/qfioofa/plugins/cmp/options.lua:41](lua/qfioofa/plugins/cmp/options.lua#L41) |
| `<C-b>` | i, c | Прокрутить документацию вверх | cmp | [lua/qfioofa/plugins/cmp/options.lua:42](lua/qfioofa/plugins/cmp/options.lua#L42) |
| `<C-f>` | i, c | Прокрутить документацию вниз | cmp | [lua/qfioofa/plugins/cmp/options.lua:43](lua/qfioofa/plugins/cmp/options.lua#L43) |
| `<C-Space>` | i, c | Запустить completion | cmp | [lua/qfioofa/plugins/cmp/options.lua:44](lua/qfioofa/plugins/cmp/options.lua#L44) |
| `<C-y>` | i, c | Отключено (cmp.config.disable) | cmp | [lua/qfioofa/plugins/cmp/options.lua:45](lua/qfioofa/plugins/cmp/options.lua#L45) |
| `<C-e>` | i, c | Прервать / закрыть меню | cmp | [lua/qfioofa/plugins/cmp/options.lua:46](lua/qfioofa/plugins/cmp/options.lua#L46) |
| `<CR>` | i, c | Подтвердить выбранный пункт | cmp | [lua/qfioofa/plugins/cmp/options.lua:50](lua/qfioofa/plugins/cmp/options.lua#L50) |
| `<Tab>` | i, s | Следующий пункт / jump по сниппету | cmp | [lua/qfioofa/plugins/cmp/options.lua:51](lua/qfioofa/plugins/cmp/options.lua#L51) |
| `<S-Tab>` | i, s | Предыдущий пункт / jump назад | cmp | [lua/qfioofa/plugins/cmp/options.lua:65](lua/qfioofa/plugins/cmp/options.lua#L65) |
| `<Tab>` | i | Выйти из пары/скобки вперёд | tabout | [lua/qfioofa/plugins/tabout/options.lua:2](lua/qfioofa/plugins/tabout/options.lua#L2) |
| `<S-Tab>` | i | Выйти из пары/скобки назад | tabout | [lua/qfioofa/plugins/tabout/options.lua:3](lua/qfioofa/plugins/tabout/options.lua#L3) |
| `<C-t>` | i | Обычный Tab | tabout | [lua/qfioofa/plugins/tabout/options.lua:6](lua/qfioofa/plugins/tabout/options.lua#L6) |
| `<C-d>` | i | Обычный Shift-Tab | tabout | [lua/qfioofa/plugins/tabout/options.lua:7](lua/qfioofa/plugins/tabout/options.lua#L7) |
| `<C-j>` | i | Следующий результат / файл | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:41](lua/qfioofa/plugins/telescope/options.lua#L41) |
| `<C-k>` | i | Предыдущий результат / файл | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:42](lua/qfioofa/plugins/telescope/options.lua#L42) |
| `<C-u>` | i | Прокрутить preview вверх | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:43](lua/qfioofa/plugins/telescope/options.lua#L43) |
| `<C-d>` | i | Прокрутить preview вниз | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:44](lua/qfioofa/plugins/telescope/options.lua#L44) |
| `<C-q>` | i | Отправить в quickfix и открыть | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:45](lua/qfioofa/plugins/telescope/options.lua#L45) |
| `<esc>` | i | Закрыть Telescope | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:46](lua/qfioofa/plugins/telescope/options.lua#L46) |
| `<C-x>` | i | Удалить буфер (buffers picker) | Telescope prompt | [lua/qfioofa/plugins/telescope/options.lua:67](lua/qfioofa/plugins/telescope/options.lua#L67) |

## Намеренно нейтрализованные клавиши

Эти клавиши намеренно отключены, чтобы не ждать `timeoutlen` или не конфликтовать с другим префиксом.

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<Space>` | n, x, s, o | Намеренно отключено | глобально | [lua/qfioofa/options/keymaps.lua:53](lua/qfioofa/options/keymaps.lua#L53) |
| `<C-w>d` | n | Намеренно отключено | глобально | [lua/qfioofa/options/keymaps.lua:153](lua/qfioofa/options/keymaps.lua#L153) |
| `<C-w><C-d>` | n | Намеренно отключено | глобально | [lua/qfioofa/options/keymaps.lua:154](lua/qfioofa/options/keymaps.lua#L154) |

## Неактивные / мёртвые маппинги

Файлы/опции существуют в репозитории, но не подключены к активному конфигу. Раздел нужен, чтобы мёртвый код не терялся из виду.

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `e` | n | dapui: edit *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:50](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L50) |
| `<2-LeftMouse>` | n | dapui: expand *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:51](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L51) |
| `<CR>` | n | dapui: expand *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:51](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L51) |
| `o` | n | dapui: open *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:52](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L52) |
| `d` | n | dapui: remove *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:53](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L53) |
| `r` | n | dapui: repl *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:54](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L54) |
| `t` | n | dapui: toggle *(неактивно)* | dapui | [lua/qfioofa/plugins/_disabled/common/dap/options.lua:55](lua/qfioofa/plugins/_disabled/common/dap/options.lua#L55) |

## Прочие плагины

| Клавиши | Режим | Описание | Область | Источник |
| --- | --- | --- | --- | --- |
| `<leader>kp` | n | Physical keyboard UI | глобально | [lua/qfioofa/plugins/physical-keyboard/keymaps.lua:2](lua/qfioofa/plugins/physical-keyboard/keymaps.lua#L2) |

## which-key: группы префиксов

| Префикс | Группа | Источник |
| --- | --- | --- |
| `<leader>e` | Explorer / Buffers | [lua/qfioofa/plugins/which-key/options.lua:8](lua/qfioofa/plugins/which-key/options.lua#L8) |
| `<leader>f` | Find | [lua/qfioofa/plugins/which-key/options.lua:9](lua/qfioofa/plugins/which-key/options.lua#L9) |
| `<leader>g` | Git / Diff / Goto | [lua/qfioofa/plugins/which-key/options.lua:10](lua/qfioofa/plugins/which-key/options.lua#L10) |
| `<leader>h` | Git hunks | [lua/qfioofa/plugins/which-key/options.lua:11](lua/qfioofa/plugins/which-key/options.lua#L11) |
| `<leader>c` | Code | [lua/qfioofa/plugins/which-key/options.lua:12](lua/qfioofa/plugins/which-key/options.lua#L12) |
| `<leader>C` | Confluence | [lua/qfioofa/plugins/which-key/options.lua:13](lua/qfioofa/plugins/which-key/options.lua#L13) |
| `<leader>d` | Diagnostics / Debug / Delete | [lua/qfioofa/plugins/which-key/options.lua:14](lua/qfioofa/plugins/which-key/options.lua#L14) |
| `<leader>t` | Toggle / Terminal | [lua/qfioofa/plugins/which-key/options.lua:15](lua/qfioofa/plugins/which-key/options.lua#L15) |
| `<leader>k` | Keyboard | [lua/qfioofa/plugins/which-key/options.lua:16](lua/qfioofa/plugins/which-key/options.lua#L16) |
| `<leader>j` | Java | [lua/qfioofa/plugins/which-key/options.lua:17](lua/qfioofa/plugins/which-key/options.lua#L17) |
| `<leader>J` | Jira | [lua/qfioofa/plugins/which-key/options.lua:18](lua/qfioofa/plugins/which-key/options.lua#L18) |
| `<leader>n` | Noice | [lua/qfioofa/plugins/which-key/options.lua:19](lua/qfioofa/plugins/which-key/options.lua#L19) |
| `<leader>r` | Rename / Ruby | [lua/qfioofa/plugins/which-key/options.lua:20](lua/qfioofa/plugins/which-key/options.lua#L20) |
| `<leader>w` | Workspace / Write | [lua/qfioofa/plugins/which-key/options.lua:21](lua/qfioofa/plugins/which-key/options.lua#L21) |
| `<leader>u` | UI / Notify | [lua/qfioofa/plugins/which-key/options.lua:22](lua/qfioofa/plugins/which-key/options.lua#L22) |
| `<leader>l` | LazyGit | [lua/qfioofa/plugins/which-key/options.lua:23](lua/qfioofa/plugins/which-key/options.lua#L23) |
| `<leader>s` | LSP (Saga) / Session | [lua/qfioofa/plugins/which-key/options.lua:24](lua/qfioofa/plugins/which-key/options.lua#L24) |
| `<leader>a` | Auto-save | [lua/qfioofa/plugins/which-key/options.lua:25](lua/qfioofa/plugins/which-key/options.lua#L25) |
| `<leader>i` | AI / Avante | [lua/qfioofa/plugins/which-key/options.lua:26](lua/qfioofa/plugins/which-key/options.lua#L26) |
| `<leader>p` | Python | [lua/qfioofa/plugins/which-key/options.lua:27](lua/qfioofa/plugins/which-key/options.lua#L27) |
| `<leader>y` | Yank | [lua/qfioofa/plugins/which-key/options.lua:28](lua/qfioofa/plugins/which-key/options.lua#L28) |

## Пересечения клавиш

| Клавиши | Режим | Контексты | Что перекрывается | Статус |
| --- | --- | --- | --- | --- |
| `<S-Tab>` | i | cmp, tabout | Предыдущий пункт / jump назад — [lua/qfioofa/plugins/cmp/options.lua:65](lua/qfioofa/plugins/cmp/options.lua#L65)<br>Выйти из пары/скобки назад — [lua/qfioofa/plugins/tabout/options.lua:3](lua/qfioofa/plugins/tabout/options.lua#L3) | известно: cmp и tabout оба переопределяют S-Tab в insert; проверить порядок загрузки |
| `<Tab>` | i | cmp, tabout | Следующий пункт / jump по сниппету — [lua/qfioofa/plugins/cmp/options.lua:51](lua/qfioofa/plugins/cmp/options.lua#L51)<br>Выйти из пары/скобки вперёд — [lua/qfioofa/plugins/tabout/options.lua:2](lua/qfioofa/plugins/tabout/options.lua#L2) | известно: cmp и tabout оба переопределяют Tab в insert; проверить порядок загрузки |
| `<leader>rn` | n | lsp, ruby | LSP: [R]e[n]ame — [lua/qfioofa/plugins/lspconfig/keymaps.lua:72](lua/qfioofa/plugins/lspconfig/keymaps.lua#L72)<br>Rails: run nearest test — [lua/qfioofa/languages/ruby/keymaps.lua:17](lua/qfioofa/languages/ruby/keymaps.lua#L17) | известно: LSP rename перекрывается Ruby Rails nearest test |
| `<leader>th` | n | global, lsp | LSP: [T]oggle Inlay [H]ints — [lua/qfioofa/plugins/lspconfig/keymaps.lua:103](lua/qfioofa/plugins/lspconfig/keymaps.lua#L103)<br>Terminal: horizontal split — [lua/qfioofa/plugins/toggleterm/keymaps.lua:11](lua/qfioofa/plugins/toggleterm/keymaps.lua#L11) | известно: toggleterm horizontal split перекрывается buffer-local LSP inlay hints |

## Как обновлять

1. Измените Lua-конфиг.
2. Запустите `make docs`.
3. Проверьте diff в `BINDS.md` и `AGENTS.md`.
4. Запустите `make check-docs` (в CI это делается автоматически).

Если маппинг задан через option-таблицу плагина (cmp, tabout, Telescope prompt, dapui), обновите `scripts/docs/meta.lua`: генератор специально падает, если описание или набор клавиш там устарели.
