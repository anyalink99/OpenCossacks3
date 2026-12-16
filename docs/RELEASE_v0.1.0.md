# OpenCossacks3 Win64 v0.1.0

First public prebuilt release of **OpenCossacks3 Win64** (`cossacks64.exe`), a native 64-bit Windows (`x86_64-win64`) Object Pascal build of the *Cossacks 3* engine compiled with Free Pascal 3.2.2 (`-O3`, SSE2) and Lazarus 3.8 LCL.

A legally owned Steam or GOG installation of *Cossacks 3* is required. No copyrighted game assets or proprietary Valve binaries are included in the release archive.

---

## Highlights

- **Native 64-bit Windows engine (`cossacks64.exe`):** Removes the 32-bit 2 GB memory ceiling, adds DXGI 64-bit VRAM detection (> 4 GB GPUs), ports 230+ legacy 32-bit inline `asm` blocks to pure Pascal, and adds MiniDump crash diagnostics (`XCrashGuard`).
- **Modernized OpenGL rendering:** GLSL hardware instancing for trees, rocks/props, and buildings (95-99% fewer draw calls), static terrain GPU VBOs replacing OpenGL 1.1 display lists, 1024-slot actor skinning cache, LUT-based Fog of War (~1% CPU vs 18-45% stock), and removal of legacy 15 ms cadencer sleeps.
- **Native x86-64 Script JIT & Bytecode VM:** `XScriptJIT64` (enabled by default) compiles all 65 script opcodes to native x64 code (up to 41x faster than interpretation), backed by a 64-bit bytecode VM and generational handle table.
- **Faster deterministic map generation & pathfinding:** Up to 60x faster deterministic map generation (real-map `InitMap` in ~1.36 s) with zero disk caches, binary-heap A*, a deterministic multithreaded JPS/A* worker pool, and `< 0.05 ms` event-driven unit path wakeups.
- **In-RAM replay scrubbing & HUD:** Instant `-30s`/`-10s` rewind, click-to-seek, `0.25x..32x` speeds, and single-tick stepping using compressed RAM snapshots (no disk cache writes), plus a DPI-scaled replay bar and zero-jitter FPS HUD.
- **Modern display, camera, and audio:** Unlocked 120/144/165/240/360+ Hz monitor refresh rates, `21:9`/`32:9` ultrawide aspect ratios, Per-Monitor v2 DPI awareness, Borderless Fullscreen, unlocked camera zoom, and native 64-bit OpenAL Soft + Ogg/Vorbis audio (`alsoft.ini`, 256 voices).
- **11-language in-game Port Settings panel:** Docks beside the native Settings dialog and toggles anywhere via `F10`; auto-detects all 11 official *Cossacks 3* locales (`en`, `ru`, `uk`, `de`, `fr`, `pl`, `es`, `it`, `cs`, `po`, `tu`) with English default.
- **Side-by-side Steam & Workshop support:** Dynamic 64-bit `win64\steam_api64.dll` loading (171 Steamworks/Workshop/Matchmaking/Overlay entry points) with offline fallback and reversible Steam installation.

---

## Package Contents (`OpenCossacks3-Win64-v0.1.0.zip`)

- `cossacks64.exe` (PE32+ AMD64 engine binary)
- `win64/OpenAL32.dll`, `win64/ogg.dll`, `win64/vorbis.dll`, `win64/vorbisfile.dll`, `win64/alsoft.ini`
- `win64/install_steam.ps1`
- `INSTALL_TO_STEAM.bat` and `RESTORE_STEAM_ORIGINAL.bat` (zero-Python Windows PowerShell launchers)
- `README.txt` and `LICENSE`

Verify archive integrity against `OpenCossacks3-Win64-v0.1.0.zip.sha256` on the release page.

---

## Installation (Steam, No Python Required)

1. Close *Cossacks 3* if it is currently running.
2. Extract **`OpenCossacks3-Win64-v0.1.0.zip`** to any temporary folder.
3. Double-click **`INSTALL_TO_STEAM.bat`**.
   - Automatically locates your Steam *Cossacks 3* folder (or pass `-SteamDir "C:\path\to\Cossacks 3"` if needed).
   - Backs up your original 32-bit `cossacks.exe` to `cossacks.exe.steam_backup`.
   - Copies `cossacks64.exe` to `cossacks.exe` and stages the 64-bit audio DLLs into `win64\`.
   - Leaves original 32-bit DLLs, `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/`, and `mods/` untouched.
   - Automatically copies Valve's 64-bit `steam_api64.dll` from another 64-bit game in your local Steam library into `win64\` if found.
4. Launch *Cossacks 3* from Steam using the normal **Play** button.

---

## Rollback to Original Steam Executable

Double-click **`RESTORE_STEAM_ORIGINAL.bat`** from the extracted release folder to restore `cossacks.exe` from `cossacks.exe.steam_backup`. You may optionally delete the `win64\` subfolder afterward. Alternatively, run **Verify integrity of game files** in Steam.

---

## Known Notes

- **Steam Overlay / Workshop / Online Auth:** Because proprietary Valve binaries are never bundled, `INSTALL_TO_STEAM.bat` looks for `steam_api64.dll` in your existing local Steam library. If no 64-bit Steam game is installed on your PC, singleplayer and local play run in offline mode; to enable Steamworks features, copy a legitimate 64-bit `steam_api64.dll` into `<Cossacks 3>\win64\`.
- **Windows SmartScreen:** Because `cossacks64.exe` is an unsigned open-source community binary, Windows Defender SmartScreen may show a warning on first run. You can inspect the source code and compile it yourself using the instructions below.
- **No disk caches:** All asset caching, map generation tables, and replay snapshots stay strictly in RAM/VRAM.
- **Reporting issues:** Open an issue on GitHub and attach the relevant log files from `log/` (and any `.dmp` crash dump if generated).

---

## Building from Source

Requires Windows x64, Python 3.10+, Git, and local Lazarus 3.8 + Free Pascal 3.2.2 (`x86_64-win64`) in `.local/fpc64` (see [`docs/BUILDING.md`](BUILDING.md)):

```powershell
# Compile Win64 engine
python tools/build_win64.py --clean

# Test in an isolated sandbox without modifying Steam
.\scripts\PLAY_COSSACKS64.bat

# Package the release ZIP and SHA-256 checksum
python tools/package_release.py --version v0.1.0
```
