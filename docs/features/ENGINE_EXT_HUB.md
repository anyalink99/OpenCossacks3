# Master Engine Extensions Hub (`XEngineExtHub`)

**Unit:** [`src/engine_ext/XEngineExtHub.pas`](../../src/engine_ext/XEngineExtHub.pas)  
**Targets:** Free Pascal 3.2.2 (`x86_64-win64`, `{$MODE DELPHI}`) **and** Delphi 7.1 (`DCC32.EXE`, `i386-win32`)  
**Dependencies:** Standard RTL (`Windows, SysUtils, Classes, SyncObjs, IniFiles`) + the 13 committed `src/engine_ext/` units — zero LCL/VCL/OpenGL dependencies

---

## 1. Overview & Architecture

`XEngineExtHub` provides a single unified lifecycle controller (`TEngineExtHub`), process-wide singleton (`EngineExt`), memory-pressure watchdog bridge, aggregated telemetry formatter (`FormatStatusSummary`), and an extensible external plugin-hook registry (`RegisterExternalHook` / `RegisterExternalHookEx`).

Rather than scattering 13 independent initialization, per-frame update, configuration, and teardown calls across `src/engine.dpr` and `src/game/`, the host engine calls just three methods:

- `EngineExt.Initialize('cossacks.ini')`
- `EngineExt.BeginFrame` / `EngineExt.EndFrame(DeltaSec)`
- `ShutdownEngineExtHub` (or automatic `finalization` cleanup)

```mermaid
flowchart TD
    Host["Engine Host (engine.dpr / Main Loop)"] --> Hub["TEngineExtHub / EngineExt Singleton"]

    Hub --> M1["1. XDisplayModern (DPI + Monitors + TFramePacer)"]
    Hub --> M2["2. XCrashGuard (VEH + 64-bit RAM Watchdog)"]
    Hub --> M3["3. XPerfProfiler (QPC Frame/Zone Profiler)"]
    Hub --> M4["4. XAssetCache (64-bit LRU Asset & VFS Cache)"]
    Hub --> M5["5. XPathfindMT (Deterministic A*/JPS Worker Pool)"]
    Hub --> M6["6. XCameraModern (RTS Camera + Ultrawide FOV)"]
    Hub --> M7["7. XAudioModern (OpenAL Soft Mixer + Focus Ramps)"]
    Hub --> M8["8. XInputModern (Hotkeys, Control Groups, Bookmarks)"]
    Hub --> M9["9. XDesyncInspector (Lockstep Dual-Hash Ring)"]
    Hub --> M10["10. XModManager (Manifests, Load-Order & VFS Index)"]
    Hub --> M11["11. XScriptHandleTable (Win64 31-bit Handle Registry)"]
    Hub --> M12["12. XScriptWin64FFI (Microsoft x64 Callback Trampoline)"]
    Hub --> M13["13. XModBridgeAPI (Opt-in Named-Pipe AI/Mod RPC)"]
    Hub --> Hooks["External Plugin-Hook Registry (XReplayScrubber, XFastBoot, XHardwareScaler, XBatchRenderer, ...)"]

    M2 -. "Soft / Critical RAM Warning" .-> M4
```

---

## 2. Built-In Subsystems & Strict Initialization / Reverse-Teardown Order

`TEngineExtHub.Initialize` brings up all 13 built-in modules in deterministic dependency order, then invokes `OnInit` on all registered external hooks sorted by ascending `Priority` (preserving registration order on ties). `Shutdown` tears everything down in **exact reverse order** so worker threads, Named-Pipe servers, and callbacks stop before lower-level telemetry and crash guards are released.

| Init Order | Teardown Order | Unit | Hub Property / Objects | INI Section(s) |
|---:|---:|---|---|---|
| 1 | 14 | `XDisplayModern` | `DpiAwareness`, `Monitors`, `FramePacer: TFramePacer` | `[Display]`, `[EngineExt]` |
| 2 | 13 | `XCrashGuard` | `CrashGuardInstalled`, `LastMemoryTelemetry` | `[CrashGuard]`, `[EngineExt]` |
| 3 | 12 | `XPerfProfiler` | `PerfProfiler: TPerfProfiler` | `[EngineExt]` |
| 4 | 11 | `XAssetCache` | `AssetCache: TAssetMemoryCache` | `[AssetCache]`, `[EngineExt]` |
| 5 | 10 | `XPathfindMT` | `PathfindPool: TPathWorkerPool`, `PathConfig` | `[Performance]`, `[EngineExt]` |
| 6 | 9 | `XCameraModern` | `Camera: TModernCameraController` | `[ModernCamera]`, `[EngineExt]` |
| 7 | 8 | `XAudioModern` | `Audio: TModernAudioManager` | `[ModernAudio]`, `[EngineExt]` |
| 8 | 7 | `XInputModern` | `HotkeyMap`, `ControlGroups`, `IdleWorkerCycler`, `CameraBookmarks` | `[Hotkeys]`, `[EngineExt]` |
| 9 | 6 | `XDesyncInspector` | `DesyncInspector: TDesyncInspector` | `[EngineExt]` |
| 10 | 5 | `XModManager` | `ModManager: TModManager`, `LastModLoadOrder` | `[EngineExt]` |
| 11 | 4 | `XScriptHandleTable` | `ScriptHandles: TScriptHandleTable` | `[EngineExt]` |
| 12 | 3 | `XScriptWin64FFI` | `ScriptFFIVerified: Boolean`, `VerifyScriptFFI` | `[EngineExt]` |
| 13 | 2 | `XModBridgeAPI` | `ModBridge: TC3ModBridgeServer` *(opt-in)* | `[ModBridge]` |
| 14 | 1 | External Hooks | `RegisterExternalHook` / `RegisterExternalHookEx` | Passed `IniFileName` |

---

## 3. Per-Frame Execution & Memory-Pressure Auto-Trimming

### 3.1 `BeginFrame`
1. Starts the frame timer on `PerfProfiler` (if enabled).
2. Marks frame start on `XDisplayModern.TFramePacer` (if `FramePacerEnabled` and `TargetFps > 0`).

### 3.2 `EndFrame(DeltaSec: Single)`
1. Opens the custom `EngineExtHub` profiler zone.
2. **Audio Fade Ramps (`XAudioModern`):** Runs `Audio.Update(DeltaSec)` inside `PERF_ZONE_AUDIO` to advance master/category volume ramps, Alt-Tab focus mute/ducking, voice auto-ducking, and voice expiration.
3. **Optional Camera Step (`XCameraModern`):** If `AutoUpdateCameraInEndFrame=1` and `Camera.Config.Enabled`, calls `Camera.Update(DeltaSec)`.
4. **Memory-Pressure Watchdog (`XCrashGuard` → `XAssetCache`):**
   - Every `MemoryWatchdogIntervalFrames` frames (default `60`, configurable down to `1`), invokes `CheckMemoryPressureNow`.
   - `XCrashGuard` evaluates current process working set, private commit, and system memory load against soft/critical thresholds and fires the registered callback (`HandleMemoryWarning`).
   - On **`mwlSoftWarning`**, `TrimAssetCacheForPressure` automatically evicts oldest-LRU unpinned entries from `XAssetCache` down to `MemoryTrimSoftTargetPct`% (default **50%** of unpinned usage) while strictly preserving all pinned UI/cursor/font assets.
   - On **`mwlCritical`**, trims aggressively down to `MemoryTrimCriticalTargetPct`% (default **10%** of unpinned usage).
   - Records `WorkingSetMB` and `AssetCacheMB` counters in `XPerfProfiler`.
5. **External Plugin Hooks:** Invokes `OnFrame(DeltaSec)` for every initialized external hook inside an exception guard (errors are counted in `HookErrorCount` / `LastHookError` so one faulty extension cannot crash the main frame loop).
6. **Hybrid Frame Pacer (`XDisplayModern`):** If enabled, calls `FramePacer.WaitForNextFrame` inside `PERF_ZONE_PRESENT`.
7. Closes `PerfProfiler.EndFrame`.

---

## 4. External Module Plugin-Hook Registry

Additional Act 2 modules (`XReplayScrubber`, `XFastBoot`, `XHardwareScaler`, `XBatchRenderer`, custom mods) register cleanly without modifying `XEngineExtHub.pas` or creating circular dependencies:

```pascal
{ Simple procedural callbacks (zero UserData boilerplate) }
function RegisterExternalHook(const Name: string;
  OnInit: TEngineExtSimpleInitProc;
  OnFrame: TEngineExtSimpleFrameProc;
  OnShutdown: TEngineExtSimpleShutdownProc): Boolean;

{ Extended callbacks with UserData pointer and deterministic Priority ordering }
function RegisterExternalHookEx(const Name: string;
  OnInit: TEngineExtInitProc;
  OnFrame: TEngineExtFrameProc;
  OnShutdown: TEngineExtShutdownProc;
  UserData: Pointer = nil;
  Priority: Integer = 0): Boolean;

function UnregisterExternalHook(const Name: string): Boolean;
function HasExternalHook(const Name: string): Boolean;
function GetExternalHookNames: TEngineExtStringArray;
```

**Lifecycle semantics:**
- **Pre-init registration:** Hooks registered before `Initialize` are stably sorted by ascending `Priority` (lower runs first) and initialized during `Initialize`.
- **Late (post-init) registration:** Hooks registered *after* `Initialize` have their `OnInit(IniFileName)` invoked immediately.
- **Duplicate protection:** Hook names are unique case-insensitively (`SameText`).
- **Reverse teardown:** `Shutdown` calls `OnShutdown` in exact reverse order (last initialized → first initialized).
- **Thread-safe:** Protected by `TCriticalSection`.

### Example: Plugging in `XReplayScrubber`
```pascal
unit XReplayScrubber;

interface
implementation

uses XEngineExtHub;

procedure ReplayScrubberInit(const IniFileName: string);
begin
  { Load [ReplayScrubber] from IniFileName }
end;

procedure ReplayScrubberFrame(DeltaSec: Single);
begin
  { Advance scrubber timeline / prefetch keyframes }
end;

procedure ReplayScrubberShutdown;
begin
  { Release keyframe ring buffer }
end;

initialization
  EngineExt.RegisterExternalHook(
    'XReplayScrubber',
    ReplayScrubberInit,
    ReplayScrubberFrame,
    ReplayScrubberShutdown
  );
end.
```

---

## 5. INI Configuration Reference (`cossacks.ini`)

`EngineExt.Initialize('cossacks.ini')` reads both hub settings and every built-in module's native INI section:

```ini
[EngineExt]
MemoryWatchdogEnabled=1
MemoryWatchdogIntervalFrames=60
MemoryTrimSoftTargetPct=50
MemoryTrimCriticalTargetPct=10
EnablePerfProfiler=1
PerfTraceCaptureEnabled=0
PerfFrameHistory=1024
PerfTraceCapacity=4096
PerfFrameBudgetMs=16.6667
EnableAssetCache=1
EnablePathfindMT=1
EnableModernCamera=1
AutoUpdateCameraInEndFrame=0
EnableModernAudio=1
EnableModernInput=1
EnableDesyncInspector=1
DesyncRingCapacity=4096
EnableModManager=1
ModsDirectory=mods
EnableScriptHandleTable=1
ScriptHandleInitialCapacity=4096
VerifyScriptFFIOnInit=1

[Display]
EnableDpiAwareness=1
FramePacerEnabled=0
TargetFps=0
SpinTailMs=2.00
UseHighResTimer=0

[CrashGuard]
Enabled=1
LogDirectory=logs
WriteMiniDump=1
EnableVectoredHandler=1
EnableUnhandledFilter=1
SoftMemoryWarningMB=0
CriticalMemoryWarningMB=0

[AssetCache]
Enabled=1
MaxCacheMB=1024
MaxEntryMB=256

[Performance]
PathfindThreads=0

[ModernCamera]
Enabled=1
MinHeight=60
MaxHeight=1800

[ModernAudio]
Enabled=1
MaxVoices=192
MasterVolume=1.0
MuteWhenUnfocused=1

[Hotkeys]
Preset=ModernGrid
DoubleTapWindowMs=350

[ModBridge]
; Strictly opt-in: Named-Pipe server only starts when Enabled=1
Enabled=0
PipeName=\\.\pipe\cossacks3_ai_bridge
ControlledPlayerMask=0
MaxCommandsPerSecond=120
MaxCommandsPerTick=16
AllowNetworkCommands=0
AllowPausedCommands=0
AllowReplayCommands=0
```

---

## 6. Host Integration Snippet

```pascal
uses
  XEngineExtHub;

procedure EngineStartup;
begin
  EngineExt.Initialize('cossacks.ini');
  { Optional diagnostic log on startup }
  WriteLn(EngineExt.FormatStatusSummary);
end;

procedure EngineMainLoopFrame(DeltaSec: Single);
begin
  EngineExt.BeginFrame;
  try
    { ... simulation, rendering, UI ... }
  finally
    EngineExt.EndFrame(DeltaSec);
  end;
end;

procedure EngineShutdown;
begin
  ShutdownEngineExtHub;
end;
```

---

## 7. Single-Glance Telemetry (`FormatStatusSummary`)

`EngineExt.FormatStatusSummary` emits a compact, locale-invariant report covering all 13 built-in modules, RAM telemetry, cache hit rate, pathfinding workers, FPS percentiles, script runtime status, ModBridge state, and registered external hooks:

```text
=== Cossacks 3 EngineExtHub v1.0.0 (x86_64) ===
State        : Initialized=Yes | Frames=11 | BuiltInModules=13 | INI=cossacks.ini
Display      : DPI=PerMonitorV2 | Monitors=1 (2560x1440@144Hz (DPI 96)) | FramePacer=OFF (Target=0.0 FPS, Actual=0.0 FPS)
Memory/Guard : CrashGuard=ON | Level=NORMAL | WS=11.08 MiB | Private=6.96 MiB | SysLoad=75% | Warnings=1 | AutoTrims=1 (128.00 KiB freed)
PerfProfiler : ON | Samples=11 | AvgFPS=148648.6 | 1%Low=39261.9 | AvgMs=0.01 | P99Ms=0.03
AssetCache   : ON | Used=144.00 KiB/16.00 MiB (0.9%) | Pinned=16.00 KiB | Entries=5 | HitRate=100.0% (1H/0M) | Evictions=4
PathfindMT   : ON | Workers=2 (CPUs=12) | Alg=JPS | Pending=0
CameraModern : ON | Height=420.0 | Pitch=41.5deg | Yaw=0.0deg | FOV=45.0V/72.7H
AudioModern  : ON | Voices=0/128 | MasterGain=0.10 | FocusGain=0.12 | Focused=No
InputModern  : ON | Preset=ModernGrid | DoubleTap=300ms | GroupUnits=0
DesyncInspect: ON | Ring=1/4096 | LatestTick=1 | Desync=No
ModManager   : ON | EngineVer=2.0.0 | Mods=0 | LoadOrderOK=Yes
ScriptRuntime: Handles=0/8192 (Peak=1, SRWLock=Yes) | Win64FFI=v1.0.0 [x86_64-win64, Verified=Yes]
ModBridgeAPI : ON | Pipe=\\.\pipe\cossacks3_ai_bridge | Clients=0 | Snapshots=0 | Orders=0ok/0rej
ExternalHooks: Count=3 | Errors=0 | Registered=[XFastBoot, XReplayScrubber, XHardwareScaler]
```

---

## 8. Built-In Self-Test & Verification Results

`RunEngineExtHubSelfTest(out Report: string): Boolean` runs 24 live assertions using an isolated temporary INI file:
1. Pre-init hook registration (`XReplayScrubber`, priority `-10` `XFastBoot`), duplicate rejection, and post-init late hook registration (`XHardwareScaler`).
2. Full 13-module initialization and INI configuration application (`PathfindThreads=2`, `MaxCacheMB=16`, `MaxVoices=128`, `Preset=ModernGrid`, opt-in `[ModBridge]` Named-Pipe server, live `XScriptWin64FFI` trampoline check).
3. Live subsystem smoke checks (`ScriptHandleTable` object round-trip, `DesyncInspector` tick recording, `AssetCache` zero-copy read view, `AudioModern` focus ramp).
4. 10-frame `BeginFrame`/`EndFrame(0.016)` loop verifying `PerfProfiler` frame count, external hook tick counts, and audio fade progression.
5. Deterministic `XCrashGuard` soft memory-pressure trigger verifying automatic `XAssetCache` eviction (`272.00 KiB -> 144.00 KiB`, `128.00 KiB` freed) while preserving pinned `data\gui\cursor.cur`.
6. `FormatStatusSummary` completeness check.
7. Reverse-order `Shutdown` verification (`XHardwareScaler,XReplayScrubber,XFastBoot`) + all subsystem pointers released + global `EngineExt` singleton opt-in check.

### Compiler & Runtime Matrix
| Target | Compiler | Errors / Warnings | Self-Test Result | Memory Leaks |
|---|---|---:|---|---|
| **Win64 (`x86_64-win64`)** | FPC 3.2.2 (`ppcx64.exe`, `-Mdelphi`) | `0 / 0` | **24 / 24 PASS** | **0 blocks / 0 bytes (`-gh` HeapTrc: 4125 alloc / 4125 free)** |
| **Win32 (`i386-win32`)** | Delphi 7.1 (`DCC32.EXE`) | `0 / 0` (0 hints) | **24 / 24 PASS** | Clean teardown verified |
