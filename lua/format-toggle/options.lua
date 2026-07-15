local M = {}

---@type Options
local options = {
  prefix = "",
  toggle_cmd = "FormatToggle",
  picker = "generic",
  lsp_format = "never",
}

local notif_opts = {
  title = "Format-toggle",
  icon = options.prefix,
}

---get picker based on availability
---@return Picker_options
local function search_picker()
  local ok_snacks_picker, _ = pcall(require, "snacks.picker")
  if ok_snacks_picker then
    return "snacks"
  else
    return "generic"
  end
end

---Set options
---@return Options
function M.get_options()
  return options
end

---Set options
---@param user_opts Options
function M.set_options(user_opts)
  options.picker = search_picker()
  options = vim.tbl_extend("force", options, user_opts)
end

function M.set_lsp_format_option(option)
  options.lsp_format = option
  vim.notify("Update lsp_format_option to: " .. option, 2, notif_opts)
end

function M.get_notify_options()
  return notif_opts
end

return M
