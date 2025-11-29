local ADDON_NAME, ns = ...
local L = ns.L

function TremorTracker:PrintTestModeNotice()
  TremorTracker:PrintAddonMessage(L.TEST_MODE_DESCRIPTION)
  TremorTracker:PrintAddonMessage(
    format(
      L.TEST_MODE_MORE_INFO,
      TremorTracker.testModeInfoCommandExample
    )
  )
end

function TremorTracker:PrintTestModeInformation()
  TremorTracker:PrintAddonMessage(
    format(
      L.TEST_MODE_UNLOCK_LOCK_INFO,
      TremorTracker.unlockCommandExample,
      TremorTracker.lockCommandExample
    )
  )

  TremorTracker:PrintAddonMessage(
    format(
      L.TEST_MODE_SIZE_INFO,
      TremorTracker.resizeCommandUsageExample
    )
  )

  TremorTracker:PrintAddonMessage(
    format(
      L.TEST_MODE_DISABLE_INFO,
      TremorTracker.testCommandExample
    )
  )
end

function TremorTracker:PrintAddonMessage(message)
  local addonIdentifierString = TremorTracker.addonIdentifierString

  DEFAULT_CHAT_FRAME:AddMessage(
    addonIdentifierString .. " " .. message
  )
end