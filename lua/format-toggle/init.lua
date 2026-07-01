local M = {}
---@type Options
local config = {}

M.format_util = require("format-toggle.format")

---Start method
---@param opts Options
function M.setup(opts)
  local default = require("format-toggle.defaultOptions")
  config = vim.tbl_extend("force", config, default, opts)
  M.create_user_commands()
end

---Returns the config
---@return Options Config
function M.get_config()
  return config
end

---Create user commands
function M.create_user_commands()
  vim.api.nvim_create_user_command(config.toggle_cmd, function(toggle_opts)
    M.format_util.toggle_formatter(toggle_opts.args)
  end, { nargs = 1 })
end

return M
