local ADDON_NAME, ns = ...
local L = ns.L

function TremorTracker:SaveDragPosition()
  if not self.iconFrame then return end

  local point, _, relativePoint, xOffset, yOffset = self.iconFrame:GetPoint()

  TremorTrackerDB.position = {
    iconPoint = point,
    relativePoint = relativePoint,
    xOffset = xOffset,
    yOffset = yOffset
  }
end

function TremorTracker:OnDragStop()
  self:StopMovingOrSizing()
  TremorTracker:SaveDragPosition()
end

function TremorTracker:EnableDragging()
  if not self.iconFrame then return end

  self:PrintAddonMessage(
    format(
      L.ICON_POSITION_UNLOCKED,
      TremorTracker.lockCommandExample
    )
  )

  local frame = self.iconFrame

  frame:SetMovable(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", self.OnDragStop)
end

function TremorTracker:DisableDragging()
  if not self.iconFrame then return end

  self:PrintAddonMessage(
    format(
      L.ICON_POSITION_LOCKED,
      TremorTracker.unlockCommandExample
    )
  )

  local frame = self.iconFrame

  frame:SetMovable(false)
  frame:EnableMouse(false)
  frame:RegisterForDrag()
  frame:SetScript("OnDragStart", nil)
  frame:SetScript("OnDragStop", nil)
end