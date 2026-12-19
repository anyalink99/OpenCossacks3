## What's New in v0.5.1

### Sound Like the Original Game
Many players noticed that sounds in OpenCossacks3 had sharp, whistling highs that the original game does not have. You could hear it, for example, when selecting a European house or an artillery depot.

The original game mixes sound at a lower quality setting (22 kHz), so the highest tones in the sound files were never heard there. OpenCossacks3 played them at full quality, which made them stand out. OpenCossacks3 now mixes sound at 22 kHz too, so it sounds like the original, only a little cleaner.

### Play the Original and OpenCossacks3 Side by Side
OpenCossacks3 is now installed as its own program, `OpenCossacks3.exe`, next to the game. The original game is always kept, and you can play either one.

- **Your choice for the Play button:** in OpenCossacks3Updater, choose what **Play** in Steam and GOG starts: OpenCossacks3 or the original game. You can change it at any time.
- **Start either game from the updater:** once installed, the updater has buttons to start OpenCossacks3 or the original right away.
- **Desktop shortcut:** tick the box to get an OpenCossacks3 shortcut on your desktop.
- **Remembers your install:** started from anywhere, the updater opens the game directory you installed to, shows the installed version, and offers **Apply** (to save your choices) or **Update to** a newer version.
- **Clean uninstall:** **Uninstall OpenCossacks3** puts the original game back in place and removes OpenCossacks3, its settings file and the shortcut.

If you update from inside the game, everything stays as it was in v0.5.0: **Play** keeps starting OpenCossacks3. To use the new choices, run `OpenCossacks3Updater.exe` once, either from the game's `win64` folder or downloaded from this release.

### Steam Features for More Players
Steam matchmaking, the overlay and Workshop need Valve's `steam_api64.dll`. If none of your other Steam games has it, the updater now downloads Valve's official copy and checks that it is genuine before installing it.

### Clearer Error Messages
If a script, the engine or the game itself fails, OpenCossacks3 now shows the error in the game and saves logs and crash information. Send them along when you report a problem, so it can be fixed faster.
