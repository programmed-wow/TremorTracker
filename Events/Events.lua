local eventFrame = CreateFrame("Frame")
local eventHandlersFrame = CreateFrame("Frame")

local addonCapabilityEventFrame = TremorTracker.addonCapabilityEventFrame
local addonCapabilityEventHandlersFrame = TremorTracker.addonCapabilityEventHandlersFrame

function addonCapabilityEventHandlersFrame.PLAYER_REGEN_DISABLED()
  TremorTracker:HandleCombatEntered()
end

function addonCapabilityEventHandlersFrame.PLAYER_REGEN_ENABLED()
  TremorTracker:HandleCombatExited()
end

function addonCapabilityEventHandlersFrame.PLAYER_TOTEM_UPDATE()
  TremorTracker:HandleActiveTotemsUpdate()
end

function addonCapabilityEventHandlersFrame.PLAYER_ENTERING_WORLD()
  TremorTracker:HandlePlayerEnteringWorld()
end

function addonCapabilityEventHandlersFrame.PLAYER_DEAD()
  TremorTracker:HandleDead()
end

function addonCapabilityEventHandlersFrame.PLAYER_ALIVE()
  -- PLAYER_ALIVE means character is in a state where it
  -- can move around again (includes the case of releasing
  -- spirit to become a ghost). It doesn't necessarily
  -- mean the player is literally alive.
  TremorTracker:HandlePlayerAlive()
end

function addonCapabilityEventHandlersFrame.PLAYER_UNGHOST()
  TremorTracker:HandlePlayerAlive()
end

function eventHandlersFrame.PLAYER_LOGIN()
  if not TremorTracker:PlayingShaman() then
    return
  end

  TremorTracker:Init()
  TremorTracker:HideFrame()

  if TremorTrackerDB.testMode or TremorTracker:ShouldShowFrame() then
    TremorTracker:ShowFrame()
  end
  
  addonCapabilityEventFrame:SetScript("OnEvent", function(self, event)
    local functionalityDisabled = (
      TremorTrackerDB.testMode
      or (TremorTracker:IsInBG() and not TremorTracker:BGEnabled())
    )

    if functionalityDisabled then
      return 
    end

    if addonCapabilityEventHandlersFrame[event] then
      addonCapabilityEventHandlersFrame[event]()
    end
  end)
  
  TremorTracker:BindEventsToEventsFrame(
    addonCapabilityEventFrame,
    addonCapabilityEventHandlersFrame
  )
end

function eventHandlersFrame.PLAYER_LOGOUT()
  addonCapabilityEventFrame:SetScript("OnEvent", nil)
end

eventFrame:SetScript("OnEvent", function(self, event)
  if eventHandlersFrame[event] then
    eventHandlersFrame[event]()
  end
end)

for eventKey in pairs(eventHandlersFrame) do
  eventFrame:RegisterEvent(eventKey)
end
