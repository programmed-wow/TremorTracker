local ADDON_NAME, ns = ...
local L = ns.L

function TremorTracker:Init()
  self:PrintAddonMessage(L.INITIALIZED)

  self:CreateIcon()

  if not TremorTrackerDB.locked then
    self:EnableDragging()
  end

  if TremorTrackerDB.testMode then
    self:PrintTestModeNotice()
  end
end

function TremorTracker:HandleCombatEntered()
  if not self:TremorActive() and self:IsInPVP() then
    self:ShowFrame()
  end
end

function TremorTracker:HandleCombatExited()
  if not self:IsInPVP() then
    self.HideFrame()
  end
end

function TremorTracker:HandleActiveTotemsUpdate()
  if not self:IsInPVP() then
    return
  end

  if self:TremorActive() then
    self:HideFrame()
    return
  end

  if not self:TremorActive() then
    self:ShowFrame()
  end
end

function TremorTracker:HandlePlayerEnteringWorld()
  if self:ShouldShowFrame() then
    self:ShowFrame()
    
    return
  end

  self:HideFrame()
end

function TremorTracker:HandleDead()
  self:HideFrame()
end

function TremorTracker:HandlePlayerAlive()
  -- See event binding comment for what
  -- "PLAYER_ALIVE" means.

  if self:ShouldShowFrame() then
    self:ShowFrame()
  end
end

function TremorTracker:HandlePlayerUnghost()
  if self:ShouldShowFrame() then
    self:ShowFrame()
  end
end