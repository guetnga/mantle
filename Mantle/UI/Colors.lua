---@alias ColorFormatter fun(text: string|number): string

---@class Colors
---@field primary ColorFormatter
---@field success ColorFormatter
---@field warning ColorFormatter
---@field error ColorFormatter
---@field info ColorFormatter
---@field muted ColorFormatter
---@field highlight ColorFormatter

---@type MantleNamespace
local ns = select(2, ...)

local palette = {
  primary = "8ac6a0",
  success = "7ec699",
  warning = "e5c07b",
  error = "e06c75",
  info = "61afef",
  muted = "7f848e",
  highlight = "c678dd",
}

local Colors = {}

for name, color in pairs(palette) do
  Colors[name] = function(text)
    return "|cff" .. color .. text .. "|r"
  end
end

---@cast Colors Colors
ns.Colors = Colors
