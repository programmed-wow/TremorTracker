TremorTracker = TremorTracker or {}
TremorTracker.spellId = 1108143
TremorTracker.earthTotemSlotId = 2
TremorTracker.totemName = "Tremor Totem"
TremorTracker.iconFrame = nil
TremorTracker.commands = {
  LOCK = "lock",
  UNLOCK = "unlock",
  TEST = "test",
  RESIZE = "resize",
  TEST_MODE_INFO = "test-mode-info",
  BG_TOGGLE = 'bg-toggle'
}
TremorTracker.addonCapabilityEventFrame = CreateFrame("Frame")
TremorTracker.addonCapabilityEventHandlersFrame = CreateFrame("Frame")
TremorTracker.commandString = "/tremortracker"
TremorTracker.resizeCommandUsageExample = format("%s resize 64", TremorTracker.commandString)
TremorTracker.addonIdentifierString = format("|cffffe05a[Tremor Tracker]|r ")
TremorTracker.lockCommandExample = format(
  "%s %s",
  TremorTracker.commandString,
  TremorTracker.commands.LOCK
)

TremorTracker.unlockCommandExample = format(
  "%s %s",
  TremorTracker.commandString,
  TremorTracker.commands.UNLOCK
)

TremorTracker.testCommandExample = format(
  "%s %s",
  TremorTracker.commandString,
  TremorTracker.commands.TEST
)

TremorTracker.testModeInfoCommandExample = format(
  "%s %s",
  TremorTracker.commandString,
  TremorTracker.commands.TEST_MODE_INFO
)

TremorTracker.resizeCommandExample = format(
  "%s %s <value>",
  TremorTracker.commandString,
  TremorTracker.commands.RESIZE
)

TremorTracker.bgToggleCommandExample = format(
  "%s %s",
  TremorTracker.commandString,
  TremorTracker.commands.BG_TOGGLE
)

TremorTracker.Commands = {}

TremorTrackerDB = TremorTrackerDB or {}
TremorTrackerDB.locked = TremorTrackerDB.locked or false
TremorTrackerDB.testMode = TremorTrackerDB.testMode or false
TremorTrackerDB.position = TremorTrackerDB.position or {
  iconPoint = "CENTER",
  relativePoint = "LEFT",
  xOffset = 0,
  yOffset = 0
}
TremorTrackerDB.size = TremorTrackerDB.size or 64
TremorTrackerDB.bgEnabled = TremorTrackerDB.bgEnabled or false
