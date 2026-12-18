## What's New in v0.5.0

### OpenCossacks3Updater: One-Click Install
A new Windows app, `OpenCossacks3Updater.exe`, installs and updates OpenCossacks3. Download it from this release, run it and click **Install**.

- Finds your Steam or GOG copy of *Cossacks 3* automatically, or lets you choose the game directory.
- Downloads the latest release from GitHub, checks its SHA-256 and installs it. The original `cossacks.exe` is backed up, and **Restore original** puts it back.
- Run it again to update. It shows when a newer version is available.
- English, Russian, Ukrainian, Polish and French, picked from the Windows language.

The ZIP is still available for manual installation, and `INSTALL_TO_STEAM.bat` keeps working.

### Updates from the Game
The updater keeps a copy of itself in the game's `win64` directory. When the game finds a new release, it hands the update over to the updater, which downloads it, installs it once the game has closed and starts the game again.
