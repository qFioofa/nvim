-- Buffer switching shared by the global <S-h>/<S-l> mappings. Core knows
-- nothing about file-tree plugins: they register a provider here after setup.
local M = {}

local providers = {}

-- Provider shape (all fields optional):
--   order  = function() -> bufnr[]  (nil = fall back to the generic order)
--   is_pane = function(bufnr) -> boolean  (windows that only host a sidebar)
function M.register(provider)
	providers[#providers + 1] = provider
end

local function generic_order()
	local bufs = {}
	for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
		if info.buftype == "" and info.name ~= "" then
			bufs[#bufs + 1] = info.bufnr
		end
	end
	table.sort(bufs, function(a, b)
		return vim.api.nvim_buf_get_name(a) < vim.api.nvim_buf_get_name(b)
	end)
	return bufs
end

local function order()
	for i = #providers, 1, -1 do
		local provider = providers[i]
		if provider.order then
			local ok, bufs = pcall(provider.order)
			if ok and bufs then
				return bufs
			end
		end
	end
	return generic_order()
end

local function is_pane(bufnr)
	for _, provider in ipairs(providers) do
		if provider.is_pane then
			local ok, result = pcall(provider.is_pane, bufnr)
			if ok and result then
				return true
			end
		end
	end
	return false
end

local function usable_window()
	local current = vim.api.nvim_get_current_win()
	if not is_pane(vim.api.nvim_win_get_buf(current)) then
		return current
	end
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)
		if
			vim.api.nvim_win_get_config(win).relative == ""
			and not is_pane(buf)
		then
			return win
		end
	end
	return current
end

function M.switch(delta)
	local bufs = order()
	if #bufs == 0 then
		return
	end

	local current = vim.api.nvim_get_current_buf()
	local index
	for i, bufnr in ipairs(bufs) do
		if bufnr == current then
			index = i
			break
		end
	end
	if index then
		index = (index - 1 + delta) % #bufs + 1
	else
		index = delta > 0 and 1 or #bufs
	end

	local target = bufs[index]
	local wins = vim.fn.win_findbuf(target)
	if #wins > 0 then
		vim.api.nvim_set_current_win(wins[1])
		return
	end

	local win = usable_window()
	vim.api.nvim_win_set_buf(win, target)
	vim.api.nvim_set_current_win(win)
end

return M
