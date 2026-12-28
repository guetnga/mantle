---@class MantleNamespace
---@field name string
---@field version string
---@field Colors Colors
---@field Core table
---@field API table
---@field UI table
---@field Profiles table
---@field defaults table
---@field db table

---@type MantleNamespace
local ns = select(2, ...)

ns.name = ...
ns.version = "0.1.0"

ns.Core = {}
ns.API = {}
ns.UI = {}
ns.Profiles = {}

ns.defaults = {
  enabled = true,
  scale = 1.0,
  showTimers = true,
}
