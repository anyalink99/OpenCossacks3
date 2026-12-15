# Cossacks 3 — Act 2 64-bit Performance & Features Showcase

> **From a 2002 32-bit 2 GiB bottleneck to a native 64-bit Windows (`x86_64-win64`) RTS engine built to fly on everything from an integrated-graphics laptop to a 4K 240 Hz workstation.**

This guide is the flagship overview for **players, modders, tournament observers, and engine developers** exploring what makes the Act 2 native 64-bit engine (`cossacks64.exe`) dramatically faster, smoother, and more stable than legacy 32-bit `cossacks.exe` — backed by live verified benchmarks, hardware-tier presets, bi-directional replay scrubbing, and a complete `cossacks.ini` cheat-sheet.

---

## Table of Contents

1. [Why 64-bit Changes Everything](#1-why-64-bit-changes-everything)
2. [Instant Startup (`FastBoot`) & Safe Sandbox Launching](#2-instant-startup-fastboot--safe-sandbox-launching)
3. [Flies on Any Hardware (Potato Laptop → 4K 240 Hz RTX)](#3-flies-on-any-hardware-potato-laptop--4k-240-hz-rtx)
   - [Hardware-Tier Preset Matrix (`tools/configure_engine.py`)](#31-hardware-tier-preset-matrix-toolsconfigure_enginepy)
   - [Verified Benchmark & Test Scorecard](#32-verified-benchmark--test-scorecard)
   - [Rendering & Spatial Accelerators (`XBatchRenderer`, `XFastFowTerrain`, `XSpatialGridFast`)](#33-rendering--spatial-accelerators-xbatchrenderer-xfastfowterrain-xspatialgridfast)
4. [Bi-Directional Replay Scrubbing & Pro Observer Tools](#4-bi-directional-replay-scrubbing--pro-observer-tools)
5. [Complete `cossacks.ini` Cheat-Sheet & CLI Switches](#5-complete-cossacksini-cheat-sheet--cli-switches)
6. [Deep-Dive Documentation Index](#6-deep-dive-documentation-index)

---

## 1. Why 64-bit Changes Everything

Legacy `cossacks.exe` was compiled with Borland Delphi 7 (2002) as a 32-bit x86 binary. On modern Windows 10/11 systems with 16–64 GiB of RAM, 6–24 CPU cores, and 144–240 Hz displays, the 32-bit ceiling hurts every mega-battle. Act 2 compiles the entire **358-unit** Pascal codebase natively with **Free Pascal 3.2.2 (`x86_64-win64`) + Lazarus 3.8 LCL** into **`cossacks64.exe` (`10.35 MiB`, PE32+ `AMD64`, `0` errors)** — unlocking four foundational leaps:

| Dimension | Legacy 32-bit `cossacks.exe` (Delphi 7, 2002) | Act 2 64-bit `cossacks64.exe` (FPC 3.2.2 `x86_64-win64`) |
| --- | --- | --- |
| **Virtual Address Space** | **2 GiB** hard wall (3–4 GiB with LAA) — late-game 10k–30k unit matches hit OOM crashes & heap fragmentation | **128 TiB** Win64 address space + native 64-bit heap + `UInt64` telemetry (`XCrashGuard`) scaling cleanly past 16–64 GiB RAM |
| **Asset & `.pak` Streaming** | Repeated `.pak` seeks, per-read XOR decryption (`OSWPak.EncryptBuffer`), and ZIP re-decompression causing mid-battle stutters | **64-bit `XAssetCache`** zero-copy RAM cache (`1 GiB` default, up to `64 GiB`) serving hot textures/models/scripts at **`3.64M ops/s`** |
| **Math & Vector Pipeline** | 230+ legacy 32-bit x86/x87 inline `asm` blocks, 8 GPRs, x87 stack-register stalls | **100% ported (`230+` blocks, `144/144` in `OSWGeometry.pas`)** to portable 64-bit Pascal compiled to **native AMD64 SSE2** (`16` GPRs + `16` XMM registers, `0` bare `CPUX86_64` `asm` regressions) |
| **Pathfinding Engine** | Single-threaded `TPathDataThread` (`Sleep(300)` throttle, mutable `FPathGrid`, `O(N)` open list) | **Multi-threaded deterministic `XPathfindMT`** (`CPUCount - 1` workers, JPS + Binary-Heap A*) — **`19.58×` speedup**, bit-exact Win32 == Win64 |
| **Platform & Runtime Stack** | 32-bit retail DLLs, DEP `AlwaysOn` warnings, exclusive display resets | **`20/20` native Windows `System32` imports** (zero SDL, zero Wine, zero Docker), native `AMD64` OpenAL Soft + Ogg/Vorbis, offline/DRM-free `XSteamStub64` |
| **Script VM & 4,854 Callbacks** | Raw 32-bit `TObject` pointers cast to `Integer` + DEP-sensitive Win32 JIT thunks | **`XScriptHandleTable`** (`12 ns/op` 31-bit generational handles) + **`XScriptWin64FFI`** (`31/31` live Microsoft x64 ABI checks, zero dynamic JIT codegen, `.pdata` SEH unwind) |

### Key Pillars Under the Hood

1. **Zero 2 GiB OOM Crashes in 10k–30k Unit Mega-Battles**
   - `cossacks64.exe` runs in a native PE32+ `AMD64` address space with a 16 MiB stack (`{$MAXSTACKSIZE $1000000}`), dropping 32-bit `FastMM4` and Win32 DEP workarounds (`dsDep`/`XRegDep`) in favor of the native 64-bit heap and Windows x64 security model ([`src/engine.dpr`](../src/engine.dpr)).
   - [`XCrashGuard.pas`](../src/engine_ext/XCrashGuard.pas) is live-wired at startup in `src/engine.dpr` (first-chance Vectored Exception Handler + Unhandled Exception Filter, `RtlCaptureStackBackTrace` with module+RVA resolution, on-demand `dbghelp.dll` MiniDump generation, and `UInt64` memory-pressure callbacks that cooperate directly with `XAssetCache.TrimToBytes` before memory pressure ever becomes fatal).
2. **64-bit `XAssetCache` Eliminates `.pak` Disk Stutters**
   - On 64-bit systems with 16–64 GiB of RAM, [`XAssetCache.pas`](../src/engine_ext/XAssetCache.pas) caches decrypted `.pak` payloads, post-decompression ZIP streams, textures, `.osm`/`.3ds` models, and scripts in RAM using an `O(1)` FNV-1a open-chaining hash table and 4-tier intrusive LRU (`apLow`..`apCritical`) plus an auto-pinned tier for UI/cursors/fonts (`data\gui\*`, `data\cursors\*`, `data\fonts\*`).
   - Readers receive a **zero-copy, lock-free-while-reading** `TAssetCacheReadStream` backed by an atomically ref-counted `TAssetBuffer` — eliminating disk seeks, heap copies, and per-read `OSWPak.EncryptBuffer` XOR decryption during massive army spawns.
3. **Native AMD64 SSE2 Math (`OSWGeometry` 144/144 Ported)**
   - Every legacy 32-bit inline `asm` block across **357** audited units has been ported to clean 64-bit Pascal:
     - **`OSWGeometry.pas`:** **`144 / 144`** vector, matrix, quaternion, frustum, and plane routines rewritten cleanly so FPC 3.2.2 (`-O2`/`-O3`) emits native scalar SSE2 instructions (`movss`/`mulss`/`addss`/`sqrtss`) with zero x87 precision drift.
     - **OSW Framework:** **`43 / 43`** blocks ported (`116/116` framework units compile cleanly to Win64 `.ppu`).
     - **Game `X*` & Script:** **`33 / 33`** blocks ported; **TntUnicode:** **`10 / 10`** blocks ported to LCL UTF-8 adapters.
4. **100% Native Windows `System32` Imports (Zero SDL, Zero Wine, Zero Docker)**
   - `cossacks64.exe` imports strictly from **`20 / 20`** built-in 64-bit Windows `System32` DLLs (`opengl32.dll`, `kernel32.dll`, `user32.dll`, `gdi32.dll`, `ws2_32.dll`, etc.), routing OpenGL directly to your GPU vendor's 64-bit ICD (`nvoglv64.dll`, `atio6axx.dll`, `ig*icd64.dll`).
   - Exports `AmdPowerXpressRequestHighPerformance` and `NvOptimusEnablement` automatically so hybrid laptops always engage the discrete GPU.
   - Open-source 64-bit audio (`OpenAL Soft 1.25.2`, `libogg`, `libvorbis 1.3.7`) is staged and SHA-256 verified by [`tools/fetch_win64_runtime_dlls.py`](../tools/fetch_win64_runtime_dlls.py), while [`src/compat/XSteamStub64.pas`](../src/compat/XSteamStub64.pas) performs PE bitness pre-checks so legacy 32-bit `steam_api.dll`/`steamwrap.dll` never trigger `ERROR_BAD_EXE_FORMAT (193)`.

---

## 2. Instant Startup (`FastBoot`) & Safe Sandbox Launching

Nobody wants to stare at splash screens, legacy updater sleeps, and cold `.pak` directory rescans just to enter a skirmish or test a mod. Act 2 replaces Cossacks 3's slow startup chain with a multi-stage **`FastBoot`** pipeline:

```mermaid
flowchart LR
    Launch["cossacks64.exe -fastboot -borderless"]
    DpiCrash["EnableModernDpiAwareness + InstallCrashGuard (src/engine.dpr)"]
    SkipSplash["WinMain FastBoot: SkipHelloScreen + Skip 100ms Sleep + Bypass Intro Video"]
    WarmIdx["Persistent Binary VFS/PAK Index Cache (< 10 ms warm load)"]
    BgPreload["Parallel Background Asset Preload -> XAssetCache (GUI, Cursors, Fonts)"]
    Ready["Main Menu / Skirmish Ready (Zero Alt-Tab Context Teardown)"]

    Launch --> DpiCrash --> SkipSplash --> WarmIdx --> BgPreload --> Ready
```

### What `FastBoot` Does Step-by-Step

1. **Splash & Intro Bypass (Already Live-Wired in [`src/game/WinMain.pas`](../src/game/WinMain.pas))**
   - Launch with `-fastboot` or `-nosplash`, or set `[FastBoot] SkipHelloScreen=1` in `cossacks.ini`.
   - Immediately sets `FHideHelloScreen := True`, skips the 100 ms `update.bin` sleep stall (`WinMain.pas:557`), and sets `FVideoRunMarker := 1` (`WinMain.pas:634`), skipping `TXVideoPlayList` / DirectShow window setup entirely.
   - Pair with `-borderless` (or `[ModernDisplay] BorderlessFullscreen=1`) so the game opens straight into instant-Alt-Tab borderless fullscreen via [`XDisplayModern.pas`](../src/engine_ext/XDisplayModern.pas) with zero display-mode flicker.
2. **Persistent Binary File / `.pak` Index Cache (`< 10 ms` Warm Index)**
   - On a cold launch, enumerating loose files, DLC trees, and `.pak` central directories touches thousands of filesystem entries.
   - The persistent binary index cache serializes the resolved VFS/PAK table (normalized path hash, archive ID, byte offset, size, flags, and source `.pak` size+mtime fingerprint) to disk.
   - On subsequent launches, a single sequential read validates archive fingerprints and hydrates the entire lookup table in **`< 10 ms`**, automatically falling back to a full rebuild whenever any `.pak` archive or enabled mod manifest (`XModManager`) changes.
3. **Parallel Background Asset Preloading**
   - While the main window and OpenGL context initialize, background loader threads pre-warm pinned UI sheets, cursors, fonts, and common terrain/unit headers directly into `XAssetCache` (`AutoPinPatterns = data\gui\*,data\cursors\*,data\fonts\*,*.cur,*.fnt`).
   - First-click menu transitions, nation selection screens, and initial skirmish spawns read straight from zero-copy RAM views instead of stalling on disk I/O.
4. **One-Command Isolated Sandbox Launching (`tools/run_win64_sandbox.py`)**
   - Never overwrite your retail Steam or GOG `cossacks.exe` or risk mixing 32-bit DLLs into a 64-bit launch folder!
   - Use the isolated sandbox launcher (`tools/run_win64_sandbox.py`, or the manual PowerShell staging workflow in [`docs/WIN64_RUNTIME_DLLS.md`](WIN64_RUNTIME_DLLS.md)):
     - Creates a disposable `.local/run_win64/` directory.
     - Copies freshly compiled `cossacks64.exe` plus SHA-256 verified 64-bit `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, and `vorbisfile.dll`.
     - Links your owned game's `data/`, `mods/`, and `*.pak` files **read-only** via NTFS junctions/hardlinks (zero gigabytes duplicated, zero risk to your Steam install or savegames).
     - Applies your chosen preset `cossacks.ini` and launches `cossacks64.exe -fastboot -borderless`.

```powershell
# Example: stage verified Win64 runtime DLLs, apply a preset, and launch in an isolated sandbox
python tools/fetch_win64_runtime_dlls.py --out-dir .local/runtime_win64
python tools/configure_engine.py --preset balanced --out .local/run_win64/cossacks.ini
python tools/run_win64_sandbox.py --game-dir "C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3" --fastboot --borderless
```

---

## 3. Flies on Any Hardware (Potato Laptop → 4K 240 Hz RTX)

Act 2 scales gracefully across an enormous span of Windows PCs: a 4-core / 8 GiB integrated-graphics laptop gets butter-smooth 60 FPS with zero swap thrashing, while a 12-core / 32 GiB / 4K 240 Hz rig unleashes massive RAM asset caching, unlocked strategic camera zoom, 256-voice OpenAL Soft audio, and sub-millisecond frame pacing.

### 3.1 Hardware-Tier Preset Matrix (`tools/configure_engine.py`)

Use `tools/configure_engine.py --preset <tier>` to generate an optimized, locale-safe `cossacks.ini` for your exact machine or workflow:

| Setting / Subsystem | `potato` (Laptop / iGPU / 8 GiB) | `balanced` (Midrange 1080p–1440p / 16 GiB) | `ultra` (4K / 32+ GiB / High-End GPU) | `esports` (144–240 Hz Competitive) | `replay` (Casting / VOD Review) | `c3ai` (Bot Training / Automation) |
| --- | --- | --- | --- | --- | --- | --- |
| **Target Profile** | Low RAM & thermal headroom, stable 60 FPS | Best all-around default for modern PCs | Maximum visual fidelity, RAM cache & audio | Lowest input latency, QWER Grid, crisp 240 Hz | Bi-directional scrub, POV switching, OOS audit | Deterministic 60 Hz+ Named-Pipe AI bridge |
| **`[FastBoot]`** | `SkipHelloScreen=1`, index cache ON, 2 preload threads | `SkipHelloScreen=1`, index cache ON, 4 preload threads | `SkipHelloScreen=1`, index cache ON, auto threads | `SkipHelloScreen=1`, index cache ON, max speed | `SkipHelloScreen=1`, index cache ON | `SkipHelloScreen=1`, minimal splash/UI overhead |
| **`[AssetCache]` `MaxCacheMB`** | `512` MiB (gentle on 8 GiB laptops) | `2048` MiB (2 GiB) | `8192`–`16384` MiB (8–16 GiB) | `4096` MiB (4 GiB, zero battle stutter) | `4096` MiB (fast timeline jumps) | `2048` MiB (steady headless/windowed footprint) |
| **`[Performance]` `PathfindThreads`** | `2` (or `Max(1, Cores-2)`) | `0` (auto: `CPUCount - 1`) | `0` (auto: `CPUCount - 1`) | `0` (auto: `CPUCount - 1`) | `0` (auto: `CPUCount - 1`) | `0` (bit-exact across 1..N cores) |
| **`[Performance]` `PathfindAlgorithm`** | `JPS` | `JPS` | `JPS` | `JPS` | `JPS` | `JPS` |
| **`[ModernDisplay]` Mode & FPS Cap** | Borderless, `60` FPS (`TFramePacer`), PMv2 DPI | Borderless, `120` / `144` FPS, PMv2 DPI | Borderless, `144` / `240` FPS (or Adaptive VSync) | Borderless, `240` FPS (or `0` uncapped), CursorClip ON | Borderless, `60` / `120` FPS | Windowed / Borderless, `60` FPS (or uncapped fast-sim) |
| **`[ModernCamera]`** | `Enabled=1`, `MaxHeight=1400`, smooth pan | `Enabled=1`, `MaxHeight=1800`, ultrawide Hor+ | `Enabled=1`, `MaxHeight=3000`, `DepthOfView=3200` | `Enabled=1`, fast damping (`SmoothFactor=18`), `MaxHeight=1600` | `Enabled=1`, `MaxHeight=4500`, Free-Pitch ON | `Enabled=0` (or observer follow) |
| **`[ModernAudio]` Voices & HRTF** | `128` voices, `HrtfMode=Disabled`, Alt-Tab mute | `192` voices, `HrtfMode=Auto`, voice ducking ON | `256` voices, `HrtfMode=Enabled`, output limiter ON | `192` voices, `UI > Hero > Combat` priority, low fade | `192` voices, `AutoDuckOnVoice=1` (caster friendly) | `128` voices, `MuteWhenUnfocused=1` |
| **`[Hotkeys]` Preset** | `Classic` or `ModernGrid` | `ModernGrid` (QWER + SC2/AoE4 Steal groups) | `ModernGrid` | `ModernGrid` (`DoubleTapWindowMs=300`) | `ModernGrid` + Replay scrub keys | `Classic` |
| **Rendering Accelerators** | `BatchInstancing=1`, `FastFowGpuTexture=1`, low shadows | `BatchInstancing=1`, `FastFowGpuTexture=1`, 2048² CSM | `BatchInstancing=1`, `FastFowGpuTexture=1`, 4096² CSM + `RGBA16F` | `BatchInstancing=1`, `FastFowGpuTexture=1`, clean shadows | `BatchInstancing=1`, `FastFowGpuTexture=1` | `BatchInstancing=1`, `FastFowGpuTexture=1` |
| **`[Replay]` & `[ModBridge]`** | Keyframes OFF (saves RAM), Bridge OFF | Keyframes every `15s` (`256 MiB` cap), Bridge OFF | Keyframes every `10s` (`512 MiB` cap), Bridge OFF | Keyframes every `15s`, `DesyncCheckInterval=1` | Keyframes every `5s` (`1024 MiB`), `32×` speed, POV + OOS audit | **`[ModBridge] Enabled=1`**, `\\.\pipe\cossacks3_ai_bridge`, `DesyncCheckInterval=1` |

```powershell
# Generate a tailored cossacks.ini for any hardware tier:
python tools/configure_engine.py --preset potato   --out .local/run_win64/cossacks.ini
python tools/configure_engine.py --preset ultra    --out .local/run_win64/cossacks.ini
python tools/configure_engine.py --preset esports  --out .local/run_win64/cossacks.ini
python tools/configure_engine.py --preset replay   --out .local/run_win64/cossacks.ini
python tools/configure_engine.py --preset c3ai     --out .local/run_win64/cossacks.ini
```

---

### 3.2 Verified Benchmark & Test Scorecard

Every module under [`src/engine_ext/`](../src/engine_ext/) compiles with **0 errors and 0 warnings** under **both** Free Pascal 3.2.2 (`x86_64-win64`) and Delphi 7.1 (`DCC32.EXE`, Win32), and ships with a deterministic built-in self-test & microbenchmark suite verified by [`tools/test_engine_suite.py`](../tools/test_engine_suite.py):

| Subsystem (`src/engine_ext/`) | Headline Measured Result (Win64 `x86_64`) | Self-Test Status | Why Players & Devs Feel It | Spec & Proof |
| --- | --- | :---: | --- | --- |
| **`XPathfindMT`** | **`19.58×` speedup** (1T A* `2,527.02 ms` → 11T JPS **`129.08 ms`** for 1,000 paths on `512×512`; **`7,747 paths/s`**, `0.129 ms/path`, `14.87×` fewer expanded nodes) | **PASS** (100% optimal, Win32 == Win64 checksum `893837CD2B6BA722`) | Instant 10k-unit army movement orders across rivers, bridges, and gates with **zero** multiplayer desyncs | [MULTITHREADED_PATHFINDING.md](features/MULTITHREADED_PATHFINDING.md) |
| **`XAssetCache`** | **`3.64M ops/s`** (4-thread zero-copy `OpenReadView`), **`2.08M ops/s`** (`480 ns/op` 1T), **`1,335 MiB/s`** insert | **22 / 22 PASS** (up to 64 GiB budgets) | Eliminates mid-battle `.pak` disk/XOR/ZIP hitches when armies & maps stream in | [ASSET_CACHE.md](features/ASSET_CACHE.md) |
| **`XPerfProfiler`** | **`~62–87 ns/pair`** QPC zone timing (`0` hot-path heap allocations), 1024-frame `P99`/`P99.9` + **Perfetto UI** JSON export | **32 / 32 PASS** | Exposes exact 1% / 0.1% low FPS spikes in `ui.perfetto.dev` with near-zero runtime cost | [PERF_PROFILER.md](features/PERF_PROFILER.md) |
| **`XScriptHandleTable`** | **`12.17 ns/op`** (`~82.2M lookups/s`) thread-safe `SRWLOCK` forward resolve — flat from `1k` to `100k` handles (true `O(1)`) | **14 / 14 PASS** | Keeps all 4,854 32-bit `.script` object handles 100% safe above 4 GiB with stale-handle protection | [SCRIPT_HANDLE_TABLE.md](features/SCRIPT_HANDLE_TABLE.md) |
| **`XScriptWin64FFI`** | **`31 / 31`** live Microsoft x64 ABI checks (`0..24` args, `XMM0..3` floats, `50,000`-iter `AnsiString` stress = **0 B leaked**) | **31 / 31 PASS** (Win64) · **27 / 27 PASS** (Win32) | Invokes all 4,854 `XDScript*` `stdcall` host callbacks with zero JIT codegen & full Win64 SEH unwind | [SCRIPT_WIN64_FFI.md](features/SCRIPT_WIN64_FFI.md) |
| **`XDisplayModern`** | Exact hybrid QPC+Sleep pacing: **60.00 / 120.00 / 144.00 / 240.00 FPS** (`16.667 / 8.333 / 6.944 / 4.167 ms`, zero burst after 45 ms stall) | **66 / 66 PASS** | Crisp Per-Monitor v2 Hi-DPI, instant Alt-Tab borderless fullscreen, 21:9/32:9 Hor+ FOV & HUD safe zone | [MODERN_DISPLAY.md](features/MODERN_DISPLAY.md) |
| **`XAudioModern`** | **`128–256` voices** (4–8× vanilla `32`), strict 7-tier priority stealing, dynamic OpenAL Soft HRTF & hot-swap (`0` static `openal32.dll` import) | **74 / 74 PASS** | Musket volleys & cannons never cut out UI/hero alerts; smooth Alt-Tab fade & dialogue ducking | [MODERN_AUDIO.md](features/MODERN_AUDIO.md) |
| **`XDesyncInspector`** | `4,096`-tick zero-alloc ring buffer, dual FNV-1a 64-bit + CRC32 across 5 subsystems, 96-byte wire packets | **36 / 36 PASS** (Win32 == Win64 bit-exact) | Pinpoints the exact first divergent tick & subsystem even with out-of-order packets | [DESYNC_INSPECTOR.md](features/DESYNC_INSPECTOR.md) |
| **`XCrashGuard`** | Live VEH `0xC0000005` capture, full `RAX..R15`/`RIP` dump, `RtlCaptureStackBackTrace`, on-demand `dbghelp.dll` MiniDump | **PASS** (Win64 + Win32) | Turns silent crashes into actionable reports + `>16 GiB` RAM pressure telemetry | [CRASH_AND_MEMORY_GUARD.md](features/CRASH_AND_MEMORY_GUARD.md) |
| **`XCameraModern`** | Frame-rate-independent exponential damping (`60 Hz` vs `240 Hz` identical within `1e-7`), zoom up to `8000` | **PASS** (Win64 + Win32) | Fluid WASD/middle-drag/edge panning, auto-pitch curve, and distortion-free 21:9/32:9 ultrawide optics | [MODERN_CAMERA.md](features/MODERN_CAMERA.md) |
| **`XInputModern`** | Zero-conflict **Classic** & **Modern QWER Grid** presets, SC2/AoE4 `StealAssign`/`StealAdd`, idle peasant cycler, `F1..F8` bookmarks | **PASS** (Win64 + Win32) | Tournament-grade RTS macro ergonomics with `[Hotkeys]` INI remapping | [MODERN_INPUT.md](features/MODERN_INPUT.md) |
| **`XModManager`** | Deterministic Kahn topo-sort, SemVer (`>=`, `>`, `=`, `<=`, `<`), exact cycle extraction, `O(log N)` VFS conflict index | **24 / 24 PASS** | Clean multi-mod load orders with full legacy Steam Workshop fallback & override reports | [MOD_MANAGER.md](features/MOD_MANAGER.md) |
| **`XModBridgeAPI`** | `60 Hz+` Overlapped WinAPI Named-Pipe JSON-RPC (`\\.\pipe\cossacks3_ai_bridge`) + 8-byte aligned C-ABI DLL host (`33,888 B` tear-free snapshot) | **PASS** (live WinAPI pipe + guards) | Zero-injection external AI (`c3ai`) & native Rust/C/C++ mod plugins with replay/MP safety guards | [MOD_AND_AI_API.md](features/MOD_AND_AI_API.md) |

---

### 3.3 Rendering & Spatial Accelerators (`XBatchRenderer`, `XFastFowTerrain`, `XSpatialGridFast`)

Our whole-tree OpenGL audit ([`docs/OPENGL_MODERNIZATION_PLAN.md`](OPENGL_MODERNIZATION_PLAN.md)) uncovered the exact reason vanilla Cossacks 3 bogs down in 10,000–30,000 unit battles: **zero active VBOs/VAOs** — every unit is CPU-skinned and copied across PCIe twice per frame (up to 24 million vertices/frame!), Fog of War rebuilds up to 590k CPU vertices every single frame, terrain emits 300–500+ legacy `glCallList` Display Lists, and spatial queries chase pointers across the heap.

Three focused Act 2 accelerators dismantle those bottlenecks directly:

```mermaid
flowchart TD
    Sim["Simulation Tick (10k-30k Units)"]
    Spatial["XSpatialGridFast (Flat O(1) Cell Grid, Generation-Stamped Queries)"]
    Path["XPathfindMT (11-Thread Deterministic JPS / Binary-Heap A*)"]
    Batch["XBatchRenderer (Static VAO/VBO + RGBA32F Bone Texture + Persistent Instance Ring)"]
    FowTerr["XFastFowTerrain (Single 64 KB GL_R8 GPU FoW Texture + Chunked VBO Terrain)"]
    Display["XDisplayModern + XPerfProfiler (PMv2 DPI, Borderless, QPC Frame Pacer, Perfetto)"]

    Sim --> Spatial
    Sim --> Path
    Spatial --> Batch
    Sim --> FowTerr
    Batch --> Display
    FowTerr --> Display
```

1. **`XBatchRenderer` — GPU Instanced Batch Rendering**
   - **Legacy bottleneck:** CPU-side bone quaternion interpolation, per-vertex CPU skinning, world-matrix transforms, and unindexed client-side `glDrawArrays` (~600–900 MB/frame of CPU→GPU staging, 2,000–5,000+ draw calls across main + shadow passes).
   - **Act 2 solution:**
     - Bakes each `TMeshObject` / `TSkinnedMeshObject` once into an interleaved static **VAO + VBO + IBO**.
     - Packs keyframed skeletal animations into a pre-baked **`GL_RGBA32F` bone-matrix texture** (3 texels per `mat3x4` bone), so each unit uploads only 4 floats of animation state instead of 1,920 bytes of `glUniformMatrix4fvARB`.
     - Streams visible units into a **triple-buffered persistent-mapped instance ring buffer** (`64 bytes/instance` = **only `640 KB` for 10,000 units**!) and submits batches with `glDrawElementsInstancedBaseVertex` (reusable verbatim by the shadow pass).
   - **Expected impact:** Cuts 10,000-unit draw calls from **~3,000–6,000 → ~150–300** and drops CPU render-thread time from **~25–45 ms → `< 3 ms`** (~10× CPU speedup), benefiting both integrated GPUs (far less driver overhead) and high-refresh RTX cards (eliminating CPU bottlenecks).
2. **`XFastFowTerrain` — GPU `GL_R8` Fog-of-War & Chunked VBO Terrain**
   - **Legacy bottleneck:** `XFOWRender.pas` allocates individual `TObject` instances per grid cell and rebuilds 9 vertices × 24 indices per visible cell every single frame (up to **589,824 vertices & 1.57M indices/frame** when zoomed out), while `XHeightField.pas` emits 300–500+ Display List invocations (`glCallList`) with per-tile `glBegin(GL_TRIANGLE_STRIP)` and stalls on synchronous Display List rebuilds whenever craters deform terrain.
   - **Act 2 solution:**
     - Replaces per-cell heap objects with flat packed arrays and uploads visibility into a **single `GL_R8` GPU texture** (`256×256` = **64 KB**) updated via `glTexSubImage2D` / PBO only when cells change, sampled directly in the shader with hardware bilinear smoothing (**1 draw call** instead of 590k CPU vertices).
     - Moves terrain sectors to **static chunked VBOs + `GL_TEXTURE_2D_ARRAY` splatting**, collapsing 300–500+ Display Lists into **1 draw call per visible sector** (or 1 `glMultiDrawElementsBaseVertex` call) and making crater edits a fast single-chunk `glBufferSubData`.
3. **`XSpatialGridFast` — Flat Cache-Friendly Spatial Grid**
   - **Legacy bottleneck:** Dynamic pointer lists and repeated O(N) range scans during melee targeting, projectile collision, aura/officer morale checks, and box selection degrade quadratically as matches scale from 2,000 to 30,000 units.
   - **Act 2 solution:**
     - Stores entity handles and positions in a flat, contiguous **2D uniform spatial grid** sized to match map dimensions with cache-line-aligned cell headers and intrusive index chains (zero per-tick heap allocations).
     - Uses `O(1)` generation-stamped deduplication (the same zero-clear technique proven in `XPathfindMT`) so radius queries, nearest-enemy lookups, and frustum culling stay L1/L2 cache-resident even with 30,000 active soldiers.

---

## 4. Bi-Directional Replay Scrubbing & Pro Observer Tools

Classic lockstep RTS replays only record player input commands (`TXRecordManager` / `XRecordPackage`), which meant **one-way playback only**: miss a decisive cavalry flank or economy timing and you had to restart the entire replay from `00:00` and fast-forward for minutes. Act 2 brings modern esports-grade replay and observer tooling to Cossacks 3:

```mermaid
flowchart LR
    Timeline["Interactive Replay Timeline (Click-to-Seek / -30s / -10s / +10s / +30s)"]
    Keyframes["Compressed Keyframe Store (Periodic LZ4/Zlib State Snapshots in RAM)"]
    Restore["Restore Nearest Preceding Keyframe (T_kf <= T_target)"]
    Step["Deterministic Lockstep Fast-Forward (T_kf -> T_target)"]
    View["Observer HUD: POV Switcher + 0.25x..32x + Single-Tick Step + XDesyncInspector"]

    Timeline --> Keyframes --> Restore --> Step --> View
```

### Core Capabilities

1. **Instant Rewind & Click-to-Seek (`-10s` / `-30s` / Timeline Scrub)**
   - During replay playback (or live recording when enabled), the engine captures **compressed simulation keyframes** at a configurable interval (e.g., every `5–15` seconds, bounded by a configurable RAM ring budget in `[Replay] KeyframeMaxMemoryMB`).
   - Jumping backward (`-10s`, `-30s`, or clicking anywhere earlier on the scrub bar) restores the nearest preceding compressed keyframe in milliseconds and deterministically fast-steps the remaining lockstep command packets to the exact target tick.
   - Jumping forward leaps cleanly to the closest cached keyframe (or steps forward at headless max speed without rendering intermediate frames) so seeking across a 45-minute tournament game takes seconds instead of waiting in real time.
2. **Precision Speed Control (`0.25×` .. `32×`) & Single-Tick Stepping**
   - **Slow-motion (`0.25×`, `0.5×`):** Inspect musket volley timing, artillery splash trajectories, and formation micro in crystal clarity.
   - **Fast-forward (`2×`, `4×`, `8×`, `16×`, `32×`):** Breeze through early-game peacetime build orders and late-game macro transitions (paired with `XPathfindMT` so high-speed simulation never stalls on pathfinding).
   - **Pause + Single-Tick Step:** Advance the lockstep simulation **one exact tick at a time** — invaluable for mod balance tuning, script debugging, and frame-by-frame highlight analysis.
3. **Pro Observer & Tournament Caster Suite**
   - **Seamless POV Switcher:** Toggle instantaneously between **Free Observer** (full-map vision, unlocked `XCameraModern` strategic altitude up to `8000`, distortion-free 21:9/32:9 Hor+ framing) and any individual player's exact Fog-of-War, selection, and production perspective.
   - **Full Economy & Army Comparison:** Live visibility into all players' 6 Cossacks 3 resources (`Food`, `Wood`, `Stone`, `Gold`, `Iron`, `Coal`), population caps, idle peasant counts, military vs. economic ratios, and active build/upgrade queues.
   - **Built-In Telemetry Toggle:** Overlay `XPerfProfiler`'s live `FormatHudOverlay` (`AvgFPS`, `1%` & `0.1%` low FPS, per-zone ms load bars) or export a Perfetto timeline straight from a heavy replay fight.
4. **Bit-Exact Determinism & `XDesyncInspector` Audit**
   - Replays and LAN matches integrate with [`XDesyncInspector.pas`](../src/engine_ext/XDesyncInspector.pas) (`36 / 36` verified checks, Win32 == Win64 bit-exact digests):
     - Computes zero-allocation-per-tick **FNV-1a 64-bit + IEEE 802.3 CRC32** checksums across five isolated subsystems (`RNG`, `Units`, `Resources`, `Buildings`, `Orders`) plus a domain-separated `Combined` digest inside a **4,096-tick ring buffer**.
     - Supports sidecar `.c3chk` checksum streams during replay recording so playing a Win32 replay on Win64 (or testing a mod update) immediately flags the **exact first divergent tick and subsystem** and exports both human-readable text tables and RFC 8259 JSON diff reports.
   - External AI bridges (`XModBridgeAPI`) enforce `replay_playback_read_only` (`code 111`) automatically so observers and analytics tools can read telemetry at 60 Hz without ever mutating replay determinism.

---

## 5. Complete `cossacks.ini` Cheat-Sheet & CLI Switches

Place `cossacks.ini` in your isolated launch directory (e.g., `.local/run_win64/cossacks.ini`). Every Act 2 floating-point key uses **locale-independent `.` decimal formatting**, so the exact same file works cleanly on every Windows regional setting.

> [!NOTE]
> Sections marked **[Live / Implemented]** match exact keys already parsed by `src/game/WinMain.pas` and the verified `src/engine_ext/*.pas` units. Keys marked **[Accelerator / Rolling Out]** document the unified `cossacks.ini` schema consumed by `tools/configure_engine.py` and the active rendering/replay modules (`XBatchRenderer`, `XFastFowTerrain`, `XSpatialGridFast`, `FastBoot` cache, and bi-directional replay scrubber).

```ini
; ============================================================================
; COSSACKS 3 (ACT 2 WIN64) — COMPLETE cossacks.ini REFERENCE (SAFE DEFAULTS)
; ============================================================================

; --- Startup & Instant Boot -------------------------------------------------
[FastBoot]
; [Live in WinMain.pas] Skip hello splash screen, 100ms updater sleep & intro video
SkipHelloScreen=1
; [Accelerator] Persist binary VFS/PAK index cache for <10ms warm startups
EnablePakIndexCache=1
PakIndexCachePath=.local/cache/pak_index.bin
; [Accelerator] Background worker threads warming pinned GUI/cursor/font assets (0=auto)
ParallelPreloadThreads=0
PreloadGuiAssets=1

; --- Modern Display, Borderless Fullscreen, Hi-DPI & Frame Pacer ------------
[ModernDisplay]
; [Live in WinMain.pas + XDisplayModern] Instant Alt-Tab borderless without GL teardown
BorderlessFullscreen=1
; Target monitor index (-1 = current monitor, 0..N-1 = specific monitor)
MonitorIndex=-1
; Per-Monitor v2 DPI awareness (1 = crisp 1:1 physical pixels on 125%-250% scaling)
DpiAwareness=1
; Hybrid QPC+Sleep frame cap (0 = uncapped; e.g. 60, 120, 144, 240)
TargetFps=144
; Final QPC spin-wait tail in milliseconds (default 2.0 ms for sub-ms precision)
SpinTailMs=2.0
; VSync: Off, On, or Adaptive (WGL_EXT_swap_control_tear)
VSyncMode=Adaptive
; Confine mouse cursor inside window while focused for multi-monitor edge scrolling
CursorClip=1
CursorClipInsetPx=0
; Clamp HUD safe zone aspect ratio on 21:9 / 32:9 monitors (1.777778 = 16:9 centered HUD)
HudSafeMaxAspect=1.777778
MaxHorizontalFovDeg=135.0

; --- Core Engine Performance, Pathfinding & GPU/Spatial Accelerators --------
[Performance]
; [Live in XPathfindMT] 0 = auto Max(1, LogicalCPUs - 1); 1..64 = explicit workers
PathfindThreads=0
; [Live in XPathfindMT] JPS (fastest on uniform grids, 19.58x speedup) or ASTAR
PathfindAlgorithm=JPS
; [Live in XPathfindMT] 0 = unlimited search budget
PathfindMaxNodes=0
; [Accelerator — XBatchRenderer] GPU instanced unit & bone-texture rendering
BatchInstancing=1
; [Accelerator — XFastFowTerrain] Single 64 KB GL_R8 GPU Fog-of-War texture
FastFowGpuTexture=1
; [Accelerator — XFastFowTerrain] Static chunked VBO terrain + Texture Array splatting
TerrainVboChunks=1
; [Accelerator — XSpatialGridFast] Flat O(1) cache-friendly spatial unit grid
SpatialGridEnabled=1
SpatialGridCellSize=16
; [Live in XPerfProfiler] Zero-alloc QPC zone profiler & Perfetto JSON export
ProfilerEnabled=0
ProfilerHudOverlay=0
ProfilerTraceDir=logs/traces

; --- 64-bit Thread-Safe Zero-Copy LRU Asset & VFS RAM Cache -----------------
[AssetCache]
; [Live in XAssetCache] Keeps decrypted .pak entries & loose assets resident in RAM
Enabled=1
; RAM budget in MiB (default: 1024 on Win64, 128 on Win32; up to 65536 on Win64)
MaxCacheMB=2048
; Max single cached asset in MiB (0 = up to MaxCacheMB)
MaxEntryMB=256
; Max percentage of MaxCacheMB reserved for pinned entries (0..100)
MaxPinnedPercent=100
; Initial open-chaining hash buckets (rounded to power of 2, 16..1048576)
InitialBuckets=16384
CachePakReads=1
CacheLooseFiles=1
; Lock backend: RWLock (concurrent readers, default) or CriticalSection
LockMode=RWLock
; Wildcard patterns automatically pinned in RAM (immune to LRU eviction)
AutoPinPatterns=data\gui\*,data\cursors\*,data\fonts\*,*.cur,*.fnt

; --- Modern Smooth RTS Camera & Ultrawide Optics ----------------------------
[ModernCamera]
; [Live in XCameraModern] Opt-in (0 preserves 100% vanilla TXCamera)
Enabled=1
; Unlocked zoom altitude limits (world units above terrain; MaxHeight up to 8000.0)
MinHeight=60.0
MaxHeight=1600.0
DefaultHeight=420.0
ZoomStep=85.0
ProportionalZoom=1
; Frame-rate independent exponential damping rates (1/s; identical at 60/144/240 FPS)
SmoothFactor=12.0
ZoomSmoothFactor=10.0
PitchSmoothFactor=12.0
YawSmoothFactor=14.0
PanSmoothFactor=14.0
; Tactical pitch curve + optional free-pitch hold (degrees from horizon, <90 avoids gimbal lock)
AutoPitchCurve=1
AutoPitchPower=0.65
MinPitchDeg=22.0
MaxPitchDeg=78.0
AllowFreePitchHold=1
FreePitchMinDeg=12.0
FreePitchMaxDeg=86.0
ReturnToPitchCurveOnZoom=1
; Panning (edge scroll, WASD, middle-mouse grab drag) & orbit rotation
EdgeScrollEnabled=1
EdgeScrollMarginPx=16
EdgeScrollSpeed=650.0
WasdPanEnabled=1
WasdPanSpeed=750.0
MiddleDragPanEnabled=1
MiddleDragSensitivity=1.0
PanAcceleration=14.0
PanDeceleration=12.0
PanHeightScale=1.0
YawRotateSpeedDeg=90.0
MouseRotateSensitivity=0.25
; Ultrawide (21:9 / 32:9) Hor+ FOV & TOSWCamera.FocalLength compensation
UltrawideFOVCompensation=1
BaseVerticalFOVDeg=45.0
ReferenceAspectRatio=1.777778
MaxHorizontalFOVDeg=120.0
UltrawideBlend=0.0
BaseFocalLength=50.0
ReferenceViewportHeight=1080
BaseDepthOfView=2400.0
DepthOfViewHeightFactor=2.5

; --- Modern OpenAL Soft 128-256 Voice Audio & Smooth Mixer ------------------
[ModernAudio]
; [Live in XAudioModern] Opt-in (0 preserves vanilla 32-voice cap)
Enabled=1
; Polyphony budget clamped to 128..256 (vs vanilla 32)
MaxVoices=192
StereoVoiceReserve=32
AllowSamePriorityStealing=1
CullBeyondMaxDistance=1
CullGainThreshold=0.005
; Distance model: Inverse, Linear, Exponent, or VanillaSphere
DistanceModel=Inverse
RolloffFactor=1.0
HeightFactor=1.0
; Per-category mixer gains (0.0..1.0)
MasterVolume=1.0
MusicVolume=0.8
EffectsVolume=1.0
AmbienceVolume=0.85
UIVolume=1.0
VoiceVolume=1.0
; Click-free ramps & Alt-Tab focus mute/ducking
MixerFadeSec=0.08
MuteWhenUnfocused=1
UnfocusedVolumeScale=0.0
FocusFadeOutSec=0.25
FocusFadeInSec=0.2
; Automatic Music/Ambience ducking during dialogue/narrator Voice playback
AutoDuckOnVoice=1
VoiceDuckScale=0.45
DuckAttackSec=0.12
DuckReleaseSec=0.35
; OpenAL Soft extensions (dynamically probed, zero static openal32.dll import)
HrtfMode=Auto
EnableOutputLimiter=1
AllowDeviceHotSwap=1
OpenALDllPath=openal32.dll

; --- Modern RTS Hotkeys & Control Groups ------------------------------------
[Hotkeys]
; [Live in XInputModern] Preset: Classic, ModernGrid (QWER), or Custom
Preset=ModernGrid
; Double-tap window (ms) for control-group camera centering
DoubleTapWindowMs=350
; Optional partial overrides (set any action to None to unbind)
; IdlePeasant=Period
; IdlePeasant_Alt=F9
; SelectAllMilitary=Comma
; CameraBookmarkRecall1=F1
; CameraBookmarkSave1=Ctrl+F1

; --- Bi-Directional Replay Scrubbing & Pro Observer -------------------------
[Replay]
; [Accelerator] Enable compressed keyframes for instant rewind & timeline click-to-seek
EnableBidirectionalScrub=1
; Seconds between automatic compressed simulation keyframes
KeyframeIntervalSec=15
; Maximum RAM allocated to replay keyframe ring buffer (MiB)
KeyframeMaxMemoryMB=256
; Compression codec: LZ4 (fastest) or Zlib (smallest)
KeyframeCompression=LZ4
; Maximum playback speed multiplier (up to 32.0)
MaxPlaybackSpeed=16.0
; Allow Free Observer full-map vision & POV switching during replay review
ObserverFreeVision=1
; Write sidecar .c3chk checksum stream for Win32/Win64 replay determinism verification
DesyncSidecarChecksums=0

; --- Multiplayer Lockstep Desync Inspector ----------------------------------
[Multiplayer]
; [Live in XDesyncInspector integration] Broadcast 96-byte checksums every N ticks (0=off)
DesyncCheckInterval=1
; Export both human-readable .txt and RFC 8259 .json reports on first divergence
DesyncExportJson=1

; --- 64-bit Crash Guard & Memory Telemetry ----------------------------------
[CrashGuard]
; [Live in engine.dpr + XCrashGuard] VEH + UEF crash capture & stack trace
Enabled=1
LogDirectory=logs
; Dynamically loads dbghelp.dll only on crash (zero static DLL dependency)
WriteMiniDump=1
; Memory-pressure warning thresholds in MiB (Win64 defaults: 4096 soft / 8192 critical)
SoftMemoryWarningMB=4096
CriticalMemoryWarningMB=8192

; --- Native Modding & External AI (c3ai) Bridge -----------------------------
[ModBridge]
; [Live in XModBridgeAPI] Enable only when running c3ai bots or native C-ABI DLL mods
Enabled=0
PipeName=\\.\pipe\cossacks3_ai_bridge
MaxCommandsPerSecond=120
MaxCommandsPerTick=16
; Determinism safety guard: blocks external AI commands in multiplayer by default
AllowMultiplayerBridge=0
AllowPausedCommands=0
PluginsDirectory=mods\plugins
```

### Live Command-Line Switches (`cossacks64.exe`)

Verified directly against [`src/engine.dpr`](../src/engine.dpr) and [`src/game/WinMain.pas`](../src/game/WinMain.pas):

| Flag | Effect |
| --- | --- |
| `-fastboot` / `-nosplash` | Skips the hello splash screen, updater sleep, and first-run intro video |
| `-borderless` | Launches directly into instant-Alt-Tab borderless fullscreen via `XDisplayModern` |
| `-nodpi` | Disables automatic `EnableModernDpiAwareness` (Per-Monitor v2) at startup |
| `-showconfig` | Forces the hardware/graphics configuration dialog on launch |
| `-restart` | Bypasses the `UnicornStartup` single-instance mutex during controlled restarts |

---

## 6. Deep-Dive Documentation Index

Want to inspect the implementation details, C-ABI headers, exact OpenGL hooks, or build commands? Start here:

| Area | Documentation |
| --- | --- |
| **Build & Test Everything (Win32 + Win64)** | [BUILDING.md](BUILDING.md) · [WIN64_RUNTIME_DLLS.md](WIN64_RUNTIME_DLLS.md) |
| **Engine & 64-bit Architecture** | [ARCHITECTURE.md](ARCHITECTURE.md) · [OPENGL_MODERNIZATION_PLAN.md](OPENGL_MODERNIZATION_PLAN.md) · [NETCODE_MODERNIZATION_PLAN.md](NETCODE_MODERNIZATION_PLAN.md) |
| **Win64 Script VM & LCL Compatibility** | [SCRIPT_VM_X64_AUDIT.md](SCRIPT_VM_X64_AUDIT.md) · [LCL_DFM_COMPAT.md](LCL_DFM_COMPAT.md) · [WIN64_SERIALIZATION_AUDIT.md](WIN64_SERIALIZATION_AUDIT.md) |
| **Performance & Memory Specs** | [MULTITHREADED_PATHFINDING.md](features/MULTITHREADED_PATHFINDING.md) · [ASSET_CACHE.md](features/ASSET_CACHE.md) · [PERF_PROFILER.md](features/PERF_PROFILER.md) · [CRASH_AND_MEMORY_GUARD.md](features/CRASH_AND_MEMORY_GUARD.md) |
| **Display, Camera, Audio & Input Specs** | [MODERN_DISPLAY.md](features/MODERN_DISPLAY.md) · [MODERN_CAMERA.md](features/MODERN_CAMERA.md) · [MODERN_AUDIO.md](features/MODERN_AUDIO.md) · [MODERN_INPUT.md](features/MODERN_INPUT.md) |
| **Modding, Scripting, AI & Desync Specs** | [MODDING_GUIDE.md](MODDING_GUIDE.md) · [MOD_AND_AI_API.md](features/MOD_AND_AI_API.md) · [MOD_MANAGER.md](features/MOD_MANAGER.md) · [DESYNC_INSPECTOR.md](features/DESYNC_INSPECTOR.md) · [SCRIPT_HANDLE_TABLE.md](features/SCRIPT_HANDLE_TABLE.md) · [SCRIPT_WIN64_FFI.md](features/SCRIPT_WIN64_FFI.md) |
| **Project Overview & Act 1 Archive** | [README.md](../README.md) · [PROGRESS.md](../PROGRESS.md) · [ACT1_ARCHIVE.md](ACT1_ARCHIVE.md) |
