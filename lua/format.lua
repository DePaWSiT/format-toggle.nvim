local M = {}

local disabled_formatters = {}

function M.toggle_formatter(name)
	disabled_formatters[name] = not disabled_formatters[name]
	local ok_snacks, notify = pcall(require, "snacks.notify")
	if ok_snacks then
		notify.notify(string.format("%s %s", name, disabled_formatters[name] and "disabled" or "enabled"))
	end
	local ok_lualine, lualine = pcall(require, "lualine")
	if ok_lualine then
		lualine.refresh()
	end
end

function M.is_disabled(name)
	return disabled_formatters[name] == true
end

function M.conform_formatters()
	local bufnr = vim.api.nvim_get_current_buf()
	local ok_conform, conform = pcall(require, "conform")
	if ok_conform then
		local formatters = conform.list_formatters_for_buffer(bufnr)
		formatters = vim.tbl_filter(function(formatter)
			return not disabled_formatters[formatter]
		end, formatters)
		local config = require("init").get_config()
		local prefix = config.prefix

		if #formatters == 0 then
			return prefix .. "󰉼 None"
		end

		local primary = formatters[1]
		return prefix .. "󰉼 " .. primary .. (#formatters > 1 and " +" .. (#formatters - 1) or "")
	end
end

return M
