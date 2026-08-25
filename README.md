# format-toggle.nvim

Toggle conform formatters.
Basically it keeps a list of disabled formatters
and removes them from the list of formatters that get passed on to conform.nvim

## NOTE:

Partially written with (help of) AI. I am not very familiar with (n)vim api? (the vim. methods)
Nor am i particulary experienced with lua

## Requirements

- [conform.nvim](https://github.com/stevearc/conform.nvim/tree/master)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) (optional)

## Setup

Starting with adding the plugin to your config
This is how that would look like using Lazy.nvim

```lua
return {
    "DePaWSiT/format-toggle.nvim",
    lazy = true,
    event = { "BufNewFile", "BufReadPre" },
    cmd = { "FormatToggle" },
    keys = function()
        return {
          {
            "<leader>ft",
            function()
                vim.cmd("FormatToggle")
            end,
            mode = "n",
            desc = "Toggle formatter",
          },
        }
    end,
    dependencies = {
        "stevearc/conform.nvim",
        -- optional
        -- "nvim-lualine/lualine.nvim"
    },
    opts = {
        --prefix for displaying active formatter(s) (mostly just for funny icons)
        prefix = "󰉼",
        --command for using format-toggle (must match the cmd above if you use Lazy)
        toggle_cmd = "FormatToggle"
        --picker you want to use, currently only support for snacks.picker
        --value can be "generic" | "snacks" (defaults to "generic")
        picker = "generic"
        --lsp_format is to set the lsp_format value to be passed to conform
        --this value is not actually taken FROM conform so if you have the value set in conform, i recommend it also settting it here
        -- value can be "never" | "fallback" | "prefer" | "first" | "last" conform and this (defaults to "never")
        lsp_format = "never"
    },
}
```

### In conform.nvim

Next is the need to get the list of non-disabled formatters over to conform.
I like to have it on the format_on_save function so here is how that goes.
When combined with Lazy.nvim, you can do it in a few ways:
Have opts be a function and make it return the table (i don't use this option so might have a typo or something)

#### Option 1 in opts

```lua
opts = function()
    local formatters = require("format-toggle").available_formatters()
    return {
        -- other opts
        format_on_save = {
            formatters = formatters.formatters,
            lsp_format = formatters.lsp_format,
            -- own config parts
        }
    }
end
```

#### Option 2 in config

Pass opts to config and put it all there

```lua
opts = {
    -- own opts here
},
config = function(_, opts)
    opts.format_on_save = function(bufnr)
      local formatters = require("format-toggle").available_formatters(bufnr)
      return {
        formatters = formatters.formatters,
        lsp_format = formatters.lsp_format,
        -- own config here
      }
    end
    --remaining config here

    require("conform").setup(opts)
end
```

Since the table produced in format_on_save gets passed to the main format function.
You can use a smiliar setup for your main format method.

## Usage

Pretty straightforward stuff:

```txt
:FormatToggle <formatter1-name> ...
```

Want to toggle stylua?

```txt
:FormatToggle stylua
```

Which will produce a message that stylua is disabled or enabled.
You should be able to toggle multiple formatters by providing multiple formatter-names separated by a space

If you want to select from a list of available formatters for the buffer, you can do

```txt
:FormatToggle
```

which will open a picker menu for toggling available formatters or the lsp

### LSP

For changing the lsp format option, you can do:

```txt
:FormatToggle lsp
```

Which will open a picker/ui.select giving you options for lsp_format.
Was considering being able to type the entire command in 1 line but using ui.select made it so you can narrow possible input and makes checking a bit easier.

## Getting active formatters

Should probably be an independant thing but i wanted it in lualine so in lualine it shall go
if you don't want it in lualine you can use

```lua
require("format-toggle").formatter_display()
```

which should return active formatters

If you already use lualine

```lua
opts = function(_, opts)
    local format_toggle = require("format-toggle")
    opts.sections = {
      lualine_x = { format_toggle.formatter_display },
    }
  end,
```

choose the location yourself but this should give you a general idea how to use it

## TODO:

- [x] The ability to set your own FormatToggle command
- [x] Select formatter to toggle with a picker of choice instead of typing (will still probably type it tho)
- [x] The ability to set a keybind (is probably just a documentation thing as you should be able to map a command to a function call)
- [x] Remove the format_util object when calling methods as it looks stupid and serves no purpose (skill issue)
- [x] Change lsp behavior on command so you can do

```txt
:FormatToggle lsp
```
