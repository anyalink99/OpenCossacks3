# OpenCossacks3 Win64 v0.2.0

Second public prebuilt release of **OpenCossacks3 Win64** (`cossacks64.exe`), compiled natively for 64-bit Windows (`x86_64-win64`) with Free Pascal 3.2.2 (`-O3`, AVX/SSE64) and Lazarus 3.8 LCL alongside full Win32 Delphi 7.1 (`12/12 PE`) build parity.

A legally owned Steam or GOG installation of *Cossacks 3* is required. No copyrighted game assets or proprietary Valve binaries are included in the release archive.

---

## What's New in v0.2.0

### GPU Skinned Unit Instancing & Large-Battle Rendering
- **Animated GPU Skinned Instancing (`XGPUInstancer`, `XLightShader`):** Collapses thousands of animated soldiers into a handful of `glDrawElementsInstanced` draw calls per model and nation using a per-frame `GL_RGBA32F` 3x4 affine Bone Pose Texture Atlas (`GL_TEXTURE6`) and 64-byte interleaved static skinned VBOs across both main and shadow passes, preserving the unmodified original fragment shader for identical lighting and colors.
- **Automatic 4-Tier Geometric Skinned LOD (`XLODActor`):** Generates bone-preserving, UV-seam-aware simplified index buffers driven by 1080p-normalized screen size, cutting far-zoom triangle counts while keeping close/mid RTS zoom at 100% LOD0 detail.
- **Multithreaded Instance Assembly & Culling (`XSpacePartition`):** Parallelizes `DoRenderMatPool` skinned prep and sector frustum + FoW culling across `TFrameWorkerPool`, adds a 256-slot L1 pose cache, eliminates GUI/FOW/Shadow OpenGL state stalls (`glGetFloatv`, `glGetIntegerv`), and batches `TXHighlightRender` onto `glDrawArrays`.
- **Fast Minimap (`XMiniMap`):** Adds a generation-stamped 2D pixel deduplication grid for overlapping unit dots, `glDrawArrays` frustum rendering, and removes per-frame `glGetFloatv` stalls.

### High-Unit-Count Simulation, Pathfinding & Native JIT64
- **5-Module Zero-Helper Script JIT64 (`XScriptJIT64`):** Adds direct native x86-64 `FastEntry` cross-module `opCallExternal` dispatch, direct 0..4-arg native host calls with Win64 SEH unwind tables and same-VM re-entrancy isolation, SSE2 large-frame zeroing, `opCallHost + opStoreLocal` fusion, and real `dsCompiler.pas` struct-path peepholes (40/40 self-tests pass; accelerates both singleplayer and vanilla multiplayer).
- **Lock-Free Handle Table (`XScriptHandleTable`):** TEB owner-thread fast path with automatic SRWLock promotion and thread-local MRU handle caches across `XDScriptGameObject`, `XDScriptPlayer`, and `XDScriptMisc`.
- **Deterministic Multithreaded `simpool` (`XPlayer`, `XGameObject`):** 3-phase parallel processing of isolated stationary movement and thread-safe looping animations across `TFrameWorkerPool`, plus bit-exact hot-loop optimizations in `XTrackPoint` and `XGroup`.
- **Adaptive Render-Sim Decoupling (`OSWCadencer`, `OSWScene`):** Keeps camera movement, cursor, UI, and OpenGL rendering unlocked while heavy multi-thousand-unit simulation ticks run at native 30/60 Hz (automatically locked to strict 1:1 step in multiplayer and replays).
- **Pathfinding & Spatial Queries (`XPath`, `XSpatialGridFast`):** Adds runaway contour-walk loop guards (`pathwalk`), wave-frontier BFS `GetNearestCell`, `ProcessNeighborFast` early rejection, and per-cell bitmask `kindb` spatial pruning.

### Faster Match Entry ("Please Wait") & In-RAM I/O
- **Win64 Resident Assets (`XProject`, `XHeightField`, `XTopology`):** Keeps loaded textures, 3D actor models, imposters, and OpenAL sounds in RAM/VRAM between matches (flushed cleanly on mod reload), parallelizes terrain sector generation, and replaces `O(R^3)` topology scans with linear BFS.
- **Parser, List & Pure-RAM File Existence Acceleration (`OSWSerializer`, `OSWPersistentClasses`, `OSWApplicationFileIO`):** Adds lazy case-insensitive FNV-1a `parseridx` indexing, `listfast` 4x-unrolled `IndexOf` and geometric list growth, a thread-safe pure-RAM `FileExists` cache with automatic write/delete/reload invalidation (zero disk caches), and `progfast` loading pump cleanup.

### Native Settings UI, Live Mod Hot-Reload & Script-Mod Architecture
- **Native Engine & Mods Settings Tabs (`oc3_mods/oc3_core_ui`):** Built as a genuine additive DWS script mod on top of `OC3_*` engine natives (`XDScriptOC3` + `XScriptModHooks`), cleanly composing with vanilla *Cossacks 3*, *Renaissance*, *Reinforced*, and Steam Workshop mods across all 11 official languages.
- **16 Live-Toggleable Built-in Engine Mods (`XBuiltinMods`, `XPortSettings`):** Scrollable built-in mods list in Settings -> **Mods** with explicit `MP Safe` / `SP Only` tags so every major optimization (`GPU Skinned Instancing`, `Auto Skinned LOD`, `MT Instance Prep`, `MT Sim Pool`, `Render-Sim Decoupling`, `Idle Movement Fast-Path`, `Fast Parser & I/O`, `Fast Minimap`, `Fast Path & Spatial`, `Script Perf Hooks`, `Fast Shadows`, `Resident Assets`, `Replay Scrubber`, `FPS HUD`, `Fast Unit Response`, `Extended Zoom`) can be toggled live.
- **Dedicated `oc3_perf_scripts` Script Mod (`oc3_mods/oc3_perf_scripts`):** Moves script-level singleplayer optimizations (idle `nothing.inc` tick staggering and paired `ShowUnitControl` refresh throttling) cleanly out of Pascal engine code into an optional toggleable script mod.
- **Clean-Slate Live Mod Hot-Reload (`XLiveModSwitcher`, `WinMain`):** Switch local and Steam Workshop mods in-game with live `[1/7]..[7/7]` progress, conflict detection, and full GUI/singleton cleanup without restarting the process.
- **Built-in Profiling (`F11` & `Ctrl+F11`):** Press `F11` for a live per-stage frame-time breakdown (`Cull`, `Shdw`, `Main`, `Terr`, `Post`, `FOW`, `UI`, `Hud`, `Sim`, `Pres`, draw calls, triangles) or `Ctrl+F11` for an on-demand 1.5 s per-DWS-script and animation audit report saved to `logs/oc3_perf_report.txt` and `.json` (zero background disk writes).

---

## Package Contents (`OpenCossacks3-Win64-v0.2.0.zip`)

- `cossacks64.exe` (PE32+ AMD64 engine binary)
- `win64/OpenAL32.dll`, `win64/ogg.dll`, `win64/vorbis.dll`, `win64/vorbisfile.dll`, `win64/alsoft.ini`
- `win64/oc3_mods/oc3_core_ui/` and `win64/oc3_mods/oc3_perf_scripts/` (bundled native `.oc3hook` script mods)
- `win64/install_steam.ps1`
- `INSTALL_TO_STEAM.bat` and `RESTORE_STEAM_ORIGINAL.bat` (zero-Python Windows PowerShell launchers)
- `README.txt` and `LICENSE`

Verify archive integrity against `OpenCossacks3-Win64-v0.2.0.zip.sha256` on the release page.

---

## Installation (Steam, No Python Required)

1. Close *Cossacks 3* if it is currently running.
2. Extract **`OpenCossacks3-Win64-v0.2.0.zip`** to any temporary folder.
3. Double-click **`INSTALL_TO_STEAM.bat`**.
   - Automatically locates your Steam *Cossacks 3* folder (or pass `-SteamDir "C:\path\to\Cossacks 3"` if needed).
   - Backs up your original 32-bit `cossacks.exe` to `cossacks.exe.steam_backup`.
   - Copies `cossacks64.exe` to `cossacks.exe` and stages the 64-bit audio DLLs and `oc3_mods/` into `win64\`.
   - Leaves original 32-bit DLLs, `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/`, and `mods/` untouched.
   - Automatically copies Valve's 64-bit `steam_api64.dll` from another 64-bit game in your local Steam library into `win64\` if found.
4. Launch *Cossacks 3* from Steam using the normal **Play** button.

---

## Rollback to Original Steam Executable

Double-click **`RESTORE_STEAM_ORIGINAL.bat`** from the extracted release folder to restore `cossacks.exe` from `cossacks.exe.steam_backup`. You may optionally delete the `win64\` subfolder afterward. Alternatively, run **Verify integrity of game files** in Steam.

---

## Building from Source

Requires Windows x64, Python 3.10+, Git, and local Lazarus 3.8 + Free Pascal 3.2.2 (`x86_64-win64`) in `.local/fpc64` (see [`docs/BUILDING.md`](BUILDING.md)):

```powershell
# Compile Win64 engine (-O3)
python tools/build_win64.py src/engine.dpr --opt 3

# Optional: verify Win32 Delphi 7.1 build parity (12/12 PE checks)
python tools/build_standalone.py --verify-pe

# Package the release ZIP and SHA-256 checksum
python tools/package_release.py --version v0.2.0
```
