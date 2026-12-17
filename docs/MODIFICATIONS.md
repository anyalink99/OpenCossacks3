# *Cossacks 3* Engine Modifications Reference & Changelog (Act 2)

> **Purpose:** A living technical reference covering **all** architectural, platform, rendering, scripting, audio, replay, and UI modifications made to the original *Cossacks 3* engine (`cossacks.exe`) following the 100.000% byte-accurate Act 1 decompilation.
>
> **Verification baseline:** Real Git commit history (`ca50bab7f..004edb5c1`) and the current [`src/`](../src/) and [`tools/`](../tools/) source tree.

---

## Table of Contents

1. [Project Overview (Act 1 to Act 2)](#1-project-overview-act-1-to-act-2)
2. [Platform, Build System, 64-Bit Port, and Memory Stability](#2-platform-build-system-64-bit-port-and-memory-stability)
3. [Scripting Engine and Native x86-64 JIT Compiler (`XScriptJIT64` and `XScriptBytecodeVM`)](#3-scripting-engine-and-native-x86-64-jit-compiler-xscriptjit64-and-xscriptbytecodevm)
4. [Display, High Refresh Rate (>85 Hz), Camera, and Input](#4-display-high-refresh-rate-85-hz-camera-and-input)
5. [Unit Responsiveness, Pathfinding, and Simulation](#5-unit-responsiveness-pathfinding-and-simulation)
6. [Graphics, Renderer, and FPS Optimizations](#6-graphics-renderer-and-fps-optimizations)
7. [Map Loading, Patterns, Serializer, and Asset Streaming Optimizations](#7-map-loading-patterns-serializer-and-asset-streaming-optimizations)
8. [Audio (Bit-Accurate 64-Bit OpenAL Soft)](#8-audio-bit-accurate-64-bit-openal-soft)
9. [Replay System, Authentic *Cossacks 3* UI, and Port Settings](#9-replay-system-authentic-cossacks-3-ui-and-port-settings)
10. [Developer Tooling, Sandbox, and Diagnostics (`tools/`)](#10-developer-tooling-sandbox-and-diagnostics-tools)
11. [New Modules in `src/engine_ext/` (26 Modules)](#11-new-modules-in-srcengine_ext-26-modules)
12. [In Progress and Upcoming Major Upgrades](#12-in-progress-and-upcoming-major-upgrades)

---

## 1. Project Overview (Act 1 to Act 2)

| Phase | Goal & Artifact | Current Status |
| --- | --- | --- |
| **Act 1 (frozen)** | Byte-for-byte recovery of the reference DRM-free `cossacks.exe` | **100.000000%** (`5,621,248 / 5,621,248` bytes, `0` bytes remaining; `1,607` layers + `12` `data-layers`, `27,784` functions). Frozen in [`recovery/anchor.json`](../recovery/anchor.json), [`docs/ACT1_ARCHIVE.md`](ACT1_ARCHIVE.md), and [`archive/act1-history/PROGRESS.md`](../archive/act1-history/PROGRESS.md). Verified via `source-inventory-v13` (`< 1 s`) and `delta_exe_build` (`~0.39 s`). |
| **Act 2 — Win32 Standalone** | Standalone build of [`src/engine.dpr`](../src/engine.dpr) via `DCC32.EXE` without `opaque.bin`, Wine, or Docker | **Complete.** Builds in **~7 s** ([`tools/build_standalone.py`](../tools/build_standalone.py)), passes **11/11** PE checks, applies the automatic VCL `Graphics.pas` (`BI_RGB`) patch, and runs full matches in an isolated sandbox. |
| **Act 2 — Win64 Native (`cossacks64.exe`)** | Native 64-bit `x86_64-win64` port on **Free Pascal 3.2.2 (`-O3`, SSE2)** + **Lazarus 3.8 LCL** | **Builds cleanly, launches, and is fully playable.** `358+` units compiled with `0` errors, native PE32+ `AMD64` executable (`cossacks64.exe`), removes the 32-bit 2 GB RAM ceiling, ports all **230+ inline x86 `asm` blocks** to clean 64-bit Pascal, and runs `XScriptJIT64`, `XScriptBytecodeVM`, OpenAL Soft x64, OpenGL x64, save/load, scrubbable replays, and native port settings. |

### Core Codebase Layers in Act 2

- [`src/engine.dpr`](../src/engine.dpr) — unified entry point for both Win32 (`DCC32`) and Win64 (`ppcx64`).
- [`src/framework/`](../src/framework/) — OSW / GLScene core, renderer, math library, serializer, VFS/PAK, scripting runtime (`dsCompiler`/`dsProgram`), audio, and input.
- [`src/game/`](../src/game/) — game simulation, AI, `XDScript*` bindings (20 units), UI, replays, terrain, fog of war, and minimap.
- [`src/compat/`](../src/compat/) — **12** Win64/LCL compatibility shims (`ScktComp`/WinSock2, `IdUDP*`, `JPEG`, `AppEvnts`, `PsAPI`, `TlHelp32`, `Consts`, [`XLCLFormCompat.pas`](../src/compat/XLCLFormCompat.pas) covering `14/14` `.dfm` forms, and [`XSteamStub64.pas`](../src/compat/XSteamStub64.pas)).
- [`src/engine_ext/`](../src/engine_ext/) — **26** core engine modernization modules (detailed in [Section 11](#11-new-modules-in-srcengine_ext-26-modules)) plus `XGPUInstancer.pas` for hardware-instanced rendering.

---

## 2. Platform, Build System, 64-Bit Port, and Memory Stability

The original 2016 `cossacks.exe` (Delphi 7, Win32) assumed `SizeOf(Pointer) = SizeOf(Integer) = 4`, relied on hand-emitted 32-bit x86 machine code for scripts (`x64_*` — actually a 32-bit x86 DelphiScript JIT), linked 32-bit `fmod.dll`/`OpenAL32.dll`, and depended on Win32 VCL internals. Below is a complete summary of all platform and 64-bit fixes.

### Complete Table of Win64 & Platform Fixes

| Subsystem / Modules | Original Issue | Implemented Fix |
| --- | --- | --- |
| **31-bit Handle Table (`XScriptHandleTable`)** — [`XScriptHandleTable.pas`](../src/engine_ext/XScriptHandleTable.pas) + all 20 `XDScript*.pas` (`18` object bindings + `XDScriptDebug`/`XDScriptEnviroment`) + `XGui`, `XStateMachine`, `XDMScript`, `XFOWRender`, `XAIRegion`, `XProperty`, `XParticleFX`, `XBehaviours`, `XGameObject`, `XGroup`, `XPlayer`, `XResource`, `XObjectEffect`, `XUserProfile`, `OSWGui`, `OSWAtmosphere`, `OSWThorFX`, `WinMain`, `frmConfig` | *Cossacks 3* scripts pass and store engine object pointers inside 32-bit `Integer` values. On Win64, the upper 32 bits of every address were truncated (`Pointer` → `Integer`), causing immediate Access Violations. | Implemented a thread-safe generational 31-bit handle table (`RegisterObject` / `GetOrRegisterHandle` / `ResolveObject` / `UnregisterObject`, `~12 ns/op`). Migrated all 37 core and script-bridge units (`XDScriptBehaviour`, `XDScriptCamera`, `XDScriptEditor`, `XDScriptGUI`, `XDScriptGameObject`, `XDScriptGroup`, `XDScriptLan`, `XDScriptMap`, `XDScriptMisc`, `XDScriptParser`, `XDScriptPlayer`, `XDScriptProject`, `XDScriptQueryMachine`, `XDScriptSound`, `XDScriptStateMachine`, `XDScriptSteamAPP`, `XDScriptTrigger`, `XDScriptUser`, etc.). |
| **Targeted 64-bit pointer truncations** — [`XFOWRender.pas`](../src/game/XFOWRender.pas), [`XAIRegion.pas`](../src/game/XAIRegion.pas), [`XProperty.pas`](../src/game/XProperty.pas), [`XParticleFX.pas`](../src/game/XParticleFX.pas), [`XPHDRToneMapShader.pas`](../src/game/XPHDRToneMapShader.pas) | `XFOWRender.TLOSData.GetDOV` returned and passed raw `Integer(Obj)`, causing black Fog of War and minimap on Win64; `XAIRegion`, `XProperty`, `XParticleFX`, and `FGammaTexture` in `XPHDRToneMapShader` truncated 64-bit pointers to `Integer`. | Migrated `GetDOV` to `XScriptHandleTable` (completely fixing black FoW/minimap); replaced all 32-bit pointer casts in `XAIRegion`, `XProperty`, `XParticleFX`, and `XPHDR*` with `PtrUInt` / `TObject` / `XScriptHandleTable`. |
| **64-bit script and save serialization** — [`XDMScript.pas`](../src/game/XDMScript.pas), [`XDScriptStateMachine.pas`](../src/game/XDScriptStateMachine.pas), [`OSWPersistentClasses.pas`](../src/framework/OSWPersistentClasses.pas), [`dsBase.pas`](../src/framework/dsBase.pas), [`XTopology.pas`](../src/game/XTopology.pas) | Saving and loading maps/matches on Win64 broke due to an 8-byte `TValueType` instead of 1 byte, 10-byte x87 `Extended` mismatch (FPC x64 uses 8-byte `Double`), 64-bit `TypeSize`, and broken `TXSerialProcInfo` / `CallProcBeforeSerial`..`CallProcFinalUnserial` / `AddrToPointer` (passing script function and field pointers via `Integer` during serialization callbacks). | Fixed all `CRITICAL-1..4` binary serialization formats (1B `TValueType`, byte-exact 10B x87 `Extended`, 32-bit `TypeSize` for script types, `XTopology` compatibility), and implemented full 64-bit dispatch for `TXSerialProcInfo`, `CallProc*Serial`/`CallProc*Unserial`, and `AddrToPointer` via bytecode/JIT descriptors in `XDMScript.pas` and `XDScriptStateMachine.pas`. |
| **64-bit FFI and script execution** — [`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas), [`XScriptWin64FFI.pas`](../src/engine_ext/XScriptWin64FFI.pas), [`dsCompiler.pas`](../src/framework/dsCompiler.pas), [`dsProgram.pas`](../src/framework/dsProgram.pas) | The original `dsCompiler` emitted 32-bit x86 machine code and invoked 4,854 `stdcall` host functions over a 32-bit stack. | Added a portable bytecode backend to `dsCompiler`/`dsProgram` (38 `AddRule_*` rules) + the Microsoft x64 ABI trampoline `XScriptWin64FFI` (up to 32 ABI slots, `RCX..R9`/`XMM0..XMM3` routing, 32-byte shadow space, 16-byte RSP alignment, hidden `AnsiString` return pointer) + native `XScriptJIT64`. |
| **64-bit VRAM reporting via DXGI** — [`XHardwareInfo.pas`](../src/game/XHardwareInfo.pas) | Legacy 32-bit VRAM queries returned 0 or overflowed on modern GPUs (> 4 GB VRAM). | Added dynamic querying via `dxgi.dll` (`CreateDXGIFactory1` → `IDXGIAdapter1.GetDesc1` → `QueryDXGIAdapterInfo`), accurately returning 64-bit `Int64` `DedicatedVideoMemory`. |
| **Win64 cursors and LCL `TBitmap`** — [`XCursor.pas`](../src/game/XCursor.pas) | 64-bit `HCURSOR` truncation to `Integer`, plus `TBitmap.PixelFormat` assignment wiping bitmap pixel data in Lazarus LCL (via `FreeImage`). | Migrated cursor handles to native `HCURSOR` / `DestroyCursor` and resolved the LCL `TBitmap.PixelFormat` data-loss conflict. |
| **64-bit sorting and vector growth** — [`OSWVectorLists.pas`](../src/framework/OSWVectorLists.pas) | Sorting and offset arithmetic in `TBaseVectorList` / `TIntegerList` used 32-bit types and small linear growth increments. | Fixed 64-bit pointer/offset arithmetic and sorting, and introduced geometric `Capacity` growth to cut reallocations. |
| **Masking SSE/FPU exceptions** — [`engine.dpr`](../src/engine.dpr) | FPC Win64 leaves some SSE/x87 exceptions unmasked by default, causing crashes inside OpenGL drivers and game math on `NaN` or denormals. | Calls `SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision])` at startup, matching Delphi/OpenGL IEEE-754 behavior. |
| **Single taskbar icon, clean exit without zombie processes, VEH deadlock fix, "Not Responding" fix, and double `SC_RESTORE` fix** — [`engine.dpr`](../src/engine.dpr), [`WinMain.pas`](../src/game/WinMain.pas), [`OSWWin32Viewer.pas`](../src/framework/OSWWin32Viewer.pas), [`OSWCadencer.pas`](../src/framework/OSWCadencer.pas) | (1) LCL created a second hidden window on the taskbar. (2) Lingering OpenAL/NVIDIA/LCL threads on exit left zombie processes or raised FPC `RunError 217`. (3) VEH (`AddVectoredExceptionHandler`) deadlocked when firing inside the Windows loader or FPC exceptions. (4) `Classes.AllocateHWnd` crashed with `RunError 211` in FPC. (5) Long `InitMap` or `WMPaint` calls triggered the Windows "Not Responding" ghost window. (6) Calling `ShowWindow(SW_RESTORE)` on top of `DefWindowProc` caused a double restore (shrinking a maximized window back to `1280×768`). | (1) `Application.MainFormOnTaskBar := True; Application.TaskBarBehavior := tbSingleButton;`. (2) Explicit release of `gAppMutex`, log flush/close, and clean `Windows.ExitProcess(0)` at the end of `engine.dpr`. (3) In `CrashCfg`: `EnableVectoredHandler := False; CatchFirstChanceFatal := False; WriteMiniDump := True;`. (4) Switched `OSWCadencer` to `LCLIntf.AllocateHWnd`. (5) Regular Win32 message pumping and a clean `PostTick`/`OnAppIdle` loop with no window hangs. (6) Removed the duplicate `ShowWindow(SW_RESTORE)` call so LCL + `DefWindowProc` handle `SC_MINIMIZE`/`SC_RESTORE` cleanly once. |
| **`.dfm` and `TntUnicode` compatibility with LCL** — [`XLCLFormCompat.pas`](../src/compat/XLCLFormCompat.pas), [`src/vendor/tntunicode/`](../src/vendor/tntunicode/) | Property mismatches between VCL/Tnt components and the LCL form loader (`.dfm`/`.lfm`), plus `CreateDynamic` crashes. | Registered all `Tnt*` classes, implemented LCL UTF-8 adapters, covered `14/14` engine forms via `InstallLCLFormCompat`, and gave `OSWWin32Viewer` a dedicated `CS_OWNDC` OpenGL viewer. |
| **Win32 Standalone: `Graphics.pas` `TBitmap.ReadDIB` (`BI_RGB`) fix** — [`tools/build_standalone.py`](../tools/build_standalone.py), [`OSWGraphicsFormats.pas`](../src/framework/OSWGraphicsFormats.pas) | Original *Cossacks 3* ships ~237 uncompressed `BI_RGB` BMP assets (cursors, fonts) with invalid `biSizeImage` headers. Stock Delphi 7.1 VCL threw `EReadError('Stream read error')` when loading them. | `build_standalone.py` automatically compiles a patched `Graphics.dcu` (GSC's patch in `TBitmap.ReadDIB`: `if bmiHeader.biCompression = BI_RGB then` always recomputes `biSizeImage`) plus a fallback guard in `OSWGraphicsFormats.pas`. |

---

## 3. Scripting Engine and Native x86-64 JIT Compiler (`XScriptJIT64` and `XScriptBytecodeVM`)

The original scripting engine (`dsCompiler` / `dsProgram` / `XDMScript`) drove ~90% of game logic (map generation `InitMap`, AI, UI, economy, missions) through a custom 32-bit x86 code generator. In Act 2 on Win64, it has been replaced by a two-tier 64-bit execution engine: the portable bytecode VM [`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas) paired with the native x86-64 JIT compiler [`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas), enabled **by default**.

### Native x86-64 JIT Compiler ([`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas))

- **Execution architecture:**
  - Allocates executable code slabs in **256 KB** chunks (`VirtualAlloc(..., PAGE_EXECUTE_READWRITE)` + `FlushInstructionCache`), with complete teardown in `Destroy`.
  - Strict **Microsoft x64 ABI** compliance: preserves `RBX, RBP, RDI, RSI, R12..R15` (uses only volatile `XMM0..XMM2`), maintains 16-byte `RSP` alignment, and reserves 32-byte shadow space before every `CALL`.
  - Pinned hot-state registers: `R12 = PJITContext`, `R13 = CurLocalsPtr`, `R14 = EvalSP`, `R15 = GlobalsPtr`, `RDI = StackBasePtr`, `RBX = Budget` (single-cycle budget decrement with zero L1 read-modify-write stalls).
  - **Dual-entry model (`CEntry` + `FastEntry`):** direct `opCallScript` invocations (including direct `rel32` self-recursion) transfer JIT-to-JIT without bouncing back through Pascal.
  - Explicit safe traps: divide-by-zero, `nil` dereference, array out-of-bounds, stack/call-depth overflow, and `try..except` wrapping around host callbacks so exceptions never unwind across JIT frames.
- **Full ISA coverage:** compiles **every bytecode opcode** (original 57 + extended string, arena, and external call opcodes — **65** opcodes total in `TXScriptOpCode`, using cold-path C-ABI helpers for strings and complex FFI so 100% of script functions compile without fallback).
- **Per-slot raw-local analysis (`AnalyzeModuleOnce`, `IsRawLocalSlot`, `IsProvablyRawInstr`):** a static pass determines which local slots can provably never hold an `AnsiString`, enabling direct 1–2-instruction memory accesses without refcount checks, with dynamic deoptimization (`UpgradeFuncToStrings`) if an external write stores a string.
- **Peephole superinstructions (18 local + 2 stack = 20 fusions, guarded by a jump-target bitmap):**
  - Array operations: `P_ArrLoadCmpJmp`, `P_ArrIdxShiftLoad`, `P_ArrStore`, `P_ArrLoadStore`, `P_ArrLoad`.
  - SSE2 float and FMA chains: `P_FMA`, `P_F1`, `P_F2`, `P_F5`.
  - Bitwise and arithmetic fusions: `P_BitImmStore`, `P1..P10` (for example, `LoadLocal + PushInt32 + CmpI + Jz/Jnz` collapses from 4 bytecode ops into **2 x86-64 instructions**).
- **17 inlined SSE2 / x86-64 math intrinsics (`EmitTryInlineMathHost`):** direct inline codegen with no prologue/epilogue or FFI overhead for `Abs`, `Sqr`, `Sqrt`, `Trunc`, `Round`, `Floor`, `Ceil`, `Min`, `Max`, `MinFloat`, `MaxFloat`, `ClampInt`, `IsInRangeInt`, `Clamp`, `Lerp`, `VectorLength`, and `VectorDistance`.
- **15 fast FFI-free host dispatchers (`ClassifyHostFastKind` + `JITHelper_CallHost`):** direct typed `stdcall` function-pointer calls without managed locals or the generic FFI trampoline (`hfkRetF_0`, `hfkRetF_F1`, `hfkRetF_I1`, `hfkRetF_F2`, `hfkRetF_I2`, `hfkRetF_F6`, `hfkVoid_I2F1`, `hfkVoid_VarF3`, `hfkVoid_I1F3`, `hfkVoid_F2I1F1I1`, `hfkVoid_I3F4`, `hfkVoid_I3VarF4`, `hfkRetI_F1`, `hfkRetI_F2I1`, `hfkRetI_F2I2`).
- **Measured impact:** up to **41×** script execution speedup over the bytecode interpreter; real-map `InitMap` execution time reduced to **`1.36 s`**.

### Bytecode VM and Runtime Optimizations ([`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas), [`dsProgram.pas`](../src/framework/dsProgram.pas), [`dsCompiler.pas`](../src/framework/dsCompiler.pas))

- **`O(1)` `IsBytecodeEntryPoint`:** checks the 64-bit `XSCRIPT_BYTECODE_MAGIC` (`'CSBVM64'#0`) signature directly instead of performing linear table scans.
- **IEEE-754 `opDivF`:** accurate 32-bit `Single` division with explicit divide-by-zero guarding.
- **Built-in string opcodes (zero FFI overhead):** `opPushStr`, `opStrConcat`, `opStrCopy` (4 submodes), `opStrCmp`, `opStrClear`, `opStrLen`, `opStrSetChar`, `opStrAppendPtr`, `opStrClearPtr`, `opStrPos`, `opStrCharAt`, plus indirect `indAnsiString` handling (`opLoadInd`/`opStoreInd`).
- **256 KB bump arena (`FScratchArena`, `cDefaultScratchBytes = 256 * 1024`):** `opAllocFrame` / `opFreeFrame` allocate temporary aggregate buffers (records/arrays) in `O(1)` with instant `ScratchMark` rewind on frame return and zero heap allocations.
- **`FastScalarCall`:** fast path for 0–4 scalar/pointer `stdcall` host callbacks without marshaling a full FFI frame.
- **Direct cross-module calls (`opCallExternal`)** within the unified VM with no argument repacking.
- **Lock-free `threadvar` contexts in [`dsProgram.pas`](../src/framework/dsProgram.pas)** and faster variable handling in the compiler/runtime, eliminating unnecessary global locks and allocations on high-frequency script callbacks.

---

## 4. Display, High Refresh Rate (>85 Hz), Camera, and Input

### Lifting the 85 Hz Cap and Adding Ultrawide (`21:9` / `32:9`) Support

| Module | Change |
| --- | --- |
| [`src/framework/OSWScreen.pas`](../src/framework/OSWScreen.pas) | Widened `MaxFrequency` from `Byte` (which truncated/wrapped high refresh rates and capped selection at 85 Hz) to **`Word`**, implemented clean mode enumeration via `EnumDisplaySettings` supporting **120 / 144 / 165 / 240 / 360+ Hz** monitors, and added `OSWGetCurrentRefreshRate` to query the native desktop refresh rate accurately. |
| [`src/framework/OSWFullScreenViewer.pas`](../src/framework/OSWFullScreenViewer.pas) | Updated `TOSWFullScreenViewer.SetScreenMode` to select the maximum/requested refresh rate cleanly and support Borderless Fullscreen mode. |
| [`src/game/XDScriptProject.pas`](../src/game/XDScriptProject.pas) | Settings menu video mode enumeration now preserves full `MaxFrequency` (prioritizing native `DesktopFreq`) and supports modern ultrawide aspect ratios (**`21:9`** and **`32:9`**). |
| [`src/game/WinMain.pas`](../src/game/WinMain.pas) | Fixed `Project.FViewer.SetRefreshRate(0)` handling (`0` = automatically match the monitor's native maximum refresh rate instead of falling back to 60/85 Hz). |

### Borderless Fullscreen and Per-Monitor v2 DPI

- [`src/game/WinMain.pas`](../src/game/WinMain.pas) + [`src/engine_ext/XDisplayModern.pas`](../src/engine_ext/XDisplayModern.pas) + [`src/engine.dpr`](../src/engine.dpr):
  - Enables **Per-Monitor v2 DPI Awareness** at startup (`EnableModernDpiAwareness`, toggleable via `-nodpi`), eliminating blurry Windows bitmap scaling at 125%–200% DPI.
  - True **Borderless Fullscreen** (`-borderless` or toggled in *"Win64 Port Settings"*): instant Alt-Tab with no monitor mode-switch flicker and no OpenGL context teardown.

### Extended Camera Zoom

- [`src/game/XCamera.pas`](../src/game/XCamera.pas) + [`src/engine_ext/XCameraModern.pas`](../src/engine_ext/XCameraModern.pas) + [`src/engine_ext/XPortSettings.pas`](../src/engine_ext/XPortSettings.pas):
  - `ExtendedCameraZoom` option (enabled by default) and configurable `CameraZoomSpeed` (`0.5..3.0`, default `1.2`).
  - Unlocks camera zoom altitude while dynamically expanding far clipping planes (`DepthOfView` / `HDepthOfView`) so the map and horizon never clip at high elevation.

### Input (Unicode/Cyrillic Text Entry and Keyboard Polling)

- [`src/framework/OSWGui.pas`](../src/framework/OSWGui.pas): fixed non-ASCII / Cyrillic text entry under Lazarus LCL on Windows (proper `CP_ACP` / `WideCharToMultiByte` conversion) and normalized LCL `TShiftState` modifier masks for hotkeys and text fields.
- [`src/framework/OSWKeyboard.pas`](../src/framework/OSWKeyboard.pas): replaced the legacy 256-iteration `GetKeyState` loop (up to ~512 `win32u.dll` syscalls per frame) with a single `Windows.GetKeyboardState` snapshot backed by a **4 ms cache**.

---

## 5. Unit Responsiveness, Pathfinding, and Simulation

In stock *Cossacks 3*, unit order latency reached `300–600 ms` even in single-player due to artificial `Sleep` calls in the pathfinding worker, `TXProgressPlayers`, and infrequent `FStateInterval` ticks.

| Module | Original Bottleneck | Implemented Improvement |
| --- | --- | --- |
| [`src/game/XCollisionMask.pas`](../src/game/XCollisionMask.pas) + [`src/game/XWorld.pas`](../src/game/XWorld.pas) | The `TPathDataThread` pathfinding worker called **`Sleep(300)`** when idle **and after every 5 units**, and performed a double `Synchronize` per completed path, stalling both the main thread and queued units. | Removed `Sleep(300)` and double `Synchronize` completely. Introduced native Win32 **`CreateEvent` / `SetEvent`** primitives (`FWakeEvent`, `FIdleEvent`) with **`< 0.05 ms`** wake latency and batched main-thread result flushing via **`FlushCompletedPaths`** (`FAST_UNIT_RESPONSE_WIN64`). |
| [`src/game/XPlayer.pas`](../src/game/XPlayer.pas) | `TXProgressPlayers` called `Sleep(1)` / `Sleep(10)` + `Synchronize`, adding up to ~140 ms of parasitic latency to player order/state updates. | Bypassed the sleeping `TXProgressPlayers` + `Synchronize` hop when `FastUnitResponse` is enabled, saving ~140 ms of input latency. |
| [`src/game/XGameObject.pas`](../src/game/XGameObject.pas) | Upon receiving a new command, a unit waited for its active `FStateInterval` timer to expire before transitioning states. | Instant `FStateInterval` wake-up on player commands in single-player. **Replays and multiplayer strictly preserve original timing (100% lockstep determinism).** |
| [`src/game/XPath.pas`](../src/game/XPath.pas) + [`src/engine_ext/XPathfindMT.pas`](../src/engine_ext/XPathfindMT.pas) | `TXAStarList` scanned linearly for minimum `F = G + H` and zero-cleared large arrays on every A* query. | Replaced `TXAStarList` with a binary heap (`HeapPush` / `HeapPop`), flat arrays, and generation counters — **50–200×** faster A*; integrated the multithreaded pathfinder [`XPathfindMT.pas`](../src/engine_ext/XPathfindMT.pas) (up to **19.58×** scaling on multi-core CPUs). |
| [`src/game/XWorld.pas`](../src/game/XWorld.pas), [`src/game/XMap.pas`](../src/game/XMap.pas), [`src/game/XAIRegion.pas`](../src/game/XAIRegion.pas), [`src/game/XTrackNode.pas`](../src/game/XTrackNode.pas), [`src/game/XGroup.pas`](../src/game/XGroup.pas), [`src/game/XBehaviours.pas`](../src/game/XBehaviours.pas) | Linear name lookups (`GetTrackNodeByName`), redundant cell-occupancy rebuilds, 32-bit casts, and heavy RTTI/string checks inside hot simulation loops. | Indexed fast track-node lookups preserving exact first-match semantics, early-out passability change checks in `XWorld`, and hot-loop optimizations across `XMap`, `XAIRegion`, `XGroup`, and `XBehaviours`. |

---

## 6. Graphics, Renderer, and FPS Optimizations

Most optimizations in this section were guided by **live CPU sampling profiles** of real matches collected with [`tools/profile_win64_perf.py`](../tools/profile_win64_perf.py) (commits `d64cbae9e` and `004edb5c1`).

### Main Frame Loop and OpenGL Context

- **[`OSWCadencer.pas`](../src/framework/OSWCadencer.pas) + [`OSWWin32Viewer.pas`](../src/framework/OSWWin32Viewer.pas) + [`OSWFullScreenViewer.pas`](../src/framework/OSWFullScreenViewer.pas):**
  - Eliminated the 15 ms `SetTimer` cadence and constant main-thread parking in `NtUserMsgWaitForMultipleObjectsEx` (which consumed most of the frame budget on >60 Hz displays).
  - Switched the main loop to a hot `PostTick` driven by `OnAppIdle` (`AsFirst = True`, `Done := False`), yielding periodically to `TApplication.Idle` every `100 ms` for `ReleaseComponents` and `ProcessAsyncCallQueue`.
  - Enforced a strict **1:1 simulation → render loop** via `FlushPendingViewerPaints` (eliminating double repaints with 1000 Hz gaming mice), coalescing duplicate `NotifyChange` notifications within a tick and caching `HWND`.
- **[`OSWWin32Context.pas`](../src/framework/OSWWin32Context.pas):**
  - Removed the forced **`wglMakeCurrent(0, 0)`** context unbind at the end of every frame (which triggered expensive driver flushes and rebinds on NVIDIA/AMD).
  - Eliminated redundant per-frame `ReadContextExtensions` (`GL_EXTENSIONS` parsing) calls — saving **~17% total CPU time**.

### Fog of War (`XFOWRender`) — Reduced from 18–45% to ~1% CPU

- **[`src/game/XFOWRender.pas`](../src/game/XFOWRender.pas):**
  - Converted visibility grids to contiguous flat arrays.
  - Precomputed a **`65×65` distance lookup table** (`InitFowDistLUT`), eliminating tens of thousands of `Sqrt` and squaring operations per frame.
  - Added active **dirty-rectangle** tracking to update only modified regions instead of repainting the entire map.
  - Replaced quadratic smoothing passes with a **`3×3` sliding window** — cutting Fog of War CPU usage from **18–45% down to ~1%**.
  - Added optional culling support for fully unexplored sectors.

### Unit Batching, Skinning, Shadows, Minimap, and OpenGL State Cache

| Module | Optimization |
| --- | --- |
| [`src/game/XLODActor.pas`](../src/game/XLODActor.pas) | Added a **1024-slot skinning cache** (`cPoolSkinCacheSize = 1024`, `FastPoolSkinnedFrameToDrawArrays` / `FastPoolSkinnedLerpFrameToDrawArrays`) to reuse animation poses across identical units in the same frame; quadrupled the vertex batch flush threshold from `65,000` to **`262,144` vertices** (`cPoolBatchFlushVertices`). |
| [`src/game/XMiniMap.pas`](../src/game/XMiniMap.pas) | Batched minimap unit dots/markers and overlays into single **`glDrawArrays`** calls instead of thousands of individual `glBegin`/`glEnd` pairs. |
| [`src/framework/OSWState.pas`](../src/framework/OSWState.pas) | Removed synchronous driver-stalling **`glGetFloatv`** queries from the hot render path; cached OpenGL state and material parameters (`Emission`/`Ambient`/`Diffuse`/`Specular`). |
| [`src/game/XLightShader.pas`](../src/game/XLightShader.pas) | Cached shader programs, uniform locations, and `TXDynamicUniforms` values (eliminating redundant `glUniform*` calls and string comparisons every frame). |
| [`src/game/XSpacePartition.pas`](../src/game/XSpacePartition.pas) | Precomputed `FIsGameObject` / `FIsDecal` boolean flags on `TXSpaceChild` nodes to avoid thousands of per-frame RTTI `is TXGameObject` / `is TXDecal` checks; switched to direct `List^[I]` indexing instead of virtual `Get(I)`; accelerated `DoRenderMatPool` / `DoRenderMeshPool` / `DoRenderDecalPool` traversal. |
| [`src/framework/OSWScene.pas`](../src/framework/OSWScene.pas) | Marked hot methods `inline` (`MatrixAsAddress`, `AbsolutePositionAsAddress`, `Get`, `GetCount`, `IsUpdating`, `GetBehaviour`, `GetEffect`), replacing virtual dispatches with direct `FParent.ClassType = TOSWSceneRootObject` and `FCount > 0` checks. |
| [`src/game/XShadowMap.pas`](../src/game/XShadowMap.pas), [`src/game/XRenderer.pas`](../src/game/XRenderer.pas), [`src/framework/OSWTexture.pas`](../src/framework/OSWTexture.pas), [`src/game/XPHDR.pas`](../src/game/XPHDR.pas), [`src/framework/OSWOpenGLTokens.pas`](../src/framework/OSWOpenGLTokens.pas) | Cached shadow-pass states and texture bindings; wired end-of-frame hooks for the live overlay (`XReplayLiveOverlay`) and settings panel (`XNativeSettingsInjector`); fixed 64-bit OpenGL types (`GLintptr`/`GLsizeiptr`, `GLsync`, `HPBUFFERARB`) and `XPHDR`/`XShadowMap` for Win64. *(Core `XShaderLOD.pas` and `XLODProxyActor.pas` remain fully ABI-compatible and benefit directly from the accelerated `XSpacePartition`/`XLODActor`/`XLightShader` paths.)* |

---

## 7. Map Loading, Patterns, Serializer, and Asset Streaming Optimizations

| Module | Original Issue | Implemented Optimization |
| --- | --- | --- |
| [`src/game/XPattern.pas`](../src/game/XPattern.pas) | `pattern.lib` (~30 MB) was parsed **3 times** during loading, all binary `.pattern` masks were read synchronously upfront, and pattern lookups were linear. | **Single-pass `pattern.lib` loader** (parses `Objects`/`Decals`/`Waters` in one scan), **lazy on-demand `.pattern` loading** (`LoadBin` inside `GetMaskValue`), and an **`O(1)` FNV-1a hash index** over pattern names. |
| [`src/game/XTerrain.pas`](../src/game/XTerrain.pas) | Map generation executed up to **~320,000 no-op cliff/proxy quad rebuilds** on empty cells and computed height bounds inefficiently. | Fast empty-cliff rejection (`IsCellEmptyCliff`, `CellCliffBlockID`), eliminating ~320,000 redundant `UpdateCliffProxy` calls, plus accelerated `GetMinMaxHeightInQuad`. |
| [`src/framework/OSWSerializer.pas`](../src/framework/OSWSerializer.pas) | Section and child-field lookups in text/binary structures used linear scans with string comparisons. | Case-insensitive hash indices (`SerializerHashCI`, `InsertSectionIntoHash`, `InsertChildIntoHash`) — **38–75×** faster structure lookup and loading. |
| [`src/framework/OSWPak.pas`](../src/framework/OSWPak.pas) | Linear scan across `.pak` archive tables of contents on every asset lookup. | `PakHashAsciiCI` hash index over archive directories — **15–35×** faster resource lookup. |
| [`src/framework/OSWGeometry.pas`](../src/framework/OSWGeometry.pas) | 144 legacy 32-bit x86 `asm` blocks. | Rewritten into clean 64-bit Pascal with **255 `inline;` directives** — FPC 3.2.2 `-O3` emits direct scalar **SSE2** instructions with zero call overhead. |
| [`src/framework/OSWBitmapFont.pas`](../src/framework/OSWBitmapFont.pas) | Text formatting tags (`%tag(...)%`) were parsed with a heavy regex engine allocating on every HUD string. | Replaced with a dedicated **zero-allocation tag parser**. |
| [`src/game/XDScriptMisc.pas`](../src/game/XDScriptMisc.pas) + [`src/game/XCastleGenerator.pas`](../src/game/XCastleGenerator.pas) | Per-pixel map and castle image access went through slow GDI `Canvas.Pixels[x, y]`. | Switched to direct raster memory access (`TBitmap.RawImage` with timely GDI canvas sync). |
| [`src/framework/OSWFileOSS.pas`](../src/framework/OSWFileOSS.pas), [`src/framework/OSWFileStream.pas`](../src/framework/OSWFileStream.pas), [`src/framework/OSWGraphics.pas`](../src/framework/OSWGraphics.pas), [`src/framework/OSWApplicationFileIO.pas`](../src/framework/OSWApplicationFileIO.pas) | Many tiny stream reads and no VFS RAM cache on Win64. | Buffered `.oss`/stream/texture reads; integrated the 64-bit zero-copy RAM asset cache [`XAssetCache.pas`](../src/engine_ext/XAssetCache.pas) into `OSWApplicationFileIO.pas` (1 GB default budget on Win64). |

---

## 8. Audio (Bit-Accurate 64-Bit OpenAL Soft)

Stock *Cossacks 3* (Win32) used legacy Creative Labs `OpenAL32.dll` (1.1) and 32-bit `fmod.dll`, while all 325 game `.ogg` assets are 100% stereo tracks mastered for direct stereo panpot mixing.

| Module / File | Implemented Change |
| --- | --- |
| [`src/vendor/glscene-audio/openal.pas`](../src/vendor/glscene-audio/openal.pas) | Added OpenAL Soft extension constants and context configuration (`ALC_HRTF_SOFT`, `ALC_HRTF_STATUS_SOFT`, `ALC_OUTPUT_LIMITER_SOFT = 1`, `ALC_STEREO_HRTF_SOFT`). Explicitly disables automatic KEMAR HRTF on context creation (which muffled and phase-distorted stereo music/UI/SFX on headphones) and enables a transparent output limiter to prevent clipping during large battles. |
| `alsoft.ini` (generated by [`tools/fetch_win64_runtime_dlls.py`](../tools/fetch_win64_runtime_dlls.py), [`tools/run_win64_sandbox.py`](../tools/run_win64_sandbox.py), and [`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas)) | Clean OpenAL Soft profile: `stereo-mode = speakers`, `stereo-encoding = panpot`, `hrtf = false`, `output-limiter = true`, `sources = 256`. |
| [`src/framework/OSWSMOpenAL.pas`](../src/framework/OSWSMOpenAL.pas) + [`src/framework/OSWSoundFileObjects.pas`](../src/framework/OSWSoundFileObjects.pas) | Raised simultaneous channel limit from 32 to **128 stereo sources** (`OAL64_DEFAULT_MAX_CHANNELS = 128`) with safe driver-limit probing; cleared OpenAL error flags without leaking unthrown `Exception` objects; muted sources prior to playback start to eliminate startup pops on asynchronous WASAPI streams; fixed `.ogg` buffer and `EOF` handling. |
| [`src/game/XSound.pas`](../src/game/XSound.pas) + [`src/vendor/glscene-audio/oggvorbis.pas`](../src/vendor/glscene-audio/oggvorbis.pas) | Completely blocked 32-bit `fmod.dll` load attempts on Win64 (routing cleanly to OpenAL Soft x64); fixed ambient stream cadence at high FPS (>60 Hz) and 64-bit `oggvorbis` C-ABI signatures. |
| **Fidelity verification** | Automated decode-and-render comparison against the Win32 reference achieves **`DiffRMS = 0.5`**, with **`325 / 325`** game `.ogg` assets passing cleanly without errors or clicks. |

---

## 9. Replay System, Authentic *Cossacks 3* UI, and Port Settings

### Stutter-Free Bidirectional Replay Scrubbing

- **[`src/engine_ext/XReplayScrubber.pas`](../src/engine_ext/XReplayScrubber.pas) + [`src/game/XRecordManager.pas`](../src/game/XRecordManager.pas) + [`src/game/XProject.pas`](../src/game/XProject.pas):**
  - **Instant rewind and fast-forward** (`-10s`, `-30s`, timeline click/drag scrubbing, single-tick stepping `±1` tick, playback speeds `0.25×..32×`, pause/resume).
  - **Dynamic snapshots (`FReplayFastDynamicSnapshot`, `DynamicOnly = True`):** keyframe capture and restore skip immutable terrain/map static geometry, cutting restore time from seconds to milliseconds.
  - **Background compression without frame hitches (`AddKeyframeStreamAsync` / `AddKeyframeOwnedStreamAsync`):** pure-Pascal **FastLZ + RLE** (`~5.48×` compression ratio) plus dual **CRC32** verification execute on a dedicated worker thread, keeping the main game loop stutter-free.
  - **64-bit FNV-1a state hash (`StateHash: QWord`):** computed for every keyframe as the foundation for out-of-sync (OOS) detection and **multiplayer auto-resync**.
  - **Real-time capture cooldown (`ReplaySnapshotMinRealSec`, default `25 s`):** prevents snapshot flooding during `8×`–`32×` fast-forward.
  - **Manual snapshots (`RequestManualReplaySnapshot` / "Snapshot" button):** lets players bookmark key battle moments on demand.
  - **Adaptive memory thinning (`TKeyframeStore`):** upon reaching the memory cap (default `48` snapshots / `512 MB` on Win64), preserves the start anchor (`Tick 0`) and latest frame while progressively thinning intermediate keyframes (`15s → 30s → 60s`), keeping multi-hour matches scrubbable end-to-end.

### Authentic *Cossacks 3* Native UI, FPS HUD, and "Win64 Port Settings" Panel

- **[`src/engine_ext/XReplayLiveOverlay.pas`](../src/engine_ext/XReplayLiveOverlay.pas):**
  - Built-in OpenGL 2D UI renderer styled authentically after *Cossacks 3*: cached GDI TrueType **`Georgia`** font (13px / 15px / 19px Bold) with full **Cyrillic/Unicode glyph coverage** and **tabular numerals** (preventing horizontal jitter), procedural aged-parchment and dark-oak textures, forged bronze-steel frames, and leather buttons.
  - **Zero-jitter FPS / Perf HUD:** text updates throttled to **`250 ms`** intervals (modes: Off / `FPS` / `FPS + ms + RAM`, selectable across all 4 screen corners).
  - **Collapsible replay control bar:** timeline with captured keyframe markers, click/drag scrubbing, `-30s`/`-10s`/`Pause`/`+10s`/`Snapshot` buttons, playback speed selector, and collapse toggle (`ReplayOverlayCollapsed`).
- **[`src/engine_ext/XNativeSettingsInjector.pas`](../src/engine_ext/XNativeSettingsInjector.pas):**
  - Accurately detects the game's native settings screen (`IsNativeSettingsOpen`: GUI element `'Settings'` and its child `'main'` dialog) and docks a parchment **"Win64 Port Settings"** side panel seamlessly alongside it, plus an instant **`F10`** hotkey anywhere in-game.
  - 10 live toggles directly in-game: Borderless Fullscreen, FPS HUD mode, FPS HUD corner, Fast Unit Response, auto replay snapshots, snapshot interval, replay overlay bar, `XScriptJIT64`, VSync (Off/On/Adaptive), and FPS cap.
- **[`src/engine_ext/XPortSettings.pas`](../src/engine_ext/XPortSettings.pas) + [`src/game/frmConfig.pas`](../src/game/frmConfig.pas) + [`scripts/CONFIG_COSSACKS64.bat`](../scripts/CONFIG_COSSACKS64.bat):**
  - Centralized `TPortSettings` store with polyglot-compatible persistence in **`cossacks64.ini`** (preserves native *Cossacks 3* `section.begin ... section.end` blocks alongside `[Win64Port]`, syncs `[FastBoot] SkipHelloScreen`, and automatically regenerates `alsoft.ini` whenever audio settings change).
  - Extended pre-launch configurator `frmConfig` and [`scripts/CONFIG_COSSACKS64.bat`](../scripts/CONFIG_COSSACKS64.bat) launcher for configuring port options before entering the game.

---

## 10. Developer Tooling, Sandbox, and Diagnostics (`tools/`)

| Tool / Script | Purpose & Key Features |
| --- | --- |
| [`tools/build_win64.py`](../tools/build_win64.py) | Builds `src/engine.dpr` using the local **FPC 3.2.2 + Lazarus 3.8 LCL** toolchain (`.local/fpc64`, without polluting global `PATH`) into `.local/build_win64/exe/cossacks64.exe` (`-O3`, `-Xm` `.map` generation, `--clean`, `--opt 0..3`, `--debug`, `--json` diagnostics). |
| [`tools/build_standalone.py`](../tools/build_standalone.py) | Single-command Win32 build of `src/engine.dpr` via `DCC32.EXE` in ~7 s + automatic VCL `Graphics.pas` (`BI_RGB`) patch + **11/11** PE verification checks (`--verify-pe`, `--map`, `--incremental`, `--json`). |
| [`tools/run_win64_sandbox.py`](../tools/run_win64_sandbox.py) | Launches `cossacks64.exe` in an isolated sandbox over an installed game copy via **NTFS junctions** (safe cleanup via `rmdir` only, never modifying the Steam install or user `Documents\cossacks`), auto-generates `alsoft.ini`, performs two-way replay sync, supports `--smoke` and `--diag-smoke`, captures screenshots, and parses runtime logs. |
| [`tools/run_win32_sandbox.py`](../tools/run_win32_sandbox.py) | Matching isolated sandbox runner for verifying the Win32 standalone build (`cossacks.exe`) and comparing Win32 ↔ Win64 parity. |
| [`tools/profile_win64_perf.py`](../tools/profile_win64_perf.py) | **Read-only live CPU sampling profiler** written in pure Python + Win32 `ctypes`: attaches to a running process (`--pid`) with strictly `PROCESS_QUERY_INFORMATION \| PROCESS_VM_READ`, samples `RIP` and call stacks on the main and worker threads, resolves exact ASLR-adjusted symbols against `.local/build_win64/exe/cossacks64.map`, and outputs hot-subsystem reports/JSON (also supports `--launch-sandbox` and `--self-test`). |
| [`tools/test_engine_suite.py`](../tools/test_engine_suite.py) | Unified automated test suite covering Win32, Win64, and dual-target self-tests across `src/engine_ext/` (`--all --strict-win64-engine`). |
| [`tools/bench_engine.py`](../tools/bench_engine.py) | Automated microbenchmark and stress-test harness for all `engine_ext` modules (Win64 and Win32). |
| [`tools/configure_engine.py`](../tools/configure_engine.py) | INI preset configurator (`potato`, `balanced`, `ultra`, `esports`, `replay`, and automation presets). |
| [`tools/fetch_win64_runtime_dlls.py`](../tools/fetch_win64_runtime_dlls.py) | Downloads and verifies 64-bit runtime libraries (`OpenAL32.dll` / OpenAL Soft x64, `libogg`, `libvorbis`, `libvorbisfile`, plus `alsoft.ini` generation and validation). |
| [`tools/install_steam_win64.py`](../tools/install_steam_win64.py) · [`scripts/INSTALL_TO_STEAM.bat`](../scripts/INSTALL_TO_STEAM.bat) · [`scripts/RESTORE_STEAM_ORIGINAL.bat`](../scripts/RESTORE_STEAM_ORIGINAL.bat) | Safe, fully reversible Steam integration for the Win64 build: backs up the stock Win32 `cossacks.exe` to `cossacks.exe.steam_backup`, stages 64-bit `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, `vorbisfile.dll`, `alsoft.ini`, and `steam_api64.dll` inside an isolated `win64\` subfolder (leaving 32-bit DLLs, `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/`, and `mods/` untouched), and installs Win64 `cossacks.exe` so the Steam **Play** button launches 64-bit natively (1-second rollback via `scripts/RESTORE_STEAM_ORIGINAL.bat`). |
| [`scripts/PLAY_COSSACKS64.bat`](../scripts/PLAY_COSSACKS64.bat) · [`scripts/PLAY_COSSACKS32.bat`](../scripts/PLAY_COSSACKS32.bat) · [`scripts/CONFIG_COSSACKS64.bat`](../scripts/CONFIG_COSSACKS64.bat) | Convenience Windows launchers in `scripts/` for instant Win64 sandbox launch, Win32 sandbox launch, and the port configuration tool. |

---

## 11. New Modules in `src/engine_ext/` (26 Modules)

All modules are written in clean Object Pascal targeting both **FPC 3.2.2 (`x86_64-win64`, `-Mdelphi`)** and **Delphi 7.1 (`i386-win32`)** (with lightweight Win32 stubs for Win64-specific modules).

| # | Module | Lines | Purpose | Integration Status |
| :-: | --- | --: | --- | --- |
| 1 | [`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas) | 8,017 | Native x86-64 JIT compiler for script bytecode (65 opcodes, 20 peephole fusions, 17 SSE2/x64 math intrinsics, 15 fast host dispatchers, raw-local analysis, up to 41× speedup) | **Integrated & enabled by default** (`dsProgram`, `XProject`) |
| 2 | [`XScriptBytecodeVM.pas`](../src/engine_ext/XScriptBytecodeVM.pas) | 5,342 | Portable 64-bit register/stack bytecode VM (65 opcodes, `O(1)` `IsBytecodeEntryPoint`, 11+ string opcodes, 256 KB bump arena, `FastScalarCall`, `173.9M` ops/s) | **Integrated** (`dsCompiler`, `dsProgram`, `XDMScript`, `XStateMachine`) |
| 3 | [`XReplayScrubber.pas`](../src/engine_ext/XReplayScrubber.pas) | 4,434 | Bidirectional replay scrubbing, background-thread FastLZ+RLE compression, 64-bit FNV-1a `StateHash`, dynamic snapshots, adaptive thinning, and bookmarks | **Integrated** (`XRecordManager`, `XProject`) |
| 4 | [`XReplayLiveOverlay.pas`](../src/engine_ext/XReplayLiveOverlay.pas) | 3,916 | Authentic *Cossacks 3* OpenGL 2D UI engine (`Georgia` Unicode/Cyrillic + tabular digits, parchment/oak textures), zero-jitter FPS HUD (`250 ms`), and collapsible replay bar | **Integrated** (`XProject`, `XRenderer`) |
| 5 | [`XFastBoot.pas`](../src/engine_ext/XFastBoot.pas) | 3,636 | Binary VFS/PAK index cache `'C3BC'` (`50k` entries in `8.76 ms`) + 8-thread asset preloader (`607.9 MiB/s`) | Ready & tested (dual-target PASS) |
| 6 | [`XSpatialGridFast.pas`](../src/engine_ext/XSpatialGridFast.pas) | 3,242 | Zero-alloc flat SoA spatial grid (`20k` units in `0.121 ms`, `63.5×` faster) + time-sliced AI scheduler `TAIBudgetScheduler` | Ready & tested (dual-target PASS) |
| 7 | [`XReplayHudController.pas`](../src/engine_ext/XReplayHudController.pas) | 3,206 | Pro-style Replay Observer HUD (F1–F8 tabs: economy, army, POV, graphs, player comparisons) | Ready & tested (dual-target PASS) |
| 8 | [`XAssetCache.pas`](../src/engine_ext/XAssetCache.pas) | 3,066 | Thread-safe 64-bit LRU VFS RAM asset cache with zero-copy read streams (up to `64 GiB`, `3.64M ops/s`) | **Integrated** (`OSWApplicationFileIO`) |
| 9 | [`XFastFowTerrain.pas`](../src/engine_ext/XFastFowTerrain.pas) | 2,847 | SWAR `GL_R8` Fog of War accelerator (`0.260 ms/frame`) and chunked terrain cache (`5.3 µs/chunk`) | Ready & tested (dual-target PASS) |
| 10 | [`XInputModern.pas`](../src/engine_ext/XInputModern.pas) | 2,796 | Modern RTS input layer: QWER Grid hotkeys, SC2 steal-groups, quick-cast, and key remapping | Ready & tested (dual-target PASS) |
| 11 | [`XHardwareScaler.pas`](../src/engine_ext/XHardwareScaler.pas) | 2,779 | Automatic graphics quality auto-tuner (integrated GPUs to 4K 240 Hz RTX) with anti-flicker dynamic scaling | Ready & tested (dual-target PASS) |
| 12 | [`XModBridgeAPI.pas`](../src/engine_ext/XModBridgeAPI.pas) | 2,724 | 60 Hz Named-Pipe JSON-RPC external automation / native mod IPC bridge and C-ABI interface | Ready & tested (dual-target PASS) |
| 13 | [`XBatchRenderer.pas`](../src/engine_ext/XBatchRenderer.pas) | 2,580 | 64-byte GPU instancing pipeline (`TUnitInstanceData`), 6-plane frustum culling, and LOD grouping (`20k` units in `0.791 ms`, `201×` fewer draw calls) | Ready for unit GPU instancing phase (dual-target PASS) |
| 14 | [`XAudioModern.pas`](../src/engine_ext/XAudioModern.pas) | 2,409 | OpenAL Soft mixer manager (128–256 voices, priority voice-stealing, smooth Alt-Tab fades, and voice ducking) | Ready & tested (dual-target PASS) |
| 15 | [`XPathfindMT.pas`](../src/engine_ext/XPathfindMT.pas) | 2,329 | Multithreaded JPS / A* pathfinding worker pool (`19.58×`, `7,747 paths/s`) with bit-exact Win32 == Win64 determinism | **Integrated** (`XPath`) |
| 16 | [`XDesyncInspector.pas`](../src/engine_ext/XDesyncInspector.pas) | 2,320 | Per-tick out-of-sync detector (FNV64 + CRC32) with subsystem fault attribution | Ready & tested (dual-target PASS) |
| 17 | [`XPerfProfiler.pas`](../src/engine_ext/XPerfProfiler.pas) | 2,316 | Built-in instrumented profiler with Perfetto JSON export (`62 ns/pair`) | Ready & tested (dual-target PASS) |
| 18 | [`XModManager.pas`](../src/engine_ext/XModManager.pas) | 2,254 | Mod manager: dependency graph, load order resolution, conflict detection, and overlay sandboxing | Ready & tested (dual-target PASS) |
| 19 | [`XEngineExtHub.pas`](../src/engine_ext/XEngineExtHub.pas) | 2,161 | Unified extension lifecycle and INI configuration coordinator (`0` leaked bytes under `HeapTrc`) | Ready & tested (dual-target PASS) |
| 20 | [`XScriptHandleTable.pas`](../src/engine_ext/XScriptHandleTable.pas) | 1,807 | Generational 31-bit handle table safely bridging 64-bit pointers to 32-bit script `Integer` handles (`12 ns/op`) | **Integrated engine-wide** (`37` core & script units) |
| 21 | [`XCrashGuard.pas`](../src/engine_ext/XCrashGuard.pas) | 1,792 | Unhandled exception interceptor and `dbghelp.dll` MiniDump + diagnostic log generator (`logs/`) | **Integrated** (`engine.dpr`) |
| 22 | [`XCameraModern.pas`](../src/engine_ext/XCameraModern.pas) | 1,387 | Smooth camera with unlocked zoom altitude (up to `8000`) and ultrawide Hor+ FOV | **Integrated** (`XCamera`) |
| 23 | [`XDisplayModern.pas`](../src/engine_ext/XDisplayModern.pas) | 1,337 | Per-Monitor v2 DPI, instant Borderless Fullscreen, and hybrid QPC frame pacer | **Integrated** (`engine.dpr`, `WinMain`) |
| 24 | [`XNativeSettingsInjector.pas`](../src/engine_ext/XNativeSettingsInjector.pas) | 892 | Native parchment "Win64 Port Settings" side panel docked inside the `'Settings'` screen + `F10` toggle | **Integrated** (`XProject`, `XRenderer`) |
| 25 | [`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas) | 878 | Centralized Win64 port settings (`cossacks64.ini`, `[Win64Port]`, `[FastBoot]`, `alsoft.ini` sync) | **Integrated** (`WinMain`, `frmConfig`, `XProject`, `XRecordManager`, `XCollisionMask`, `XGameObject`, `XPlayer`) |
| 26 | [`XScriptWin64FFI.pas`](../src/engine_ext/XScriptWin64FFI.pas) | 744 | Microsoft x64 ABI FFI trampoline for all `4,854` `XDScript*` + `18` `dsTypeString` `stdcall` callbacks (up to 32 ABI slots) | **Integrated** (`dsCompiler`, `XScriptBytecodeVM`, `XScriptJIT64`) |

### Recent Engine Upgrades (GPU Instancing, Terrain VBOs, Steamworks x64 & Map Generation)

- **GPU Hardware Instancing inside native `TXLightShader` GLSL shaders and streaming VBOs ([`XGPUInstancer.pas`](../src/engine_ext/XGPUInstancer.pas), [`XLightShader.pas`](../src/game/XLightShader.pas), [`XLODActor.pas`](../src/game/XLODActor.pas), [`XSpacePartition.pas`](../src/game/XSpacePartition.pas)):**
  - New module `XGPUInstancer.pas`: static GPU VBO+IBO cache (32-byte aligned vertices + optional companion vertex-color VBO `ColorVboId` for trees), hardware instance batcher built on `glDrawElementsInstanced` + `glVertexAttribDivisor` (strictly on attribute locations `4..7` to avoid conflicts with `gl_Vertex`/`gl_Normal`/`gl_Color`/`gl_MultiTexCoord0`), a 4-slot ring-buffered `GL_STREAM_DRAW` streaming VBO (`GpuStreamDrawPooledArrays` in `EndPoolRenderDrawArrays`), and strict OpenGL state save/restore.
  - Automatic instanced vertex-shader variant generation in `TXCustomShader` (`GenerateInstancedVertexSource` + `GetOrCreateInstancedProgram` + `UploadInstancedUniforms` with exact cofactor `_instNormalMat()` and untouched original fragment shaders): **100% of trees (`tree.pvl/ppl.id6` with `GotColors`), rocks/props, and buildings (`build.pvl/ppl.sm.id7` grouped by nation `custColor` while preserving child flags/smoke)** render via `glDrawElementsInstanced` batches (cutting draw calls by 95–99%).
  - Supports both `TXGameObject` (`FActor: TXLODProxyActor`) and standalone `TXLODProxyActor` instances inside `TXSpacePartition.DoRenderMatPool`.
- **Static GPU VBOs for terrain ([`XHeightField.pas`](../src/game/XHeightField.pas)):**
  - Replaced legacy OpenGL 1.1 display lists (`glNewList`/`glCallList`) with native `TOSWVBOArrayBufferHandle` buffers (`DetailVBO` at 56 B/vertex + `DepthVBO` at 48 B/vertex), preserving multitexturing, cliff normals, and strict OpenGL state isolation, plus geometric `AddQuad` growth and 8× fewer `GetCliffProxy` calls.
- **Far-zoom clipping and blue-fog fix ([`XProject.pas`](../src/game/XProject.pas), [`XEnvironment.pas`](../src/game/XEnvironment.pas), [`XFOWRender.pas`](../src/game/XFOWRender.pas)):**
  - `ExtendedCameraZoom` synchronously scales `Cam.DepthOfView` and `FogStart`/`FogEnd`/`GL_FOG_DENSITY` inside `TXEnvironment.DoUpdate` + `ApplyFog(False)` in `TXEnvironment.DoRender`.
  - `TOSWFOWRender.BuildList` disables `stFog` while drawing the black Fog of War shroud so unexplored map areas stay pitch-black rather than turning blue at any zoom level.
- **Bit-exact in-RAM replay scrubbing and 1440p/4K UI scaling ([`XProject.pas`](../src/game/XProject.pas), [`XRecordManager.pas`](../src/game/XRecordManager.pas), [`XReplayLiveOverlay.pas`](../src/engine_ext/XReplayLiveOverlay.pas)):**
  - Dynamic snapshots always capture and restore `DMScript` (`FastDynScriptBegin..End`), the exact `SpacePartition` UID table (`FUniqueObjects.Count`, `FUniqNullIndex`, `FUseUniqNullIndex`, `FUniqIdCounter`), and `DateTimeManager` (`ReplaySnapMetaBegin..End`), completely eliminating `created invalid uid` errors and `EAccessViolation` on rewind.
  - Synchronously flushes `PathDataThreadClean`, `FDestructionQueue`, and `FQueuedPackages` before restoring a snapshot.
  - The replay bar (`840×78` base → `1120×104` at 1440p, `1260×117` at 4K) and FPS badge automatically scale cleanly for high-DPI displays.
- **Deterministic 60× map generation speedup (zero disk caches, [`XDScriptMap.pas`](../src/game/XDScriptMap.pas), [`XDScriptMisc.pas`](../src/game/XDScriptMisc.pas), [`XMapGenerator.pas`](../src/game/XMapGenerator.pas)):**
  - `DScriptMapDrawCollision`: batched `UpdateRectPathCellChanged` instead of 256× redundant updates per 16×16 block (**~256× speedup** during map clearing, eliminating 417M wasted passes) plus a fast path for `radius <= 1`.
  - `DScriptGetBitmapPixel`/`SetBitmapPixel`: 4-slot direct raw-pixel pointer cache + `gByteToUnitSingle` LUT (removing per-pixel `try..except`, `SRWLOCK`, and GDI `GetDIBits` across 3–4M pixels).
  - Optimized `DScriptGetMapCollisionTag`/`InRadius` (6.4–15M calls), `DScriptMapGetTileIndexByTileBlock` (O(1) 64-slot cache replacing 25–50M `SameText` calls), `CopyTileMapToTerrain`/`MapReplaceTiles` (eliminating 1.6M bogus `DoRayCast` calls), zero-alloc `StrPos`/`IntToStr`, and faster `GenerateHills`/`GenerateAngleMap`/`MakeThermalErosion`.
- **Native 64-bit Steamworks bridge (`steam_api64.dll`), Steam Workshop, side-by-side `win64\` Steam integration, and multi-core worker pool ([`XSteamStub64.pas`](../src/compat/XSteamStub64.pas), [`steamwrap.pas`](../src/game/steamwrap.pas), [`OSWSMOpenAL.pas`](../src/framework/OSWSMOpenAL.pas), [`XBatchRenderer.pas`](../src/engine_ext/XBatchRenderer.pas)):**
  - `XSteamStub64.pas` + `steamwrap.pas`: dynamically loads `win64\steam_api64.dll` (AppID `333420` via in-memory environment variables, live integration with `steamclient64.dll` and the 64-bit `gameoverlayrenderer64.dll` overlay, with seamless offline fallback when the DLL is absent). `BindSteamWrapStubs` binds all **171** Steamworks entry points (`0` unbound out of `152` used by the game), including `SteamUser_GetAuthSessionTicket`/`BeginAuthSession`, full `SteamUGC` (`RequestUGCDetails`, `SubscribeItem`, `UnsubscribeItem`, `GetItemInstallInfo` with `Folder` buffer zeroing), `SteamFriends`, `SteamUserStats`, `SteamMatchmaking`, `SteamNetworking`, `SteamApps`, and `SteamAppList` — eliminating `EAccessViolation` crashes in `SteamPrepareWorkshop` and Steam Workshop mod loading.
  - `OSWSMOpenAL.pas`: prioritizes 64-bit `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, and `vorbisfile.dll` inside `win64\` next to the executable with PE AMD64 (`0x8664`) validation and automatic `ALSOFT_CONF` routing to `win64\alsoft.ini` — allowing Win64 `cossacks.exe` to run directly inside the Steam directory without colliding with 32-bit stock DLLs or tools (`editor.exe`, `modman.exe`).
  - `XBatchRenderer.pas`: persistent multi-core `TFrameWorkerPool` (`FramePoolParallelFor`, up to 9 worker threads, **~4 µs** wake latency, `30/30` tests PASS on both Win64 and Win32).
- **Material, ShaderLOD, ProxyActor, Terrain MinMax, and 2D SAT optimizations (`OSWTexture.pas`, `XShaderLOD.pas`, `XLODProxyActor.pas`, `XTerrain.pas`, `XSpacePartition.pas`):**
  - `OSWTexture.pas`: eliminated redundant `Disable/Enable(stAlphaTest)` toggles on trees/foliage and 18 unnecessary fixed-function GL calls in `TOSWShaderTexEx.Apply/UnApply` when GLSL shaders are active.
  - `XShaderLOD.pas` and `XLODProxyActor.pas`: flattened a 5-level pointer chase in `ToPoolFast*` and skipped redundant animation updates for static trees and buildings.
  - `XTerrain.pas`: 2-slot LRU cache in `GetMinMaxHeightInQuad` (`FarQuad` + `VisibleQuad`) with direct `BlockBounds` traversal (`4.37% → ~0%` CPU).
  - `XSpacePartition.pas` + `XFOWRender.pas`: exact 2D SAT sector test (`TFastQuad2D`), linear sector memory traversal, inlined `FastListAdd`/`FastAddShaderLOD*`, `FCachedInsideFrustum` cache, and safe culling of completely unexplored black sectors (+2/+4 cell safety margin).
- **Engine Script API (`OC3_*`), Additive Script Hook Loader, Bundled Native Script Mod (`oc3_mods/oc3_core_ui`), Built-in Engine Mods, and Clean-Slate Live Mod Hot-Reload ([`XDScriptOC3.pas`](../src/game/XDScriptOC3.pas), [`XScriptModHooks.pas`](../src/engine_ext/XScriptModHooks.pas), [`XStateMachine.pas`](../src/game/XStateMachine.pas), [`XBuiltinMods.pas`](../src/engine_ext/XBuiltinMods.pas), [`XLiveModSwitcher.pas`](../src/engine_ext/XLiveModSwitcher.pas), [`WinMain.pas`](../src/game/WinMain.pas)):**
  - Added [`XDScriptOC3.pas`](../src/game/XDScriptOC3.pas): registers 25 `OC3_*` DWS native functions (`OC3_GetPortBool/Int`, `OC3_SetPortBool/Int`, `OC3_SavePortSettings`, `OC3_ResetPortSettings`, 11-language native-codepage `OC3_GetLocText`, `OC3_BuiltinMod*`, `OC3_Mod*`, `OC3_GetFps`, `OC3_GetStageTimings`) so UI extensions run as genuine *Cossacks 3* DWS scripts instead of custom OpenGL overlays.
  - Added [`XScriptModHooks.pas`](../src/engine_ext/XScriptModHooks.pas) wired into `TXDWSState.Compile` in [`XStateMachine.pas`](../src/game/XStateMachine.pas): loads declarative `*.oc3hook` additive script fragments from `win64\oc3_mods\` in RAM at compile time without mutating `FCode` (preserving `SMLCodeMD5Checksum` for MP/replays and composing cleanly on top of vanilla, *Renaissance*, *Reinforced*, and other Steam Workshop mods).
  - Bundled native script mod `oc3_mods/oc3_core_ui/` (`showsettings.oc3hook` + `eventsettings.oc3hook`): injects native `'btn.medium'` **Engine** and **Mods** tabs into `Settings` right after any other mod's tabs (such as *Renaissance*) and above Defaults, rendering all controls with native `_gui_CreateSkinWindow`, `_gui_CreateCheckBox`, `_gui_CreateComboBox`, `_gui_CreateScrollLayer`, and `_gui_AddScroller`.
  - Added [`XBuiltinMods.pas`](../src/engine_ext/XBuiltinMods.pas) (`Replay Scrubber`, `FPS HUD`, `Fast Unit Response`, `Extended Camera Zoom`, `Resident Win64 Assets`, `Fast Shadows`) and [`XLiveModSwitcher.pas`](../src/engine_ext/XLiveModSwitcher.pas) + `TMainForm.WMOc3ReloadMods` in [`WinMain.pas`](../src/game/WinMain.pas): performs a full clean-slate `TXProject` and `DMScript` recreation inside the same running window (with Workshop deduplication and periodic `ProcessMessages` pumping so the window never freezes and all menus/Random Map work identically to a fresh launch).
- **Stage 1 match-entry ("Please wait") acceleration ([`XProject.pas`](../src/game/XProject.pas), [`XHeightField.pas`](../src/game/XHeightField.pas), [`XTopology.pas`](../src/game/XTopology.pas)):**
  - Win64 resident asset retention (`KeepAssetsResidentWin64`, zero disk caches): keeps loaded textures, 3D LOD actor models, imposters, and OpenAL sounds resident in RAM/VRAM between matches instead of unloading and re-reading them from disk on every match entry (flushed cleanly on mod hot-reload).
  - Throttled loading progress bar `Invalidate + ProcessMessages` stalls to max once per 35 ms.
  - Parallel terrain sector vertex/normal/cliff generation (`TXHeightField.BuildAllSectorsParallel`) across all CPU cores via `TFrameWorkerPool`, followed by a single tight GL VBO upload loop.
  - Bit-exact linear BFS in `TXTopology.BuildMainZones` and `ShiftZoneCenters` (replacing `O(MaxZoneSize * W * H)` and `O(R^3)` rescans) plus direct `FZoneIndex` indexing in `FindNeighbours` (eliminating ~38M method calls on large maps).
- **1000-FPS render pipeline pass & `F11` per-stage frame-time HUD ([`XRenderer.pas`](../src/game/XRenderer.pas), [`XShadowMap.pas`](../src/game/XShadowMap.pas), [`XWater.pas`](../src/game/XWater.pas), [`XLODActor.pas`](../src/game/XLODActor.pas), [`XSpacePartition.pas`](../src/game/XSpacePartition.pas), [`XReplayLiveOverlay.pas`](../src/engine_ext/XReplayLiveOverlay.pas)):**
  - 2,048-entry quantized skeletal pose and GPU bone matrix caches (1/32 step) in `XLODActor.pas`, eliminating redundant bone slerps at 200-1000 FPS.
  - Expanded `XGPUInstancer` coverage to `TXSpacePartition.DoRenderMeshPool` (both main and shadow passes) and `DoRenderMatPoolChild`, plus parallel multi-core sector frustum + FoW culling via `FramePoolParallelFor`.
  - Smart shadow cadence (`ShadowUpdateInterval = 2` with automatic immediate refresh on camera/light movement), eliminated 2 per-frame `glGetFloatv` stalls, and zero-cost water reflection skip (`RenderMirrorIfVisible`) when no water quads are visible.
  - Live `QueryPerformanceCounter` two-line per-stage frame-time HUD (`Cull | Shdw | Main | Terr | Post` and `FOW | UI | Hud | Sim | Pres | dc / k-tri`) displayed beneath the FPS badge via `F11` / `Shift+F11`.
  - Eliminated GUI/FOW OpenGL stalls: removed 6 synchronous `glGetIntegerv`/`glGetHandleARB` calls and `GL_ALL_ATTRIB_BITS`/`GL_CLIENT_ALL_ATTRIB_BITS` snapshots in `XReplayLiveOverlay.C3UIBegin2D`, replaced `glGetFloatv` with `glPushMatrix/glPopMatrix` in `OSWGui.TOSWBaseGui.DoRender`, and moved `TOSWFOWRender.BuildList` onto persistent GPU VBO/IBO buffers.
  - Lazy-initialized `TFormDWSDebugger` on Win64 (`frmDWSDebugger.pas`) so normal launches never create a hidden Win32 debugger window or stall in `SetWindowPos` when unrelated background installers are hung.
  - Hardened clean-slate mod hot-reload (`WinMain.WMOc3ReloadMods`, `XDScriptSteamAPP.SteamCallbacksResetForReload`, `XLiveModSwitcher.pas`) with live `[1/7]..[7/7]` stage progress, pending-toggle preservation, in-RAM `.aix`/`.script`/`.inc` mod conflict detection, and safe `SteamCallbacks` / `DMScript` teardown.
- **Animated skinned unit GPU instancing, 4-tier automatic geometric LOD, on-demand `Ctrl+F11` per-script telemetry, and full post-reload singleton cleanup ([`XGPUInstancer.pas`](../src/engine_ext/XGPUInstancer.pas), [`XLightShader.pas`](../src/game/XLightShader.pas), [`XLODActor.pas`](../src/game/XLODActor.pas), [`XSpacePartition.pas`](../src/game/XSpacePartition.pas), [`XScriptPerfTelemetry.pas`](../src/engine_ext/XScriptPerfTelemetry.pas), [`OSWGui.pas`](../src/framework/OSWGui.pas), [`WinMain.pas`](../src/game/WinMain.pas), [`tools/verify_reload_and_perf.py`](../tools/verify_reload_and_perf.py)):**
  - Extended `XGPUInstancer` and `TXCustomShader` (`GenerateInstancedSkinnedVertexSource`) to batch animated skinned soldiers via `glDrawElementsInstanced` using a per-frame `GL_RGBA32F` Bone Pose Texture Atlas (`GL_TEXTURE6`) and 64-byte interleaved static skinned VBOs, collapsing thousands of per-unit draw calls into a handful of instanced batches per model/nation across both main and shadow passes with automatic fallback.
  - Added automatic 4-tier geometric skinned LOD IBO generation (bone-preserving spatial vertex clustering on the shared vertex VBO) driven by live projected screen size, cutting far-zoom triangle counts by up to ~10x while keeping close/mid RTS zoom at 100% LOD0 detail.
  - Added [`XScriptPerfTelemetry.pas`](../src/engine_ext/XScriptPerfTelemetry.pas): zero-overhead-when-idle per-DWS-state QPC profiler triggered only on explicit `Ctrl+F11` keypress (zero background disk writes), saving a 1.5 s / 60-frame snapshot with stage timings, render/instancer counters, top 30 DWS scripts (JIT64 vs VM split), active mods, and automatic bottleneck diagnosis to `logs/oc3_perf_report.txt` and `logs/oc3_perf_report.json`. Generalized missing-state fallback in `XStateMachine.pas` (`TryStripStateSuffix`) with zero mod-specific names in `src/`.
  - Fixed post-reload Settings menu and input after live mod switching: added `ResetGuiGlobalStateForReload` in `OSWGui.pas` (clearing drag/hover/clip/hitmask/pool singletons), `TOSWKeyboard.ClearKeys`, `ResetScriptMiscRegistersForReload` + `MiscBmpCacheClear`, `TXProgressControl` reload guards, `TSteamCallbacksManager` Workshop/Cadencer reset and rebind, clearing `IsLiveModReloadInProgress` before `FormPaint` -> `pmRun`, and `col3`/slider resets in `oc3_mods/oc3_core_ui/*.oc3hook`.
  - Added [`tools/verify_reload_and_perf.py`](../tools/verify_reload_and_perf.py) for automated live `WM_OC3_RELOAD_MODS` verification and compact `oc3_perf_report.json`/`.txt` inspection.
- **Radical 10,000-unit CPU/GPU overhaul: render-simulation decoupling, lock-free handle table, direct native JIT64 host calls, 3x4 bone atlas, fast far-LOD shader, and batched highlights ([`OSWCadencer.pas`](../src/framework/OSWCadencer.pas), [`OSWScene.pas`](../src/framework/OSWScene.pas), [`XScriptHandleTable.pas`](../src/engine_ext/XScriptHandleTable.pas), [`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas), [`XDScriptGameObject.pas`](../src/game/XDScriptGameObject.pas), [`XStateMachine.pas`](../src/game/XStateMachine.pas), [`XGameObject.pas`](../src/game/XGameObject.pas), [`XHighlight.pas`](../src/game/XHighlight.pas), [`XGPUInstancer.pas`](../src/engine_ext/XGPUInstancer.pas), [`XLightShader.pas`](../src/game/XLightShader.pas), [`XLODActor.pas`](../src/game/XLODActor.pas), [`XSpacePartition.pas`](../src/game/XSpacePartition.pas)):**
  - Adaptive render-simulation decoupling in `OSWCadencer.pas` + `OSWScene.pas` (`ProgressCamerasOnly` + `SetCameraProgressOverride`): keeps camera movement, cursor, UI, and OpenGL rendering unlocked at 200-1000 FPS while heavy multi-thousand-unit simulation ticks (`FScene.Objects.DoProgress` + `FSubscribers`) run at native 30/60 Hz with exact accumulated delta time; automatically enforces strict 1:1 lockstep in multiplayer (`rgmLan` / `FMode <> lmNone`) and replays (`rgmReplay`). Separated true simulation time (`SceneSimMs`) and `SwapBuffers` time (`SwapMs`) in `F11` and `Ctrl+F11` reports.
  - Zero-lock owner-thread fast path in `XScriptHandleTable.pas` (TEB `movl %gs:72, %eax` thread check + register-allocated `ResolveObject` with VMT exact-match fast path; 3.54x faster 100k resolves, 10.45x faster unregisters, automatic SRWLock promotion on worker thread access) and direct native x86-64 `call rax` emission for 0..4-arg scalar host calls in `XScriptJIT64.pas` with dynamic Win64 `RtlAddFunctionTable` SEH unwind tables and zero-managed-local `ExecuteJIT`.
  - Zero-SEH `TXDWSState.Evaluate` / `EvaluateFast` in `XStateMachine.pas`, mod-agnostic smart refresh throttle for heavy `ShowUnitControl` rebuilds (>2 ms selections capped at 12.5 Hz with instant reset on any click/hotkey/event), and stationary idle `DoMovementProgress` + `TXHighlightEffect` progress fast-paths in `XGameObject.pas`.
  - 1080p-normalized 4-tier skinned LOD, far-LOD integer/stride-2 pose snapping, 3x4 affine bone pose atlas (`192` width) with per-vertex bone cache (`8 -> 3` RGBA32F fetches/vertex), batched `TXHighlightRender` (`glDrawArrays` with hoisted rotation), and inline `aamLoop` animation stepping in `XSpacePartition.pas`.
- **Visual fidelity fixes, JIT64 re-entrancy hardening, multithreaded skinned instance assembly, and high-unit-count simulation scaling ([`XLightShader.pas`](../src/game/XLightShader.pas), [`XGPUInstancer.pas`](../src/engine_ext/XGPUInstancer.pas), [`XLODActor.pas`](../src/game/XLODActor.pas), [`XHighlight.pas`](../src/game/XHighlight.pas), [`XSpacePartition.pas`](../src/game/XSpacePartition.pas), [`XScriptJIT64.pas`](../src/engine_ext/XScriptJIT64.pas), [`XDScriptGameObject.pas`](../src/game/XDScriptGameObject.pas), [`XStateMachine.pas`](../src/game/XStateMachine.pas), [`XGameObject.pas`](../src/game/XGameObject.pas), [`OSWCadencer.pas`](../src/framework/OSWCadencer.pas), [`OSWScene.pas`](../src/framework/OSWScene.pas), [`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas)):**
  - Removed the simplified far-LOD fragment shader (`GenerateInstancedSkinnedFragmentSource` / `uInstFastFrag`) so every LOD tier runs the exact unmodified original fragment shader with identical lighting and colors, and upgraded skinned LOD clustering to `cLodSameBone = (True, True, True)` with UV-seam-aware clustering keys so uniforms and materials never bleed across seams.
  - Fixed highlight and selection UI regressions: removed erroneous `TXHighlightEffect` dispatch from `DoRenderMeshPool`, guarded highlight accumulation on water reflection passes (`DrawState = 0`), fixed 3 GL client/program state restoration hazards in `XHighlight.pas`, and replaced the single-shot `ShowUnitControl` force flag with paired teardown+rebuild tracking and live `FPickedObjects` snapshots so the bottom unit panel updates smoothly during active drag-box selection.
  - Multithreaded `TXSpacePartition.DoRenderMatPool` skinned instance preparation across `TFrameWorkerPool` (`>= 256` units) using read-only `GpuInstancerFindSkinnedMeshFast` and pure-CPU `ComputeSkinnedInstLodAndPoseKey`, with a tight main-thread `SubmitPreparedSkinnedInstanced` upload loop and guarded animation frame clamping/deferred-blend handling.
  - Fixed critical same-VM re-entrancy isolation in `XScriptJIT64.pas` (`EmitTryDirectNativeHostCall` VM state sync + `ExecuteJITReentrantSameVM` stack/locals/frames/scratch save-restore), added direct native `opCallExternal` for pure leaf cross-module calls, `Ctx.TouchedStrings` dirty tracking for cold string branches (`nothing.inc`), struct-field/bitflag/SSE2 branch superinstructions, and thread-local 1-slot MRU handle caches in `XDScriptGameObject.pas`.
  - Added single-player/editor-only adaptive idle `nothing.inc` staggering (`>= 1000` units, instant wake on orders or state-tag changes, strictly disabled in MP and replays) and fixed `OSWCadencer.pas` render-sim decoupling to measure its `25-60 ms` render window from `FLastSimEndQpc` (capped at `<= 16 ms` during mouse input for crisp drag-box and order feel).
- **Clean engine/script separation, 12 live-toggleable Built-in Engine Mods, `oc3_perf_scripts` script mod, and `Ctrl+F11` Animation Audit ([`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas), [`XBuiltinMods.pas`](../src/engine_ext/XBuiltinMods.pas), [`XDScriptOC3.pas`](../src/game/XDScriptOC3.pas), [`XScriptModHooks.pas`](../src/engine_ext/XScriptModHooks.pas), [`XStateMachine.pas`](../src/game/XStateMachine.pas), [`XGameObject.pas`](../src/game/XGameObject.pas), [`XSpacePartition.pas`](../src/game/XSpacePartition.pas), [`XLODActor.pas`](../src/game/XLODActor.pas), [`OSWCadencer.pas`](../src/framework/OSWCadencer.pas), [`XGPUInstancer.pas`](../src/engine_ext/XGPUInstancer.pas), [`XScriptPerfTelemetry.pas`](../src/engine_ext/XScriptPerfTelemetry.pas), [`oc3_mods/oc3_core_ui/`](../oc3_mods/oc3_core_ui/showsettings.oc3hook), [`oc3_mods/oc3_perf_scripts/`](../oc3_mods/oc3_perf_scripts/mod.ini)):**
  - Expanded [`XBuiltinMods.pas`](../src/engine_ext/XBuiltinMods.pas) and [`XPortSettings.pas`](../src/engine_ext/XPortSettings.pas) from 6 to 12 live-toggleable Built-in Engine Mods (`GPU Skinned Instancing`, `Auto Skinned LOD`, `MT Instance Prep`, `Render-Sim Decoupling`, `Idle Movement Fast-Path`, `Script Perf Hooks`, plus the 6 existing mods) with 11-language localization and a native scrollable `_gui_CreateScrollLayer` list in the Mods settings tab.
  - Removed all hardcoded game script names (`nothing.inc`, `ShowUnitControl`) and gameplay `gc_statetag_*` bitmasks from Pascal engine core (`XStateMachine.pas` and `XGameObject.pas`), replacing them with generic engine primitives (`TXGameObject.SetStateTickScale`, `GetPickedObjectsSnapshot`, `OC3_GetSimUnitLoad`, `OC3_IsSimDecoupleBlocked`, `OC3_GetWallTimeMs`, `OC3_GetPickedCount`, `OC3_GetPickedHash`, `OC3_SetObjectStateTickScale`) and `setting_key=` gating in `XScriptModHooks.pas`.
  - Moved script-level optimizations (`nothing_stagger.oc3hook` and paired `showunitcontrol_throttle.oc3hook`) into a dedicated toggleable native script mod under `oc3_mods/oc3_perf_scripts/` (SP-only by default, zero impact on vanilla MP when disabled).
  - Added an on-demand `ANIMATION AUDIT` diagnostic section to `Ctrl+F11` (`XScriptPerfTelemetry.pas` + `XGPUInstancer.pas` + `XSpacePartition.pas`) that captures one main-pass frame during profiling (zero overhead when idle) to log `(AnimStart..AnimEnd, AnimMode)` histograms, standing vs moving unit samples, and `TGpuBonePoseAtlas` staging matrix hashes.
  - Fixed per-instance skinned animation row packing in `XGPUInstancer.pas` (`TGpuSkinnedInstanceBatcher.SubmitInstance`): replaced `Single(PoseRow)` (a 32-bit raw bit-reinterpretation cast in Delphi/FPC that turned integer rows into denormal `~0.0`, forcing every unit in the batch to sample Row 0 of `uBonePoseTex`) with numeric `Integer -> Single` conversion, plus a regression assertion in `RunGpuInstancerSelfTest`.

---

## 12. In Progress and Upcoming Major Upgrades

The next phase of modernization builds directly on the existing foundation modules and the detailed audits in [`docs/OPENGL_MODERNIZATION_PLAN.md`](OPENGL_MODERNIZATION_PLAN.md) and [`docs/NETCODE_MODERNIZATION_PLAN.md`](NETCODE_MODERNIZATION_PLAN.md):

1. **Full Unit GPU Hardware Instancing (`glDrawElementsInstanced` + static VBO/IBO):**
   - Wire the completed [`XBatchRenderer.pas`](../src/engine_ext/XBatchRenderer.pas) into `TXSpacePartition` / `TXLODActor` to offload animated unit matrix transforms and skinning from CPU to GPU.
   - Eliminate per-frame PCIe uploads of multi-million-vertex client-side arrays (target: multi-fold reduction in draw calls and CPU load during 10,000–30,000+ unit battles).
2. **Multithreaded Frustum Culling and GPU Instance Assembly:**
   - Parallelize `TXSpacePartition` sector traversal, frustum culling, LOD selection, and 64-byte `TUnitInstanceData` buffer packing across CPU worker threads.
3. **Complete Terrain & Water VBO Batching and MSAA FBO Unlock:**
   - Move remaining [`XTerrain.pas`](../src/game/XTerrain.pas) and water passes off legacy `glCallList` / client arrays onto static and dynamic VBOs/VAOs (integrating the [`XFastFowTerrain.pas`](../src/engine_ext/XFastFowTerrain.pas) chunk cache), and lift the legacy MSAA FBO blocklist on modern AMD/NVIDIA GPUs.
4. **Deeper Main-Loop Integration of Ready `src/engine_ext/` Modules:**
   - Wire `XFastBoot` (faster cold startup via the `'C3BC'` index cache and MT preloader), `XSpatialGridFast` (accelerated AI target queries in large battles), `XModBridgeAPI` (live 60 Hz external automation and native mod IPC bridge), and `XDesyncInspector` + multiplayer auto-resync built on top of the existing 64-bit `StateHash` snapshots.
