local _, ns = ...

---@cast ns MantleNamespace

---@class MantleHandlers
---@field AddonLoaded fun(frame: Frame, name: string)
---@field UnitAura fun(frame: Frame, unit: string)

ns.Handlers = {} --[[@as MantleHandlers]]
