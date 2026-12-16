<div align="center">

# cossacks-deep

**Complete 100.000% Decompilation & Native 64-bit Windows Open-Source Engine for *Cossacks 3* (`cossacks.exe`)**

[![Act 1 Decompilation](https://img.shields.io/badge/Act%201%20Decompilation-100.000%25%20DRM--Free-2ea043?style=flat-square)](docs/ACT1_ARCHIVE.md)
[![Act 2 Win32 Build](https://img.shields.io/badge/Act%202%20Win32-Standalone%20~7s%20%7C%2011%2F11%20PE-1f6feb?style=flat-square)](docs/BUILDING.md)
[![Act 2 Win64 Port](https://img.shields.io/badge/Act%202%20Win64-cossacks64.exe%20LINKED%20%7C%20358%20Units%20%7C%20Live%20GL-8957e5?style=flat-square)](docs/ARCHITECTURE.md)
[![Inline ASM Ported](https://img.shields.io/badge/x86%20Inline%20ASM-220%2B%20Blocks%20%E2%86%92%20Pure%20Pascal-d29922?style=flat-square)](PROGRESS.md)
[![Platform](https://img.shields.io/badge/Platform-Windows%20x86%20%2F%20x64-0078d4?style=flat-square)](#quickstart-build-guide)

*From a byte-exact `5,621,248 / 5,621,248 B` reverse-engineered proof to a clean, standalone, modern 64-bit Pascal RTS engine.*

</div>

---

`cossacks-deep` is an open-source reverse-engineering and engine modernization project for **Cossacks 3** (`cossacks.exe`). Having achieved **100.000000%** source and data ownership over the official DRM-free Windows executable in **Act 1**, the project is now in **Act 2**: evolving the recovered Pascal codebase (`src/`) into a self-contained, fast-building, native **64-bit Windows (`x86_64-win64`)** engine free from the 2 GB memory wall and 2002 Delphi 7 lock-in—complete with native x86-64 Script JIT (`XScriptJIT64`), 360+ Hz / borderless display, instant unit response, bi-directional replay scrubbing, bit-accurate 64-bit OpenAL Soft audio, and modern modding / `c3ai` APIs.

> **Complete Act 2 Changelog & Technical Reference:** See [**`docs/MODIFICATIONS.md`**](docs/MODIFICATIONS.md) for a comprehensive, up-to-date catalog of **every** modification made to the original *Cossacks 3* engine (64-bit port & memory stability, x86-64 JIT & VM, 360+ Hz & input, instant unit responsiveness, live-profiled FPS optimizations, fast map/pattern loading, bit-accurate OpenAL Soft audio, replay scrubber & native Win64 Port Settings UI, tooling, and all 26 `src/engine_ext/` modules).

---

## The Two-Act Story

### Act 1 — Complete (`100.000000%` DRM-Free `cossacks.exe`)

Act 1 solved the binary completely and locked the entire proof chain into the repository:

| Metric | Verified Result |
| --- | --- |
| **DRM-Free Coverage** | **`5,621,248 / 5,621,248` bytes (`100.000000%`)** — **0 bytes remaining** across PE headers, `CODE`, `DATA`, `.idata`, `.edata`, `.rdata`, `.reloc`, and `.rsrc` |
| **Recovery Architecture** | **1,607 recovery layers** + **12 conflict-free `data-layers`** (`27,784` verified functions / `3,813,214` bytes of proven Pascal/C code + complete source-generated metadata, strings, RTTI/VMT, relocations, and resources) |
| **Inventory Verification** | `source-inventory-v13` verifies the entire executable end-to-end in **`< 1 s`** (`~0.50 s`) |
| **Poisoned-Opaque Replay** | `delta_exe_build` rebuilds and bit-for-bit proves the reference binary (`SHA-256: 1a88936e...`) from poisoned opaque inputs in **`< 0.5 s`** (`~0.39 s`) |
| **Anchor & Evidence** | Frozen in [`recovery/anchor.json`](recovery/anchor.json), [`decomp/`](decomp/README.md), and [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md) |

Explore the interactive [Semantic EXE Coverage Map](decomp/experiments/semantic-coverage-map/index.html) or inspect the historical progression below:

[![Semantic EXE Coverage Map by category — darkened regions denote source-recovered bytes](decomp/experiments/semantic-coverage-map/preview.svg?v=eff8e39d1108)](decomp/experiments/semantic-coverage-map/README.md)

[![Daily source recovery progress history reaching 100.000%](docs/recovery-progress-history/progress.svg?v=2c5fc1120ce5)](docs/recovery-progress-history/README.md)

---

### Act 2 — Active (Standalone Native Windows + 64-bit Open-Source Engine)

With Act 1 proven down to the final byte, Act 2 turns `src/` into a clean, editable, modern game engine across three pillars:

#### 1. Native 32-bit Windows Standalone Build (`tools/build_standalone.py`)
- **One-command native `DCC32.EXE` build** of clean [`src/engine.dpr`](src/engine.dpr) in **~7 seconds**.
- **Zero legacy scaffolding**: no Wine, no Docker, no Rust/`pasmatch` pipeline, and **no `opaque.bin`** binary blobs.
- **Verified output**: passes **11/11 automated PE integrity checks** (headers, machine flags, Large Address Aware, GUI subsystem, GPU high-performance exports `NvOptimusEnablement` / `AmdPowerXpressRequestHighPerformance`, sections, imports, resources) and **live Windows launch**.

#### 2. Native 64-bit Windows Port (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL) — **LINKED & LAUNCHING!**
Breaking free from the 32-bit **2 GB virtual address wall** and the **2002 Delphi 7 compiler**, [`tools/build_win64.py`](tools/build_win64.py) compiles and links the entire engine natively into a **PE32+ AMD64 `cossacks64.exe` (`358` units, `0` errors, `10.35 MiB`, `20/20` native Windows System32 DLL imports — zero SDL/Wine/Docker)** using a self-contained local Free Pascal `3.2.2` + Lazarus `3.8` LCL toolchain. On live 64-bit Windows launch, `cossacks64.exe` opens the native `Cossacks III` window and initializes a real 64-bit OpenGL context with zero crashes.

**All 230+ legacy inline 32-bit x86 `asm` blocks have been ported to portable pure 64-bit Pascal (verified `0` bare `CPUX86_64` `asm` regressions across `357` units):**

| Subsystem | 32-bit Inline `asm` Ported | Scope & Highlights |
| --- | :---: | --- |
| **OSWGeometry** | **144 / 144** | Vector, matrix, quaternion, frustum, and SIMD/x87 math rewritten in clean 64-bit Pascal |
| **OSW Framework** | **43 / 43** | `116/116` framework units compile cleanly to Win64 `.ppu` |
| **Game `X*` & Script** | **33 / 33** | Core simulation, unit/map subsystems, Forms/UI (`20/20`), Steam/Net/Script (`23/23`), Core (`148/148`) |
| **TntUnicode** | **10 / 10** | `20/20` Unicode units ported to native LCL UTF-8 adapters for 64-bit ABI |
| **Vendor & Platform Layer** | **64-bit Ready** | `SynEdit` (`17/17`), `DirectX9` (`33/33` x64 ABI checks), `OpenAL Soft` / `OggVorbis`, plus `12` [`src/compat/`](src/compat/) shims (`ScktComp`/WinSock2, Indy UDP, `JPEG`, `AppEvnts`, `PsAPI`, `TlHelp32`, `Consts`, `XLCLFormCompat` `14/14` `.dfm` streaming, `XSteamStub64`) |

#### 3. Modern Engine Upgrades (`src/engine_ext/` — 22/22 Dual-Target Win64 & Win32 PASS)
Modular, cleanly isolated engine extensions verified under **both** `ppcx64` (Win64) and `DCC32` (Win32) with live unit tests & benchmarks (`python tools/bench_engine.py --win64 --quick`, see [`docs/PERFORMANCE_AND_FEATURES.md`](docs/PERFORMANCE_AND_FEATURES.md) and [`docs/features/`](docs/features/)):

- **Bi-Directional Replay Scrubber & Pro Observer HUD** ([`XReplayScrubber.pas`](src/engine_ext/XReplayScrubber.pas), [`XReplayHudController.pas`](src/engine_ext/XReplayHudController.pas)) — Instant `-10s/-30s` rewind & click-to-seek across 30-minute replays (**`0.25–0.32 ms`** avg seek), `5.48×` LZ+RLE compressed keyframes with smart thinning, `0.25×..32×` speeds, single-tick ±1 stepping, and F1–F8 POV / economy / army observer tabs.
- **Instant Startup (`FastBoot`)** ([`XFastBoot.pas`](src/engine_ext/XFastBoot.pas) + wired `-fastboot`/`-nosplash` in `WinMain.pas`) — Persistent `'C3BC'` binary VFS/PAK index cache (`50,000` entries loaded in **`8.76 ms`**) + 8-thread parallel asset preloader (**`607.9 MiB/s`**, `5.72×` faster Win64 / `14.18×` Win32).
- **Universal Hardware Auto-Tuner & GPU/CPU Accelerators** ([`XHardwareScaler.pas`](src/engine_ext/XHardwareScaler.pas), [`XBatchRenderer.pas`](src/engine_ext/XBatchRenderer.pas), [`XFastFowTerrain.pas`](src/engine_ext/XFastFowTerrain.pas), [`XSpatialGridFast.pas`](src/engine_ext/XSpatialGridFast.pas)) — Auto-tunes Potato iGPUs to 4K 240Hz RTX with anti-flicker dynamic scaling; frustum-culled LOD GPU batching (**20,000 units in `0.791 ms/frame`**, `201×` draw-call reduction); SWAR `GL_R8` Fog-of-War (**`0.260 ms/frame`**) + `5.3 µs/chunk` terrain cache; O(1) flat spatial grid (**20,000 units rebuilt in `0.121 ms`**, `63.5×` faster targeting).
- **Unlimited Smooth Camera & Multi-Threaded Pathfinding** ([`XCameraModern.pas`](src/engine_ext/XCameraModern.pas), [`XPathfindMT.pas`](src/engine_ext/XPathfindMT.pas) — wired into `XCamera.pas` & `XPath.pas`) — Unlocked zoom altitude up to `8000`, ultrawide Hor+ FOV, and **`19.58×`** multi-core JPS/A* speedup (`7,747 paths/s`) with bit-identical Win32==Win64 determinism.
- **64-bit VFS Asset Cache, Crash Guard & Modern Display** ([`XAssetCache.pas`](src/engine_ext/XAssetCache.pas), [`XCrashGuard.pas`](src/engine_ext/XCrashGuard.pas), [`XDisplayModern.pas`](src/engine_ext/XDisplayModern.pas) — wired into `engine.dpr`, `WinMain.pas`, `OSWApplicationFileIO.pas`) — Up to `64 GiB` zero-copy RAM asset cache (`3.64M ops/s`), VEH + on-demand `dbghelp.dll` MiniDumps, Per-Monitor v2 DPI, instant Alt-Tab borderless fullscreen, and hybrid QPC frame pacer.
- **Native Modding, `c3ai` Bridge, Audio, Input, Profiler & Desync Inspector** ([`XModBridgeAPI.pas`](src/engine_ext/XModBridgeAPI.pas) + [`c3ai/bridge_client.py`](c3ai/bridge_client.py), [`XModManager.pas`](src/engine_ext/XModManager.pas), [`XAudioModern.pas`](src/engine_ext/XAudioModern.pas), [`XInputModern.pas`](src/engine_ext/XInputModern.pas), [`XPerfProfiler.pas`](src/engine_ext/XPerfProfiler.pas), [`XDesyncInspector.pas`](src/engine_ext/XDesyncInspector.pas), [`XEngineExtHub.pas`](src/engine_ext/XEngineExtHub.pas)) — 60Hz Named-Pipe JSON-RPC + C-ABI DLL plugins, 128–256 OpenAL Soft HRTF voices, QWER Grid & SC2 Steal-groups, `62 ns/pair` Perfetto JSON profiler, per-tick FNV64+CRC32 OOS attribution, and unified `EngineExt` hub (`0` bytes leaked under HeapTrc).
- **Win64 Script Runtime (Bytecode VM + Handle Table + x64 FFI)** ([`XScriptBytecodeVM.pas`](src/engine_ext/XScriptBytecodeVM.pas), [`XScriptHandleTable.pas`](src/engine_ext/XScriptHandleTable.pas), [`XScriptWin64FFI.pas`](src/engine_ext/XScriptWin64FFI.pas)) — **`173.92M` opcodes/sec** 57-opcode portable 64-bit VM, `12 ns/op` generational 31-bit handle table, and live-verified Microsoft x64 ABI trampoline covering all `4,854` `XDScript*` `stdcall` callbacks.

---

## Quickstart Build Guide

### Prerequisites
- **Windows x64**
- **Python 3.10+** and **Git**
- **To run the built executable**: your own legally licensed copy of *Cossacks 3* (for original game assets/data files; not needed to compile).

### 1. Win32 Standalone Build (~7 seconds)
Compiles [`src/engine.dpr`](src/engine.dpr) directly with `DCC32.EXE` and runs all 11 PE verification checks:

```powershell
python tools/build_standalone.py --verify-pe
```

- **Output binary**: `.local/build_win32/cossacks.exe` (all `.dcu` intermediates stay cleanly in `.local/build_win32/dcu`).
- Useful flags: `--map` (emit linker `.map`), `--json` (machine-readable build + PE report), `--incremental` (faster incremental rebuilds).

### 2. Win64 Native Build (FPC 3.2.2 + Lazarus 3.8 LCL)
Compiles [`src/engine.dpr`](src/engine.dpr) for `x86_64-win64` using the self-contained local toolchain under `.local/fpc64` (zero global `PATH` pollution):

```powershell
python tools/build_win64.py --clean
```

- **Output binary & logs**: `.local/build_win64/exe/` with structured compiler diagnostics in `.local/build_win64/diagnostics.json` and `.local/build_win64/build.log`.
- Useful flags: `--opt 2` (optimization level `0`–`3`), `--debug` (DWARF + line info), `--json` (JSON diagnostics), `--fpc-root <path>`.

### 3. Automated Test Suite, Benchmarks, Presets & Safe Sandbox Launch
```powershell
# Full Win32 + Win64 + 22 dual-target engine_ext verification
python tools/test_engine_suite.py --all --strict-win64-engine

# Live Win64 performance benchmarks across all 22 engine_ext modules
python tools/bench_engine.py --win64 --quick

# Configure cossacks.ini with 1-click hardware/playstyle preset (potato|balanced|ultra|esports|replay|c3ai)
python tools/configure_engine.py --preset balanced

# Launch cossacks64.exe safely against owned game assets (NTFS junction, zero Steam/Documents edits)
python tools/run_win64_sandbox.py --smoke 4
```

> For detailed toolchain setup, live game launch instructions, and troubleshooting, see [`docs/BUILDING.md`](docs/BUILDING.md) and [`docs/SANDBOX_TESTING.md`](docs/SANDBOX_TESTING.md).

---

## Repository Layout

```text
cossacks-deep/
├── src/                      # Clean standalone Pascal engine (Act 2 active codebase)
│   ├── engine.dpr            # Main executable entry point (Win32 DCC32 & Win64 FPC)
│   ├── framework/            # 119 OSW / rendering / audio / math / UI framework units
│   ├── game/                 # 191 core Cossacks 3 simulation, AI, script & gameplay units
│   ├── vendor/               # 72 third-party units (DirectX9, GLScene, SynEdit, TntUnicode, lNet, FastMM4, etc.)
│   ├── resources/            # Icons, version info, and compiled engine resources
│   ├── compat/               # 64-bit FPC/LCL compatibility shims (ScktComp/WinSock2, Indy UDP, JPEG, PsAPI, etc.)
│   └── engine_ext/           # Modern Act 2 upgrades (camera, MT pathfinding, modding/c3ai bridge, crash guard, high-DPI)
├── tools/                    # Build drivers (build_standalone.py, build_win64.py), PE verifiers & recovery scripts
├── docs/                     # Architecture, build guides, Act 1 archive, feature specs & progress history
│   ├── features/             # Design & implementation specs for Act 2 engine upgrades
│   └── recovery-progress-history/  # Daily Act 1 coverage metrics & SVG chart generator
├── decomp/                   # Frozen Act 1 byte-exact proof base (1,607 layers, 12 data-layers, reference D7 sources)
├── recovery/                 # Cryptographic Act 1 anchor (anchor.json) & verification metadata
├── c3ai/                     # Cossacks 3 AI agent platform (MCP server, deterministic executor, RL training)
└── decompiled/               # Reference Ghidra pseudocode dumps (read-only research reference)
```

---

## Documentation Index

| Topic | Document |
| --- | --- |
| **All Engine Modifications (Act 2 Changelog & Reference)** | [**`docs/MODIFICATIONS.md`**](docs/MODIFICATIONS.md) |
| **Live Progress & Milestones** | [`PROGRESS.md`](PROGRESS.md) |
| **Engine & 64-bit Architecture** | [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) |
| **Building & Running (Win32 & Win64)** | [`docs/BUILDING.md`](docs/BUILDING.md) |
| **Act 1 100.000% Proof Archive** | [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md) |
| **Performance & Features Showcase** | [`docs/PERFORMANCE_AND_FEATURES.md`](docs/PERFORMANCE_AND_FEATURES.md) · [`docs/features/`](docs/features/) |
| **Safe Win64 Sandbox Testing** | [`docs/SANDBOX_TESTING.md`](docs/SANDBOX_TESTING.md) |
| **Modding & `c3ai` SDK Guide** | [`docs/MODDING_GUIDE.md`](docs/MODDING_GUIDE.md) · [`c3ai/README_BRIDGE.md`](c3ai/README_BRIDGE.md) |
| **Win64 Deep Audits & Plans** | [`docs/WIN64_SERIALIZATION_AUDIT.md`](docs/WIN64_SERIALIZATION_AUDIT.md) · [`docs/SCRIPT_VM_X64_AUDIT.md`](docs/SCRIPT_VM_X64_AUDIT.md) · [`docs/OPENGL_MODERNIZATION_PLAN.md`](docs/OPENGL_MODERNIZATION_PLAN.md) · [`docs/NETCODE_MODERNIZATION_PLAN.md`](docs/NETCODE_MODERNIZATION_PLAN.md) · [`docs/LCL_DFM_COMPAT.md`](docs/LCL_DFM_COMPAT.md) · [`docs/WIN64_RUNTIME_DLLS.md`](docs/WIN64_RUNTIME_DLLS.md) |
| **Contributing & Security** | [`CONTRIBUTING.md`](CONTRIBUTING.md) · [`SECURITY.md`](SECURITY.md) |
| **AI Agent Platform (`c3ai`)** | [`c3ai/README.md`](c3ai/README.md) |
| **Repository Map & Conventions** | [`PROJECT_LAYOUT.md`](PROJECT_LAYOUT.md) · [`AGENTS.md`](AGENTS.md) |
| **Historical Recovery Log** | [`docs/RECOVERY_HISTORY.md`](docs/RECOVERY_HISTORY.md) · [`decomp/README.md`](decomp/README.md) |

---

## Contributors

`cossacks-deep` is built by open-source reverse-engineering and Pascal/engine contributors—including **anyalink99**, **FG**, **Niotid**, and the broader community around Delphi/Free Pascal preservation, Ghidra, and *Cossacks 3* modding.

---

## Legal & Assets Notice

- **Original Game Assets Required**: This repository contains **engine source code, build tooling, and reverse-engineering verification data only**. No copyrighted *Cossacks 3* game assets (textures, models, audio, maps, campaigns, localization, or proprietary data archives) are distributed here. You must supply the game assets from your own legally licensed copy of *Cossacks 3* to run the compiled engine.
- **Trademarks**: *Cossacks 3* is a trademark of GSC Game World. This is an independent, non-commercial open-source reverse-engineering, preservation, and engine-modernization project and is not affiliated with or endorsed by GSC Game World.
