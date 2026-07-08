local M = {}

---@type Options
local options = {
  prefix = "",
  toggle_cmd = "FormatToggle",
}

function M.get_options()
  return options
end

function M.set_options(user_opts)
  options = vim.tbl_extend("force", options, user_opts)
end

return M
