local M = {}

---@type Options
local opts = require("format-toggle.options").get_options()

---generic picker
---@param items string[]
---@param format_opts vim.ui.select.Opts
---@param callback fun(item:string, idx:integer)
local function generic_picker(items, format_opts, callback)
  vim.ui.select(items, format_opts, callback)
end

---snacks picker
---@param items string[]
---@param format_opts vim.ui.select.Opts
---@param callback fun(item:string, idx:integer)
local function snacks_picker(items, format_opts, callback)
  local ok_snacks_picker, picker = pcall(require, "snacks.picker")
  if not ok_snacks_picker then
    vim.notify("Could not find snacks.picker as available picker", 3, opts.notif_opts)
    return
  end
  picker.select(items, { prompt = format_opts.prompt }, callback)
end

---opens selected/found picker with formatters for options to enable or disable
---@param items string[]
---@param format_opts vim.ui.select.Opts
---@param callback fun(item: string, idx: integer)
function M.picker(items, format_opts, callback)
  if #items == 0 then
    vim.notify("No items found for the picker", 3, opts.notif_opts)
    return
  elseif opts.picker == "snacks" then
    snacks_picker(items, format_opts, callback)
  else
    generic_picker(items, format_opts, callback)
  end
end

return M
