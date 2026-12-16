<div align="center">

# OpenCossacks3

**Standalone Open-Source Win32 & Native 64-bit Windows Pascal Engine for *Cossacks 3***

[![Win64 Engine](https://img.shields.io/badge/Win64%20Port-x86__64--win64%20%7C%20FPC%203.2.2%20%2B%20LCL-8957e5?style=flat-square)](docs/ARCHITECTURE.md)
[![Win32 Standalone](https://img.shields.io/badge/Win32%20Build-i386--win32%20%7C%20Delphi%207%20%7C%20~7s-1f6feb?style=flat-square)](docs/BUILDING.md)
[![Act 1 Foundation](https://img.shields.io/badge/Act%201%20Decompilation-100.000%25%20DRM--Free-2ea043?style=flat-square)](docs/ACT1_ARCHIVE.md)
[![Platform](https://img.shields.io/badge/Platform-Windows%20x64%20%2F%20x86-0078d4?style=flat-square)](#quick-start)
[![License](https://img.shields.io/badge/License-MIT%20(Extensions%20%26%20Tools)-d29922?style=flat-square)](LICENSE)

*A clean, editable, native 64-bit Windows Pascal RTS engine (`src/`) built on a 100.000% byte-exact decompilation of `cossacks.exe`.*

</div>

---

**OpenCossacks3** provides a standalone, open-source Object Pascal engine for ***Cossacks 3*** in [`src/`](src/) that compiles natively to both **64-bit Windows (`x86_64-win64`, Free Pascal 3.2.2 + Lazarus LCL)** and **32-bit Windows (`i386-win32`, Delphi 7)**.

Eliminating the legacy 32-bit **2 GB virtual-memory ceiling** and 2002 compiler lock-in, the native Win64 engine (`cossacks64.exe`) brings modern rendering, JIT-compiled scripting, fast deterministic map generation, multithreaded pathfinding, instant RAM replay scrubbing, 360+ Hz display support, an 11-language in-game settings panel, and reversible side-by-side Steam + Workshop integration—while preserving full compatibility with original *Cossacks 3* assets, savegames, replays, and multiplayer lockstep.

> **Full Technical Changelog:** See [`docs/MODIFICATIONS.md`](docs/MODIFICATIONS.md) for a detailed engineering catalog of all Act 2 engine upgrades and all 27 [`src/engine_ext/`](src/engine_ext/) modules.

---

## Key Engine Upgrades (`src/` & `src/engine_ext/`)

### Native 64-bit Windows Port & Standalone Dual-Target Builds
- **Native `x86_64-win64` Executable (`cossacks64.exe`):** Compiles and links [`src/engine.dpr`](src/engine.dpr) natively via **Free Pascal 3.2.2 (`-O3`, SSE2)** + **Lazarus 3.8 LCL** (`358+` units, `0` errors, PE32+ AMD64)—completely removing the 32-bit 2 GB RAM wall with zero Wine, Docker, or binary blobs.
- **230+ Legacy Inline `asm` Blocks Ported to Pure Pascal:** Every 32-bit x86 inline assembly routine across `OSWGeometry` (`144`), OSW framework (`43`), game simulation/script (`33`), and `TntUnicode` (`10`) has been ported to clean 64-bit Pascal.
- **Standalone `i386-win32` Build (`cossacks.exe`):** One-command Delphi 7.1 (`DCC32.EXE`) compilation in **~7 seconds** passing **11/11** automated PE integrity checks, including automatic VCL `BI_RGB` bitmap handling.
- **64-bit Platform Parity:** DXGI 64-bit VRAM detection (> 4 GB GPUs), byte-compatible savegame/script serialization, IEEE-754 SSE/FPU exception masking, single taskbar button, clean process exit, and [`XCrashGuard.pas`](src/engine_ext/XCrashGuard.pas) MiniDump diagnostics.

### Modern OpenGL Rendering & Live-Profiled Performance
- **GLSL GPU Hardware Instancing (`TXLightShader` & [`XGPUInstancer.pas`](src/engine_ext/XGPUInstancer.pas)):** Auto-generates instanced vertex shaders (`glDrawElementsInstanced` + `glVertexAttribDivisor`) directly inside `TXLightShader` while preserving original fragment shaders. Trees, rocks/props, and buildings (batched by nation color with flags/smoke intact) render via hardware instancing (**95–99% fewer draw calls**), paired with a 4-slot streaming VBO ring buffer.
- **Static Terrain VBOs ([`XHeightField.pas`](src/game/XHeightField.pas)):** Replaces legacy OpenGL 1.1 display lists (`glNewList`/`glCallList`) with native GPU vertex buffers (`DetailVBO` / `DepthVBO`) and cached terrain height bounds.
- **Frame-Loop, Skinning & Fog-of-War Overhaul:** Eliminates the 15 ms cadencer sleep and per-frame `wglMakeCurrent(0, 0)` / `GL_EXTENSIONS` churn (~17% CPU saved); flat-array + `65×65` distance LUT + `3×3` sliding-window Fog of War drops FoW CPU cost from **18–45% down to ~1%**; adds a 1024-slot actor skinning cache, batched minimap `glDrawArrays`, and OpenGL state/uniform caching.

### 64-bit Native x86-64 Script JIT & Bytecode VM
- **Native x86-64 Script JIT ([`XScriptJIT64.pas`](src/engine_ext/XScriptJIT64.pas)):** Enabled by default on Win64. Compiles all **65** script opcodes to native Microsoft x64 machine code with **20** peephole superinstructions, **17** inline SSE2/x64 math intrinsics, **15** fast host dispatchers, raw-local static analysis, and direct JIT-to-JIT calls—achieving **up to 41×** speedup over interpretation and cutting real-map `InitMap` time down to **1.36 s**.
- **Portable Bytecode VM, x64 FFI & Handle Table ([`XScriptBytecodeVM.pas`](src/engine_ext/XScriptBytecodeVM.pas), [`XScriptWin64FFI.pas`](src/engine_ext/XScriptWin64FFI.pas), [`XScriptHandleTable.pas`](src/engine_ext/XScriptHandleTable.pas)):** `173.9M` opcodes/sec 64-bit VM with native string opcodes and a 256 KB bump arena, a Microsoft x64 ABI trampoline covering all **4,854** `XDScript*` callbacks, and a `12 ns/op` generational 31-bit handle table bridging 64-bit object pointers safely into 32-bit game scripts.

### 60× Deterministic Map Generation & Multithreaded Pathfinding
- **60× Faster Deterministic Map Generation (Zero Disk Caches):** Batch collision-rect updates (`~256×` faster map clearing), direct raw-bitmap pixel access (`gByteToUnitSingle` LUT), O(1) tile-block and FNV-1a pattern lookup, single-pass `pattern.lib` + lazy `.pattern` loading, and `38–75×` faster hashed serializer/PAK lookups—100% deterministic with no disk caches.
- **Multithreaded JPS/A\* Pathfinding & Instant Unit Response ([`XPathfindMT.pas`](src/engine_ext/XPathfindMT.pas), `XPath.pas`, `XCollisionMask.pas`):** Binary-heap A\* (**50–200× faster**), multithreaded JPS/A\* worker pool (**19.58×** speedup, `7,747 paths/s`, bit-identical Win32 == Win64 determinism), and Win32 event-driven path wakeups (`< 0.05 ms`, removing legacy `Sleep(300)` stalls) while preserving strict multiplayer/replay lockstep.

### Replays, Display, Audio & In-Game Settings
- **Zero-Stutter Bit-Exact RAM Replay Scrubbing & 1440p/4K Overlay ([`XReplayScrubber.pas`](src/engine_ext/XReplayScrubber.pas), [`XReplayLiveOverlay.pas`](src/engine_ext/XReplayLiveOverlay.pas)):** Instant `-10s/-30s` rewind, click-to-seek, `0.25×..32×` playback speeds, and ±1 single-tick stepping using compressed in-RAM snapshots that restore script state and UID tables bit-for-bit, paired with a DPI-scaled 1440p/4K *Cossacks 3* parchment-and-oak replay bar and zero-jitter FPS HUD.
- **Unlocked 360 Hz+ Refresh Rate, Borderless Fullscreen & Camera ([`XDisplayModern.pas`](src/engine_ext/XDisplayModern.pas), [`XCameraModern.pas`](src/engine_ext/XCameraModern.pas)):** Removes the legacy 85 Hz cap (`Word` refresh rate enumeration for **120 / 144 / 165 / 240 / 360+ Hz** monitors), adds **`21:9` / `32:9`** ultrawide ratios, Per-Monitor v2 DPI awareness, instant Alt-Tab **Borderless Fullscreen**, and unlocked smooth camera zoom with synchronized far-clip and fog scaling.
- **11-Language In-Game Win64 Settings Panel ([`XNativeSettingsInjector.pas`](src/engine_ext/XNativeSettingsInjector.pas), [`XPortSettings.pas`](src/engine_ext/XPortSettings.pas)):** Authentic *Cossacks 3* aged-parchment side panel docked inside the native Settings screen (or toggled anywhere with `F10`) localized in **11 languages**, controlling Borderless Fullscreen, VSync, FPS HUD/limit, Fast Unit Response, Replay Scrubbing, and JIT64 live.
- **Bit-Accurate 64-bit OpenAL Soft Audio & Asset Cache:** Native 64-bit `OpenAL32.dll` + `ogg`/`vorbis` with clean panpot stereo (`alsoft.ini`, output limiter, 256 voices) and a thread-safe 64-bit LRU RAM VFS cache ([`XAssetCache.pas`](src/engine_ext/XAssetCache.pas)).

### Steam Side-by-Side Integration & Workshop Support
- **Reversible Steam Integration ([`INSTALL_TO_STEAM.bat`](INSTALL_TO_STEAM.bat) / [`RESTORE_STEAM_ORIGINAL.bat`](RESTORE_STEAM_ORIGINAL.bat)):** Backs up the original Steam `cossacks.exe` to `cossacks.exe.steam_backup`, stages all 64-bit runtime DLLs—including `win64\steam_api64.dll`—inside an isolated `win64\` directory (leaving 32-bit DLLs, `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/`, and `mods/` untouched), and launches directly via Steam's **Play** button.
- **Full 64-bit Steamworks & Workshop APIs ([`XSteamStub64.pas`](src/compat/XSteamStub64.pas)):** Dynamically loads `win64\steam_api64.dll` (AppID `333420`) with all **171** Steamworks/SteamUGC/Matchmaking/Overlay entry points bound and transparent offline fallback when Steam is absent.

---

## Quick Start

### Prerequisites
- **Windows x64**
- **Python 3.10+** and **Git**
- **A legally owned copy of *Cossacks 3*** (Steam or GOG) to run the compiled engine against original game assets (not required to compile).
- **For Win64 builds:** Local **Lazarus 3.8 + Free Pascal 3.2.2 (`x86_64-win64`)** installed into `.local/fpc64` (see [`docs/BUILDING.md`](docs/BUILDING.md) or [`CONTRIBUTING.md`](CONTRIBUTING.md) for the 1-minute setup).

### 1. Build Win64 (or Win32 Standalone)
```powershell
# Native 64-bit Windows build (FPC 3.2.2 + Lazarus LCL -> .local/build_win64/exe/cossacks64.exe)
python tools/build_win64.py --clean

# Optional: Standalone 32-bit Windows build (Delphi 7.1 -> .local/build_win32/cossacks.exe, ~7s)
python tools/build_standalone.py --verify-pe
```

### 2. Play in Safe Isolated Sandbox
Zero copies of gigabytes of assets (uses read-only NTFS junctions) and **zero writes** to your Steam/GOG install or `Documents\cossacks`:
```powershell
# Double-click or run from terminal:
.\PLAY_COSSACKS64.bat          # Launch Win64 engine in isolated sandbox
.\CONFIG_COSSACKS64.bat        # Open Win64 engine configuration dialog
.\PLAY_COSSACKS32.bat          # Launch Win32 standalone build in isolated sandbox

# Or run the sandbox CLI directly (with smoke tests / custom --game-dir):
python tools/run_win64_sandbox.py --launch
python tools/run_win64_sandbox.py --smoke 4
```

### 3. Install Side-by-Side to Steam
Install your built `cossacks64.exe` into your Steam *Cossacks 3* library (keeps all original 32-bit tools and game data untouched, stages 64-bit DLLs in `win64\`, and saves a permanent `cossacks.exe.steam_backup`):
```powershell
.\INSTALL_TO_STEAM.bat
# Equivalent CLI (pass --game-dir if Steam is in a custom library):
python tools/install_steam_win64.py --install
```

### 4. Restore Original Steam Installation
Revert `cossacks.exe` from `cossacks.exe.steam_backup` and remove `win64\` cleanly in one click:
```powershell
.\RESTORE_STEAM_ORIGINAL.bat
# Equivalent CLI:
python tools/install_steam_win64.py --restore
```

### 5. Run Verification Suite & Benchmarks
```powershell
# Dual-target Win32 + Win64 engine and engine_ext verification suite
python tools/test_engine_suite.py --all --strict-win64-engine

# Live Win64 performance benchmarks across engine_ext modules
python tools/bench_engine.py --win64 --quick
```

---

## Repository Layout

| Directory / Files | Purpose |
| --- | --- |
| [`src/`](src/) | **Standalone *Cossacks 3* Object Pascal engine (Active Act 2 codebase)** — [`engine.dpr`](src/engine.dpr), `framework/` (116 OSW/GL/audio/math/script units), `game/` (191 simulation/AI/UI/terrain units), `engine_ext/` (27 modern Win64/Win32 engine extensions), `compat/` (12 FPC/LCL & Win64 Steamworks shims), `vendor/` (72 third-party units), and `resources/`. |
| [`docs/`](docs/) | Build guides ([`BUILDING.md`](docs/BUILDING.md)), architecture ([`ARCHITECTURE.md`](docs/ARCHITECTURE.md)), full Act 2 modification catalog ([`MODIFICATIONS.md`](docs/MODIFICATIONS.md)), feature specs ([`features/`](docs/features/)), sandbox testing ([`SANDBOX_TESTING.md`](docs/SANDBOX_TESTING.md)), and Act 1 archive overview ([`ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md)). |
| [`tools/`](tools/) | Build drivers ([`build_win64.py`](tools/build_win64.py), [`build_standalone.py`](tools/build_standalone.py)), isolated sandbox launchers ([`run_win64_sandbox.py`](tools/run_win64_sandbox.py), [`run_win32_sandbox.py`](tools/run_win32_sandbox.py)), Steam side-by-side installer ([`install_steam_win64.py`](tools/install_steam_win64.py)), runtime DLL fetcher, profiler, test suite, and Act 1 verification scripts. |
| [`archive/`](archive/) | Historical project records (`act1-history/` including [`PROGRESS.md`](archive/act1-history/PROGRESS.md) and [`PROJECT_LAYOUT.md`](archive/act1-history/PROJECT_LAYOUT.md)), pre-decompilation research (`pre-decomp-research/`), and legacy archived experiments. |
| [`decomp/`](decomp/) | Frozen Act 1 byte-exact decompilation proof base (`1,607` recovery layers, `12` conflict-free `data-layers`, reference Delphi 7 headers, and interactive semantic EXE coverage map). |
| [`recovery/`](recovery/) | Cryptographic Act 1 reference anchor ([`anchor.json`](recovery/anchor.json)) and inventory verification metadata. |
| `*.bat` (root) | One-click Windows launchers: [`PLAY_COSSACKS64.bat`](PLAY_COSSACKS64.bat), [`PLAY_COSSACKS32.bat`](PLAY_COSSACKS32.bat), [`CONFIG_COSSACKS64.bat`](CONFIG_COSSACKS64.bat), [`INSTALL_TO_STEAM.bat`](INSTALL_TO_STEAM.bat), and [`RESTORE_STEAM_ORIGINAL.bat`](RESTORE_STEAM_ORIGINAL.bat). |

---

## Documentation Index

| Topic | Document |
| --- | --- |
| **Complete Act 2 Changelog & Reference** | [`docs/MODIFICATIONS.md`](docs/MODIFICATIONS.md) |
| **Building & Running (Win64 & Win32)** | [`docs/BUILDING.md`](docs/BUILDING.md) · [`docs/SANDBOX_TESTING.md`](docs/SANDBOX_TESTING.md) |
| **Engine & 64-bit Architecture** | [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) · [`docs/PERFORMANCE_AND_FEATURES.md`](docs/PERFORMANCE_AND_FEATURES.md) |
| **Win64 Technical Audits & Roadmaps** | [`docs/SCRIPT_VM_X64_AUDIT.md`](docs/SCRIPT_VM_X64_AUDIT.md) · [`docs/WIN64_SERIALIZATION_AUDIT.md`](docs/WIN64_SERIALIZATION_AUDIT.md) · [`docs/WIN64_RUNTIME_DLLS.md`](docs/WIN64_RUNTIME_DLLS.md) · [`docs/LCL_DFM_COMPAT.md`](docs/LCL_DFM_COMPAT.md) · [`docs/OPENGL_MODERNIZATION_PLAN.md`](docs/OPENGL_MODERNIZATION_PLAN.md) · [`docs/NETCODE_MODERNIZATION_PLAN.md`](docs/NETCODE_MODERNIZATION_PLAN.md) |
| **Contributing, Security & License** | [`CONTRIBUTING.md`](CONTRIBUTING.md) · [`SECURITY.md`](SECURITY.md) · [`LICENSE`](LICENSE) |

---

## Decompilation History (Act 1)

This engine stands on a completed, cryptographically verified **Act 1** reverse-engineering foundation that achieved **100.000000%** byte-exact ownership of the official DRM-free Windows executable:

- **Byte-Exact Coverage:** **`5,621,248 / 5,621,248` bytes (`100.000000%`, `0` bytes remaining)** across all PE headers, `CODE`, `DATA`, `.idata`, `.edata`, `.rdata`, `.reloc`, and `.rsrc` sections.
- **Proof Architecture:** `1,607` recovery layers + `12` conflict-free `data-layers` covering `27,784` verified functions (`3,813,214` bytes of proven Pascal/C code), verified end-to-end by `source-inventory-v13` in `< 1 s` and bit-for-bit rebuilt by `delta_exe_build` (`SHA-256: 1a88936e...`) in `~0.39 s`.
- **Frozen Archive:** Preserved in [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md), [`decomp/`](decomp/README.md), [`recovery/anchor.json`](recovery/anchor.json), and [`archive/act1-history/PROGRESS.md`](archive/act1-history/PROGRESS.md).

<details>
<summary>View Act 1 Coverage Map & Historical Progress Chart</summary>

[![Semantic EXE Coverage Map by category — darkened regions denote source-recovered bytes](decomp/experiments/semantic-coverage-map/preview.svg?v=eff8e39d1108)](decomp/experiments/semantic-coverage-map/README.md)

[![Daily source recovery progress history reaching 100.000%](docs/recovery-progress-history/progress.svg?v=2c5fc1120ce5)](docs/recovery-progress-history/README.md)

</details>

---

## Contributors

**OpenCossacks3** is built by open-source reverse-engineering and Pascal engine contributors—including **anyalink99**, **FG**, **Niotid**, and the broader Delphi / Free Pascal preservation, Ghidra, and *Cossacks 3* modding communities.

---

## Legal Notice

- **Source Code & Tooling Only — No Game Assets Included:** This repository contains **engine source code, build/test tooling, and reverse-engineering verification metadata only**. No copyrighted *Cossacks 3* game assets (textures, 3D models, audio, maps, campaigns, localization packs, proprietary `.pak` archives, or retail binaries) are distributed here. You must supply the game assets from your own legally licensed copy of *Cossacks 3* to run the compiled engine.
- **Trademarks:** *Cossacks 3* and related marks are trademarks of **GSC Game World**. This is an independent, non-commercial open-source preservation and engine-modernization project and is not affiliated with, sponsored by, or endorsed by GSC Game World.
- **License:** Newly authored Act 2 engine extensions (`src/engine_ext/`), tooling (`tools/`), and documentation are licensed under the **MIT License** — see [`LICENSE`](LICENSE) for full terms and scope notes.
