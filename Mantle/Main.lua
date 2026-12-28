local _, ns = ...

---@cast ns MantleNamespace

local frame = CreateFrame("Frame")

local handlers = {
  ADDON_LOADED = ns.Handlers.AddonLoaded,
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
