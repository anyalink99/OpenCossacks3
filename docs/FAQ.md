# Frequently Asked Questions (FAQ)

Direct answers to common questions about installing and playing **OpenCossacks3 Win64**.

---

## 1. Do I need a legitimate copy of *Cossacks 3*?

Yes. OpenCossacks3 distributes only the open-source engine executable (`cossacks64.exe`), open-source 64-bit audio libraries (`OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, `vorbisfile.dll`), and installer scripts. It does not contain any *Cossacks 3* game assets (textures, models, audio, scripts, maps, campaigns, DLCs, or localization files) and cannot run without a legally owned Steam or GOG installation of *Cossacks 3*.

---

## 2. Is multiplayer compatible with standard Steam players?

Yes, by design. OpenCossacks3 preserves the original game's fixed-width network packet formats, savegame/replay serialization, and deterministic simulation lockstep across Win32 and Win64. Multithreaded pathfinding and script execution (`XScriptJIT64`) are engineered to produce identical simulation results to the 32-bit executable.

Notes for online play:
- All players in a match must use the same game data and active mods, just like in vanilla *Cossacks 3*.
- Steam matchmaking and overlay require `win64\steam_api64.dll` (the updater and `INSTALL_TO_STEAM.bat` copy it from another 64-bit Steam game, or download Valve's copy of the Steamworks SDK 1.65 dll from NuGet and check its SHA-256). If `steam_api64.dll` is not present, singleplayer and local play still work in offline mode.
- If you encounter a multiplayer desync between Win64 and Win32 players, please report it on GitHub with the replay file and logs.

---

## 3. Do Steam Workshop mods and local mods work?

Yes. The side-by-side Steam installer does not touch `data/`, `dlcs/`, `mods/`, `editor.exe`, or `modman.exe`. Existing local mods in `mods/` and subscribed Steam Workshop mods load through the same virtual filesystem (`.script` overrides, `dmscript.global`, `dmscript.source`, `mod.ini`, and `.pak` archives) as the original executable.

Steam Workshop subscription sync relies on `win64\steam_api64.dll` being staged (done automatically by `INSTALL_TO_STEAM.bat` when available in your local Steam library). For mod authoring details, see [`docs/MODDING_GUIDE.md`](MODDING_GUIDE.md).

---

## 4. Is it safe for my Steam account?

Yes. OpenCossacks3 is a standalone engine executable built from open-source Object Pascal code.
- *Cossacks 3* does not use Valve Anti-Cheat (VAC).
- OpenCossacks3 does not ship or redistribute Valve binaries; it uses Valve's own `steam_api64.dll` from your local Steam installation through standard public Steamworks API calls (AppID `333420`).
- No game data archives, DLCs, or Steam client files are altered. OpenCossacks3 is installed as `OpenCossacks3.exe`; when you let **Play** start it, `cossacks.exe` becomes a copy of it and the original is kept as `cossacks_original.exe`.

---

## 5. How do I uninstall or roll back to the original Steam executable?

You have two equally clean ways to revert:

1. **One-click uninstall:** Run `OpenCossacks3Updater.exe` and click **Uninstall OpenCossacks3**, or double-click `RESTORE_STEAM_ORIGINAL.bat` from the release ZIP folder. Both put the original `cossacks.exe` back (from `cossacks_original.exe`, or from `cossacks.exe.steam_backup` of v0.5.0) and delete `OpenCossacks3.exe` and its desktop shortcut. (`scripts/RESTORE_STEAM_ORIGINAL.bat` in a git clone restores the developer install, which still replaces `cossacks.exe`.) You can also delete the `win64\` subfolder afterward if you no longer need it.
2. **Steam verification:** In Steam, right-click *Cossacks 3* -> **Properties** -> **Installed Files** -> **Verify integrity of game files**. Steam restores the stock `cossacks.exe`, so **Play** starts the original again; `OpenCossacks3.exe` and its shortcut are left in place. Run the updater to make **Play** start OpenCossacks3 again.

---

## 6. Why is the 64-bit build faster, and does it create disk caches?

The 64-bit build removes several bottlenecks in the 2016 32-bit executable:
- **64-bit memory space:** Removes the 2 GB virtual-memory ceiling and avoids memory fragmentation crashes in large late-game battles.
- **Native x86-64 Script JIT (`XScriptJIT64`):** Compiles game scripts to native x64 machine code (up to 41x faster than the legacy interpreter).
- **GPU hardware instancing & terrain VBOs:** Batches trees, props, and buildings with `glDrawElementsInstanced` (95-99% fewer draw calls) and replaces OpenGL 1.1 terrain display lists with static GPU vertex buffers.
- **Optimized Fog of War & frame loop:** Replaces per-frame context switching and 15 ms cadencer sleeps; lowers Fog-of-War CPU usage from 18-45% down to ~1%.
- **Deterministic map generation & multithreaded pathfinding:** Uses FNV-1a lookups, batched collision clears, binary-heap A*, and a deterministic JPS/A* worker pool.

**No disk caches are created.** Map generation, VFS asset caching (`XAssetCache`), and replay scrubbing snapshots (`XReplayScrubber`) operate entirely in RAM and VRAM. OpenCossacks3 does not write shader cache directories, precomputed map caches, or temporary replay dumps to disk.

---

## 7. How do I open the port settings or switch languages?

- **In-game:** Open the game's normal **Settings** menu and the **Win64 Port Settings** panel docks automatically beside it. You can also press **`F10`** anywhere in-game (menu or match) to toggle the panel directly.
- **Available live toggles:** Borderless Fullscreen, FPS HUD mode and corner, Fast Unit Response, automatic replay snapshots and interval, replay overlay bar, `XScriptJIT64`, VSync (Off/On/Adaptive), and FPS limit. Settings are saved in `cossacks64.ini`.
- **Pre-launch config (source builds):** Run `scripts/CONFIG_COSSACKS64.bat` (or pass `-config` to `cossacks64.exe`).
- **Languages:** The port UI and replay bar automatically detect the active *Cossacks 3* game language across all 11 official locales (`en`, `ru`, `uk`, `de`, `fr`, `pl`, `es`, `it`, `cs`, `po`, `tu`) and default to English if an unrecognized locale is configured. Switching the game's language in *Cossacks 3* updates the port panel automatically.
