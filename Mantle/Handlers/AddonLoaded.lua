local _, ns = ...

---@cast ns MantleNamespace

local Colors = ns.Colors

local function handler(frame, name)
  if name ~= ns.name then
    return
  end

  MantleDB = MantleDB or {}

  for key, value in pairs(ns.defaults) do
    if MantleDB[key] == nil then
      MantleDB[key] = value
    end
  end

  ns.db = MantleDB

  frame:UnregisterEvent("ADDON_LOADED")

  print("[" .. Colors.success("Mantle") .. "] Addon version: " .. ns.version)
end

ns.Handlers.AddonLoaded = handler
