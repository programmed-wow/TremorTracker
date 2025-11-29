function TremorTracker:PlayingShaman()
  local _, englishClass = UnitClass("player")

  return englishClass == "SHAMAN"
end

function TremorTracker:BindEventsToEventsFrame(eventFrame, eventHandlersFrame)
  for eventKey in pairs(eventHandlersFrame) do
    eventFrame:RegisterEvent(eventKey)
  end
end

function TremorTracker:CreateIcon()
  if self.iconFrame then return end
  local _, _, icon = GetSpellInfo(TremorTracker.spellId)

  local iconFrame = CreateFrame("Frame", "TremorTrackerIconFrame", UIParent)
  local size = TremorTrackerDB.size
  local position = TremorTrackerDB.position
  iconFrame:SetSize(size, size)
  iconFrame:SetPoint(
    position.iconPoint,
    UIParent,
    position.relativePoint,
    position.xOffset,
    position.yOffset
  )

  local iconArtTexture = iconFrame:CreateTexture(nil, "ARTWORK")
  iconArtTexture:SetAllPoints(true)
  iconArtTexture:SetTexture(icon)

  iconFrame:SetClampedToScreen(true)

  self.iconFrame = iconFrame
end

function TremorTracker:ResizeIcon(value)
  if not self.iconFrame then
    return
  end

  self.iconFrame:SetSize(value, value)
end

function TremorTracker:TremorActive()
  local totemActive, totemName = GetTotemInfo(TremorTracker.earthTotemSlotId)

  if totemName == TremorTracker.totemName and totemActive then
    return true
  end

  return false
end

function TremorTracker:InCombat()
  return UnitAffectingCombat("player")
end

function TremorTracker:HideFrame()
  if not TremorTracker.iconFrame then return end

  TremorTracker.iconFrame:Hide()
end

function TremorTracker:ShowFrame()
  if not TremorTracker.iconFrame then return end

  TremorTracker.iconFrame:Show()
end

function TremorTracker:IsInArena()
  local inInstance, instanceType = IsInInstance()
  
  if not inInstance then
    return false
  end

  return instanceType == "arena"
end

function TremorTracker:IsInBG()
  local inInstance, instanceType = IsInInstance()

  if not inInstance then
    return false
  end

  return instanceType == "pvp"
end

function TremorTracker:IsInPVP()
  return TremorTracker:IsInArena() or TremorTracker:IsInBG()
end

function TremorTracker:ValueIsValidPositiveInteger(value)
  local valueAsNumber = tonumber(value)

  return (
    valueAsNumber ~= nil and
    valueAsNumber % 1 == 0 and
    valueAsNumber > 0
  )
end

function TremorTracker:BGEnabled()
  return TremorTrackerDB.bgEnabled
end

function TremorTracker:HasTremor()
  return IsSpellKnown(TremorTracker.spellId)
end

function TremorTracker:IsPlayerDead()
  return UnitIsDeadOrGhost("player")
end

function TremorTracker:ShouldShowFrame()
  if not TremorTracker.HasTremor() then
    return
  end

  return (
    (
      (TremorTracker:BGEnabled() and TremorTracker:IsInPVP())
      or TremorTracker:IsInArena()
    )
    and not TremorTracker:TremorActive()
    and not TremorTracker:IsPlayerDead()
  )
end
