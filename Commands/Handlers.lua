local ADDON_NAME, ns = ...
local L = ns.L

function TremorTracker.Commands:HandleLock()
  TremorTracker:DisableDragging()
  TremorTrackerDB.locked = true
end

function TremorTracker.Commands:HandleUnlock()
  TremorTracker:EnableDragging()
  TremorTrackerDB.locked = false
end

function TremorTracker.Commands:HandleResize(parsedMessage)
  local COMMAND_ARGUMENT_INDEX = 2
  local sizeArgument = parsedMessage[COMMAND_ARGUMENT_INDEX]

  if not sizeArgument then
    TremorTracker:PrintAddonMessage(
      format(
        L.ICON_RESIZE_ERROR_MISSING_VALUE,
        TremorTracker.resizeCommandUsageExample
      )
    )

    return
  end

  local sizeArgumentValueValid = (
    TremorTracker:ValueIsValidPositiveInteger(sizeArgument)
  )

  if not sizeArgumentValueValid then
    TremorTracker:PrintAddonMessage(
      format(
        L.ICON_RESIZE_ERROR_INVALID_VALUE,
        TremorTracker.resizeCommandUsageExample
      )
    )

    return
  end

  local sizeArgumentValue = tonumber(sizeArgument)

  TremorTrackerDB.size = sizeArgumentValue
  TremorTracker:ResizeIcon(sizeArgumentValue)
  TremorTracker:PrintAddonMessage(L.ICON_RESIZED)
end

function TremorTracker.Commands:HandleTest()
  TremorTrackerDB.testMode = not TremorTrackerDB.testMode
  
  if TremorTrackerDB.testMode then
    TremorTracker:ShowFrame()
    TremorTracker:PrintTestModeNotice()

    return
  end

  TremorTracker:HideFrame()
  TremorTracker:PrintAddonMessage(L.TEST_MODE_DISABLED_FUNCTIONALITY_NOTICE)
end

function TremorTracker.Commands:HandleTestModeInfo()
  TremorTracker:PrintTestModeInformation()
end

function TremorTracker.Commands:HandleDefault()
  TremorTracker:PrintAddonMessage(
    format(
      L.USAGE,
      TremorTracker.lockCommandExample,
      TremorTracker.unlockCommandExample,
      TremorTracker.resizeCommandExample,
      TremorTracker.testCommandExample,
      TremorTracker.testModeInfoCommandExample,
      TremorTracker.bgToggleCommandExample
    )
  )

  TremorTracker:PrintAddonMessage(
    TremorTrackerDB.testMode and L.TEST_MODE_ENABLED or L.TEST_MODE_DISABLED
  )
end

function TremorTracker.Commands:HandleBGToggle()
  local enabled = not TremorTrackerDB.bgEnabled

  TremorTrackerDB.bgEnabled = enabled

  if TremorTracker:ShouldShowFrame() then
    TremorTracker:ShowFrame()
  end

  if not enabled then
    TremorTracker:HideFrame()
  end

  TremorTracker:PrintAddonMessage(
    enabled and L.BG_FUNCTIONALITY_ENABLED or L.BG_FUNCTIONALITY_DISABLED
  )
end