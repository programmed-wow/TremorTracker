local tremorTrackerCommandString = TremorTracker.commandString
local resizeCommandUsageExample = TremorTracker.resizeCommandUsageExample

SLASH_TREMORTRACKER1 = tremorTrackerCommandString

SlashCmdList["TREMORTRACKER"] = function(message)
  local parsedMessage = {}
  local COMMAND_INDEX = 1
  local COMMAND_ARGUMENT_INDEX = 2

  for input in string.gmatch(message, "%S+") do
    table.insert(parsedMessage, input)
  end

  local commands = TremorTracker.commands
  local command = parsedMessage[COMMAND_INDEX] and parsedMessage[COMMAND_INDEX]:lower()

  if command == commands.LOCK then
    TremorTracker.Commands:HandleLock()

    return
  end

  if command == commands.UNLOCK then
    TremorTracker.Commands:HandleUnlock()

    return
  end

  if command == commands.RESIZE then
    TremorTracker.Commands:HandleResize(parsedMessage)

    return
  end

  if command == commands.TEST then
    TremorTracker.Commands:HandleTest()

    return
  end

  if command == commands.TEST_MODE_INFO then
    TremorTracker.Commands:HandleTestModeInfo()

    return
  end

  if command == commands.BG_TOGGLE then
    TremorTracker.Commands:HandleBGToggle()

    return
  end

  TremorTracker.Commands:HandleDefault()
end
