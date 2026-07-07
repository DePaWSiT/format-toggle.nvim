# format-toggle.nvim
Toggle conform formatters.
Basically it keeps a list of disabled formatters
and removes them from the list of formatters that get passed on to conform.nvim

## NOTE:
Partially written with (help of) AI. I am not very familiar with (n)vim api? (the vim. methods)
Nor am i particulary experienced with lua

## Setup
Starting with adding the plugin to your config
This does use Lazy.nvim as that is what i use
```lua
return {
    "DePaWSiT/format-toggle.nvim",
    lazy = true,
    event = { "BufRead", "BufNewFile" },
    cmd = { "FormatToggle" } 
    opts = {
        prefix = "󰉼",
    },
}
```
Next is the need to get the list of non-disabled formatters over to conform.
I like to have it on the format_on_save function so here is how that goes.
When combined with Lazy.nvim, you can do it in a few ways:
1. Have opts be a function and make it return the table (i don't use this option so might have a typo or something)
```lua
opts = function()
    local formatters = require("format.toggle").format_util.conform_formatters()
    format_on_save = {
        formatters = formatters,
        -- own config parts
    }
end
```

2. Pass opts to config and put it all there
```lua
opts = {
    -- own opts here
},
config = function(_, opts)
    opts.format_on_save = function(bufnr)
      local formatters = require("format-toggle").format_util.conform_formatters(bufnr)
      return {
        formatters = formatters.formatters,
        -- own config here
      }
    end
    --remaining config here

    require("conform").setup(opts)
end
```
## Usage
Pretty straightforward stuff:
```txt
:FormatToggle <formatter-name>
```

Want to toggle stylua?
```txt
:FormatToggle stylua
```
Which will produce a message that stylua is disabled or enabled

## Getting active formatters
Should probably be an independant thing but i wanted it in lualine so in lualine it shall go
if you don't want it in lualine you can use
```lua
require("format-toggle").format_util.formatter_display()
```
which should return active formatters

If you already use lualine
```lua
opts = function(_, opts)
    local format_util = require("format-toggle").format_util
    opts.sections = {
      lualine_x = { format_util.formatter_display },
    }
  end,
```
choose the location yourself but this should give you a general idea how to use it

## TODO:
- [ ] The ability to set your own FormatToggle command
- [ ] Select formatter to toggle with a picker of choice instead of typing (will still probably type it tho)
- [ ] The ability to set a keybind (is probably just a documentation thing as you should be able to map a command to a function call)
- [ ] remove the format_util object when calling methods as it looks stupid and serves no purpose (skill issue)
