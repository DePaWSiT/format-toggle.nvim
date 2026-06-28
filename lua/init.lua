local M = {}
local config = {}

function M.setup(opts)
	local default = require("default")
	config = vim.tbl_extend("force", default, opts)
end

function M.get_config()
	return config
end

return M
