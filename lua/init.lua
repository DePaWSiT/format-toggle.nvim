local format_util = require("DePaWSiT.format_util")

local M = {}
local config = {}

function M.setup(opts)
	local default = require("default")
	config = vim.tbl_extend("force", default, opts)
end

function M.get_config()
	return config
end

vim.api.nvim_create_user_command("FormatToggle", function(toggle_opts)
	format_util.toggle_formatter(toggle_opts.args)
end, { nargs = 1 })

return M
