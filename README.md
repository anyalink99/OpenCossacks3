<div align="center">

# OpenCossacks3

**Standalone Open-Source Win64 & Win32 Object Pascal Engine for *Cossacks 3***

[![Latest Release](https://img.shields.io/github/v/release/anyalink99/OpenCossacks3?style=flat-square&label=Release&color=2ea043)](https://github.com/anyalink99/OpenCossacks3/releases/latest)
[![Platform](https://img.shields.io/badge/Platform-Windows%20x64%20%2F%20x86-0078d4?style=flat-square)](#download--play)
[![Compilers](https://img.shields.io/badge/Compilers-FPC%203.2.2%20%2B%20Lazarus%20%7C%20Delphi%207-8957e5?style=flat-square)](docs/BUILDING.md)
[![Base Recovery](https://img.shields.io/badge/Base%20Recovery-100.000%25%20byte--exact-2ea043?style=flat-square)](docs/ACT1_ARCHIVE.md)
[![UI Locales](https://img.shields.io/badge/UI%20Locales-11%20languages-1f6feb?style=flat-square)](docs/FAQ.md)
[![License](https://img.shields.io/badge/License-MIT-d29922?style=flat-square)](LICENSE)

<br>

<a href="https://github.com/anyalink99/OpenCossacks3/releases/latest/download/OpenCossacks3Updater.exe"><img src="docs/images/download-banner.png" alt="Download OpenCossacks3 for Windows" width="760"></a>

**Download, run, click Install.** It finds your Steam or GOG copy of *Cossacks 3* by itself.

</div>

---

**OpenCossacks3** is a standalone Object Pascal engine port of *Cossacks 3* in [`src/`](src/) that compiles natively to 64-bit Windows (`x86_64-win64` via Free Pascal 3.2.2 + Lazarus LCL) and 32-bit Windows (`i386-win32` via Delphi 7.1). Built on a 100.000% byte-exact decompilation of the original executable, the 64-bit build (`cossacks64.exe`) removes the 32-bit 2 GB virtual-memory limit and modernizes rendering, scripting, map generation, pathfinding, display handling, audio, and replay playback while staying compatible with retail *Cossacks 3* assets, saves, replays, mods, and multiplayer lockstep.

---

## Download & Play

You need a legally owned Steam or GOG copy of *Cossacks 3* for the game assets. No Python installation or compiler is required to play a prebuilt release.

**Quick install:** download [`OpenCossacks3Updater.exe`](https://github.com/anyalink99/OpenCossacks3/releases/latest/download/OpenCossacks3Updater.exe), run it and click **Install**. It finds your Steam or GOG copy of *Cossacks 3*, downloads the latest release and installs OpenCossacks3 as `OpenCossacks3.exe`. You choose what **Play** in Steam and GOG starts: OpenCossacks3 (the original is then kept as `cossacks_original.exe`) or the original game; an optional **OpenCossacks3** desktop shortcut starts the port either way, and the updater starts both games. Run the updater again to update, to change that choice or to uninstall OpenCossacks3; the game also uses it to install future updates.

**Manual install from the ZIP:**

1. Download the **`OpenCossacks3-Win64-vX.Y.Z.zip`** archive from the [Latest GitHub Release](https://github.com/anyalink99/OpenCossacks3/releases/latest) (see [`docs/MODIFICATIONS.md`](docs/MODIFICATIONS.md) for the complete changelog).
2. Close *Cossacks 3* if it is running and extract the ZIP to a temporary folder.
3. Double-click **`INSTALL_TO_STEAM.bat`** inside the extracted folder.
   - Installs `cossacks64.exe` as `OpenCossacks3.exe`, makes **Play** in Steam start it (the original is kept as `cossacks_original.exe`; run `INSTALL_TO_STEAM.bat -Play original` from a command prompt to keep Steam on the original), creates an **OpenCossacks3** desktop shortcut and places 64-bit OpenAL/Ogg/Vorbis DLLs in an isolated `win64\` directory (the original 32-bit DLLs, `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/`, and `mods/` are left untouched).
   - Copies `steam_api64.dll` into `win64\` from your local Steam library if present; otherwise runs singleplayer cleanly in offline mode.
4. Start OpenCossacks3 with **Play** in Steam or from the desktop shortcut. Open the native **Settings** menu (**Video** -> **Quality -> Advanced**, **Engine**, and **Mods** tabs) to configure performance profiles, 5-tier 3D unit LOD, and Workshop mods, or press **`F11`** / **`Ctrl+F11`** for live frame-stage and script profiling. Future updates are detected automatically from the Main Menu banner.
5. To uninstall OpenCossacks3 at any time, run **`RESTORE_STEAM_ORIGINAL.bat`** from the release folder: it puts the original `cossacks.exe` back and deletes `OpenCossacks3.exe` and its shortcut.

Have questions about multiplayer, Workshop mods, Steam safety, or rollback? Read [`docs/FAQ.md`](docs/FAQ.md).

---

## Original Win32 vs OpenCossacks3 Win64

| Area | Original Win32 (`cossacks.exe`) | OpenCossacks3 Win64 (`cossacks64.exe`) |
| --- | --- | --- |
| **Memory ceiling** | 32-bit address space (2 GB / LAA limit); OOM crashes in late-game or modded matches | Native 64-bit PE32+ (`x86_64-win64`), full RAM access, DXGI 64-bit VRAM detection (> 4 GB GPUs) |
| **Rendering** | Fixed per-object draw calls, 15 ms cadencer sleep, high Fog-of-War CPU overhead (18-45%) | GLSL hardware instancing for trees/props/buildings (95-99% fewer draw calls), streaming VBO ring buffer, 1024-slot skinning cache, LUT Fog of War (~1% CPU) |
| **Terrain** | Legacy OpenGL 1.1 display lists (`glNewList` / `glCallList`) | Static GPU vertex buffers (`DetailVBO` / `DepthVBO`) with cached height bounds |
| **Script execution** | 32-bit DelphiScript interpreter | Native x86-64 Script JIT (`XScriptJIT64`, enabled by default, up to 41x faster) + 64-bit bytecode VM (`173.9M` ops/s) and generational handle table |
| **Map generation** | Legacy slow map clearing, per-pixel bitmap reads, linear PAK/pattern scans | Up to 60x faster deterministic map generation (real-map `InitMap` in ~1.36 s), batch collision clears, FNV-1a lookups, zero disk caches |
| **Pathfinding & input** | Single-threaded pathfinding with `Sleep(300)` stalls | Binary-heap A* (50-200x faster), multithreaded deterministic JPS/A* worker pool (19.58x speedup), event-driven wakeups (< 0.05 ms) preserving lockstep |
| **Replays** | Forward playback only; restart required to rewind | Instant RAM replay scrubbing (`-30s`/`-10s`, click-to-seek, `0.25x..32x`, single-tick step), bit-exact script/UID restore, zero disk caches |
| **Display & refresh rate** | Capped at 85 Hz; exclusive fullscreen Alt-Tab delays; limited aspect ratios | Unlocked 120/144/165/240/360+ Hz enumeration, `21:9`/`32:9` ultrawide, Per-Monitor v2 DPI, Borderless Fullscreen, unlocked camera zoom |
| **Audio** | 32-bit legacy OpenAL DLLs | Native 64-bit OpenAL Soft + Ogg/Vorbis (`win64\OpenAL32.dll`, panpot stereo, output limiter, 256 voices) |
| **Localization** | Native game UI in 11 languages | Port settings panel and replay HUD auto-detect all 11 official *Cossacks 3* locales (`en`, `ru`, `uk`, `de`, `fr`, `pl`, `es`, `it`, `cs`, `po`, `tu`), defaulting to English |
| **Steam & Workshop** | 32-bit `steam_api.dll` | Dynamic 64-bit `win64\steam_api64.dll` binding (171 Steamworks/Workshop/Matchmaking/Overlay entry points) with offline fallback and reversible side-by-side install |

---

## Developer Quick Start

### Prerequisites
- Windows x64, Python 3.10+, and Git
- Local Lazarus 4.8 + Free Pascal 3.2.2 (`x86_64-win64`) installed in `.local/fpc64` (see [`docs/BUILDING.md`](docs/BUILDING.md))
- A legally owned *Cossacks 3* installation for running the engine (not required to compile)

### Build, Sandbox Run, and Steam Install

```powershell
# 1. Build native 64-bit Windows executable (.local/build_win64/exe/cossacks64.exe)
python tools/build_win64.py --clean

# Optional: Build 32-bit standalone executable via Delphi 7.1 (.local/build_win32/cossacks.exe, ~7 s)
python tools/build_standalone.py --verify-pe

# 2. Launch in an isolated NTFS-junction sandbox (zero writes to Steam or Documents\cossacks)
.\scripts\PLAY_COSSACKS64.bat
.\scripts\CONFIG_COSSACKS64.bat
.\scripts\PLAY_COSSACKS32.bat

# 3. Install built Win64 engine side-by-side to Steam, or restore the original binary
.\scripts\INSTALL_TO_STEAM.bat
.\scripts\RESTORE_STEAM_ORIGINAL.bat

# 4. Run automated dual-target tests and Win64 benchmarks
python tools/test_engine_suite.py --all --strict-win64-engine
python tools/bench_engine.py --win64 --quick
```

---

## Repository Layout

| Directory | Contents |
| --- | --- |
| [`src/`](src/) | Active Object Pascal engine codebase: [`engine.dpr`](src/engine.dpr), `framework/` (116 OSW/OpenGL/audio/math/script units), `game/` (191 simulation/AI/UI/terrain units), `engine_ext/` (27 Win64/Win32 engine extensions), `compat/` (12 FPC/LCL and Win64 Steamworks shims), `vendor/` (72 third-party units), and `resources/`. |
| [`docs/`](docs/) | Player FAQ, release notes, build guide, engine architecture, modification catalog, sandbox testing guide, modding guide, feature specs, and Act 1 archive overview. |
| [`scripts/`](scripts/) | Repository Windows batch launchers: [`PLAY_COSSACKS64.bat`](scripts/PLAY_COSSACKS64.bat), [`PLAY_COSSACKS32.bat`](scripts/PLAY_COSSACKS32.bat), [`CONFIG_COSSACKS64.bat`](scripts/CONFIG_COSSACKS64.bat), [`INSTALL_TO_STEAM.bat`](scripts/INSTALL_TO_STEAM.bat), and [`RESTORE_STEAM_ORIGINAL.bat`](scripts/RESTORE_STEAM_ORIGINAL.bat). |
| [`tools/`](tools/) | Build drivers (`build_win64.py`, `build_standalone.py`), sandbox runners (`run_win64_sandbox.py`, `run_win32_sandbox.py`), Steam installer (`install_steam_win64.py`), release packager (`package_release.py`), runtime DLL fetcher, sampling profiler, test suite, and Act 1 verifiers. |
| [`archive/`](archive/) | Historical Act 1 records (`act1-history/` including [`PROGRESS.md`](archive/act1-history/PROGRESS.md) and [`COORDINATION_SUMMARY.md`](archive/act1-history/COORDINATION_SUMMARY.md)) and pre-decompilation research. |
| [`decomp/`](decomp/) | Frozen Act 1 byte-exact decompilation proof base (`1,607` recovery layers, `12` conflict-free `data-layers`, Delphi 7 reference headers, and semantic EXE coverage map). |
| [`recovery/`](recovery/) | Cryptographic Act 1 reference anchor ([`anchor.json`](recovery/anchor.json)) and inventory verification metadata. |

---

## Documentation Index

| Topic | Document |
| --- | --- |
| **Player FAQ** | [`docs/FAQ.md`](docs/FAQ.md) |
| **Latest Release Notes** | [GitHub Releases](https://github.com/anyalink99/OpenCossacks3/releases/latest) \| [`docs/RELEASE_v0.5.5.md`](docs/RELEASE_v0.5.5.md) \| [all `RELEASE_v*.md`](docs/) |
| **Building & Sandbox Testing** | [`docs/BUILDING.md`](docs/BUILDING.md) \| [`docs/SANDBOX_TESTING.md`](docs/SANDBOX_TESTING.md) |
| **Complete Engine Changelog** | [`docs/MODIFICATIONS.md`](docs/MODIFICATIONS.md) |
| **Engine & 64-bit Architecture** | [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) \| [`docs/PERFORMANCE_AND_FEATURES.md`](docs/PERFORMANCE_AND_FEATURES.md) |
| **Modding Guide** | [`docs/MODDING_GUIDE.md`](docs/MODDING_GUIDE.md) |
| **Act 1 Decompilation Archive** | [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md) |
| **Contributing, Security & License** | [`CONTRIBUTING.md`](CONTRIBUTING.md) \| [`SECURITY.md`](SECURITY.md) \| [`LICENSE`](LICENSE) \| [`NOTICE.md`](NOTICE.md) |

---

## Decompilation History (Act 1)

This engine builds on a completed Act 1 reverse-engineering effort that achieved **100.000000%** byte-exact ownership of the DRM-free Windows executable (`5,621,248 / 5,621,248` bytes across `CODE`, `DATA`, `.idata`, `.edata`, `.rdata`, `.reloc`, and `.rsrc`). The proof comprises `1,607` recovery layers and `12` conflict-free `data-layers` covering `27,784` verified functions, checked in under 1 second by `source-inventory-v13` and rebuilt bit-for-bit by `delta_exe_build`.

Historical records and verification scripts are archived in [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md), [`decomp/`](decomp/README.md), [`archive/act1-history/PROGRESS.md`](archive/act1-history/PROGRESS.md), and [`archive/act1-history/COORDINATION_SUMMARY.md`](archive/act1-history/COORDINATION_SUMMARY.md).

<details>
<summary>View Act 1 Recovery Progress Chart</summary>

[![Daily source recovery progress history reaching 100.000%](docs/recovery-progress-history/progress.svg?v=2c5fc1120ce5)](docs/recovery-progress-history/README.md)

</details>

---

## Legal Notice

- **Source code and tooling only:** This repository contains engine source code, build/test tooling, and reverse-engineering verification metadata. No copyrighted *Cossacks 3* game assets (textures, 3D models, audio, maps, campaigns, localization packs, `.pak` archives, or retail binaries) or Valve binaries are distributed here. You must supply game assets from your own legally owned copy of *Cossacks 3*.
- **Trademarks:** *Cossacks 3* and related marks are trademarks of **GSC Game World**. OpenCossacks3 is an independent, non-commercial open-source project and is not affiliated with, sponsored by, or endorsed by GSC Game World.
- **Attribution:** The `decomp/` reconstruction toolchain comes from [pakompom/SpaceRangersHD_decomp](https://github.com/pakompom/SpaceRangersHD_decomp) (MIT). The engine source tree in `src/game` and `src/framework` came from [pakompom/Cossacks3_decomp](https://github.com/pakompom/Cossacks3_decomp), which grants no license for its recovered sources. It is being replaced with sources rebuilt from this project's own Act 1 recovery. Details: [`NOTICE.md`](NOTICE.md).
- **License:** Newly authored Act 2 engine extensions (`src/engine_ext/`), tooling (`tools/`), and documentation are licensed under the **MIT License**. See [`LICENSE`](LICENSE) for full terms and scope.
