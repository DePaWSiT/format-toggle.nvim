local M = {}

local format_util = require("format-toggle.format")
local options = require("format-toggle.options")

---Start method
---@param opts Options
function M.setup(opts)
  options.set_options(opts)
  M.create_user_commands()
end

---Create user commands
function M.create_user_commands()
  vim.api.nvim_create_user_command(options.get_options().toggle_cmd, function(toggle_opts)
    local opts_count = #toggle_opts.fargs
    if opts_count == 0 then
      --TODO: implement picker support alternative
      vim.notify("picker support not yet implemented", 2)
    else
      for _, arg in ipairs(toggle_opts.fargs) do
        format_util.toggle_formatter(arg)
      end
    end
  end, { nargs = "*" })
end

M.formatter_display = function()
  return format_util.formatter_display()
end
M.is_disabled = function(name)
  return format_util.is_disabled(name)
end
M.toggle_formatter = function(name)
  return format_util.toggle_formatter(name)
end
M.available_formatters = function(bufnr)
  return format_util.conform_formatters(bufnr)
end

return M
