local M = {}

---@type Options
local opts = require("format-toggle.options").get_options()

---generic picker
---@param formatters string[]
local function generic_picker(formatters)
  vim.ui.select(formatters, { prompt = "Choose formatter" }, function(item, _)
    if item then
      require("format-toggle.format").toggle_formatter(item)
    end
  end)
end

---snacks picker
---@param formatters string[]
local function snacks_picker(formatters)
  local ok_snacks_picker, picker = pcall(require, "snacks.picker")
  if not ok_snacks_picker then
    vim.notify("Could not find snacks.picker as available picker", 2)
    return
  end
  picker.select(formatters, { prompt = "Choose formatter" }, function(item, _)
    if item then
      require("format-toggle.format").toggle_formatter(item)
    end
  end)
end

---opens selected/found picker with formatters for options to enable or disable
---@param formatters string[]
function M.picker(formatters)
  if #formatters == 0 then
    vim.notify("No formatters found for the buffer", 2)
    return
  elseif opts.picker == "snacks" then
    snacks_picker(formatters)
  else
    generic_picker(formatters)
  end
end

return M
