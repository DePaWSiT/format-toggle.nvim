local M = {}

---@type table<string, boolean>
local disabled_formatters = {}

---refresh lualine if available
local function lualine_refresh()
  local ok_lualine, lualine = pcall(require, "lualine")
  if ok_lualine then
    lualine.refresh()
  end
end

---Toggle formatter by giving the name of the formatter
---@param name string? Name of the formatter
function M.toggle_formatter(name)
  local bufnr = vim.api.nvim_get_current_buf()
  local ok_conform, conform = pcall(require, "conform")
  if ok_conform then
    -- check for lsp option
    if name == "lsp" then
      require("format-toggle.picker").picker(
        { "never", "fallback", "prefer", "first", "last" },
        { prompt = "Choose lsp option: " },
        function(item, _)
          if item then
            require("format-toggle.options").set_lsp_format_option(item)
          end
        end
      )
      return
    end
    local formatters = conform.list_formatters_for_buffer(bufnr)
    -- when going through the picker, add lsp as option
    if not name then
      table.insert(formatters, "lsp")
      require("format-toggle.picker").picker(formatters, { prompt = "Choose formatter: " }, function(item, _)
        if item then
          M.toggle_formatter(item)
        end
      end)
      return
    end
    for _, value in pairs(formatters) do
      if name == value then
        disabled_formatters[name] = not M.is_disabled(name)
        vim.notify(string.format("%s %s", name, disabled_formatters[name] and "disabled" or "enabled"), 2)
      end
    end
    lualine_refresh()
  end
end

---Whether a formatter is in the disabled list
---@param name string Name of the formatter
---@return boolean is_disabled If formatter is disabled or not
function M.is_disabled(name)
  return disabled_formatters[name] == true
end

---Function for getting display_text for the active formatter(s)
---It looks at active formatters for the buffer and remove the disabled ones
---@param bufnr integer? Optional bufnr, otherwise will default to api.nvim_get_current_buf()
---@return Conform_formatter_return return_object info on the active formatter
function M.conform_formatters(bufnr)
  if not bufnr then
    bufnr = vim.api.nvim_get_current_buf()
  end

  local ok_conform, conform = pcall(require, "conform")
  if ok_conform then
    local formatters = conform.list_formatters_for_buffer(bufnr)
    formatters = vim.tbl_filter(function(formatter)
      return not M.is_disabled(formatter)
    end, formatters)

    local options = require("format-toggle.options").get_options()
    local prefix = options.prefix

    if #formatters == 0 then
      return { formatters = formatters, display_text = prefix .. " None" }
    end

    local primary = formatters[1]
    local display_text = prefix .. " " .. primary .. (#formatters > 1 and " + " .. (#formatters - 1) or "")
    return { formatters = formatters, display_text = display_text }
  end

  return { formatters = {}, display_text = "No Conform" }
end

function M.formatter_display()
  local obj = M.conform_formatters()
  return obj.display_text
end

return M
