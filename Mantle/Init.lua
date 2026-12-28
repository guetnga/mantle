---@class MantleNamespace
---@field name string
---@field version string
---@field Colors Colors
---@field Core table
---@field API table
---@field UI table
---@field Profiles table
---@field Handlers table
---@field defaults table
---@field db table

local addonName, ns = ...

---@cast ns MantleNamespace

ns.name = addonName
ns.version = "0.1.0"

ns.Core = {}
ns.API = {}
ns.UI = {}
ns.Profiles = {}
ns.Handlers = {}

ns.defaults = {
  enabled = true,
  scale = 1.0,
  showTimers = true,
}
