---@type MantleNamespace
local ns = select(2, ...)

local Colors = ns.Colors

local frame = CreateFrame("Frame")

local function onAddonLoaded(name)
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

local handlers = {
  ADDON_LOADED = onAddonLoaded,
}

frame:SetScript("OnEvent", function(_, event, ...)
  local handler = handlers[event]

  if handler then
    handler(...)
  end
end)

for event in pairs(handlers) do
  frame:RegisterEvent(event)
end
