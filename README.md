# Tremor Tracker

## Description
An addon that notifies the player if their Tremor Totem is not active/summoned by displaying a Tremor Totem icon on the screen during arena matches (and optionally battlegrounds). This addon is a reimplementation of the (core) functionality of [the original TremorTracker addon](https://www.wowinterface.com/downloads/info17989-TremorTracker.html), tailor-made to work in [Project Ascension's Warcraft Reborn](https://ascension.gg/en/features/classic-reborn).

## Configuration
After installing/enabling the addon, the only thing you will see when entering the world is a message in the chat frame saying that the addon has been initialized.

To configure the addon, enable test mode:
```
/tremortracker test
```

Test mode displays the Tremor Totem icon on the screen, allowing you to view its position/size during normal functionality. **Normal addon functionality is bypassed/disabled when the addon is in test mode.**

To configure the size of the icon use the `resize` command:
```
/tremortracker resize 64
```
Simply, the larger the number, the larger the icon.

To configure the position on the screen where the icon is displayed, use the `unlock` command:
```
/tremortracker unlock
```

Unlocking allows you to drag the icon to the desired position on the screen. When you are done, use the `lock` command to lock the icon's position:
```
/tremortracker lock
```

To disable test mode after configuring the icon's size/position, enter the `test` command again. This will restore the intended/normal functionality of the addon.

To get additional information about test mode in-game, there is the `test-mode-info` command:
```
/tremortracker test-mode-info
```

Some players may want this addon's functionality in both arena matches and battlegrounds. By default, the addon only functions in arena matches. To enable/disable this addon's functionality in battlegrounds, there is the `bg-toggle` command:
```
/tremortracker bg-toggle
```

After entering this command, the addon will communicate whether functionality in battlegrounds is enabled or disabled.

## About the implementation
This implementation only includes the core behavior of the original addon: displaying the Tremor Totem icon on the screen when Tremor Totem is not active. It does not include the party chat notification system described in the linked addon page.

In my experience with the original addon, configuration was a bit clunky and not the most user-friendly. With this implementation, I tried to make the configuration process as user-friendly as possible (at least as user-friendly as a command-based interface can be).

## Additional information
- I am a JS/TS software developer with no prior Lua/addon development experience.
- I used AI to understand/learn the following to implement the addon's functionality:
  - General Lua language concepts/constructs
  - Event binding within the client's runtime environment
  - APIs made available by the client's runtime environment (e.g., `IsSpellKnown`, `UnitIsDeadOrGhost`, `CreateFrame`, etc.)
- I am probably not following all best practices.