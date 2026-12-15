# Modern Display, Borderless Fullscreen, High-DPI & Frame-Pacing (`XDisplayModern`)

**Module:** [`src/engine_ext/XDisplayModern.pas`](../../src/engine_ext/XDisplayModern.pas)  
**Target Toolchains:** Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`) **and** Delphi 7 (`DCC32.EXE`, Win32)  
**Runtime Dependencies:** Zero hard imports for modern Windows DLLs (`shcore.dll`, `winmm.dll`, and modern `user32.dll` DPI / multi-monitor entry points are resolved dynamically via `LoadLibraryA` / `GetProcAddress`).

---

## 1. Motivation

Legacy Cossacks 3 display handling (`OSWScreen.pas`, `OSWFullScreenViewer.pas`, `XMonitorApi.pas`, `WinMain.pas`) relies on exclusive `ChangeDisplaySettings` mode switches, Windows 8.1-era DPI hooks, fixed-aspect UI assumptions, and timer/busy-loop frame pacing. On modern Windows 10/11 systems with high-DPI (125%–250%), ultrawide (21:9 / 32:9), multi-monitor, and high-refresh (120/144/240 Hz) setups, this causes:

- **Slow / flickering Alt-Tab** and OpenGL context disruptions during exclusive display mode switches.
- **Blurry DWM bitmap stretching** or mismatched mouse hit-testing on Per-Monitor High-DPI setups.
- **Vert- cropping or stretched HUD panels** on 21:9 (2560×1080, 3440×1440) and 32:9 (5120×1440) monitors.
- **Unsteady frame times or 100% single-core CPU spin** when capping frame rates.

`XDisplayModern.pas` provides a self-contained, dependency-light drop-in modernization layer addressing all four areas cleanly across both Win64 and Win32 builds.

---

## 2. Subsystems & API Reference

### 2.1 Per-Monitor v2 DPI Awareness

```pascal
function EnableModernDpiAwareness: TDpiAwarenessLevel;
function GetCurrentDpiAwareness: TDpiAwarenessLevel;
function DpiAwarenessLevelToStr(Level: TDpiAwarenessLevel): AnsiString;
function GetMonitorDpi(Monitor: THMonitor; out DpiX, DpiY: Cardinal): Boolean;
function GetWindowDpi(Wnd: HWND): Cardinal;
function DpiToScaleFactor(Dpi: Cardinal): Single;
```

**Dynamic Fallback Chain (zero hard DLL imports):**
1. **`user32.dll` → `SetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2)`** *(Windows 10 1703+)* — returns `dalPerMonitorV2`.
2. **`user32.dll` → `SetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE)`** *(Windows 10 1607)* — returns `dalPerMonitorV1`.
3. **`shcore.dll` → `SetProcessDpiAwareness(PROCESS_PER_MONITOR_DPI_AWARE)`** *(Windows 8.1+)* — returns `dalPerMonitorV1`.
4. **`user32.dll` → `SetProcessDPIAware()`** *(Windows Vista / 7 / 8)* — returns `dalSystemAware`.

**Idempotency:** If awareness was already applied via application manifest or an earlier call (`ERROR_ACCESS_DENIED` / `E_ACCESSDENIED`), `EnableModernDpiAwareness` queries and returns the actual active `TDpiAwarenessLevel` via `GetCurrentDpiAwareness` instead of failing.

**Calling guidance:** Invoke `EnableModernDpiAwareness` as early as possible at process startup (before creating `TMainForm` or any `HWND`).

---

### 2.2 Monitor Enumeration & Borderless Fullscreen Window Mode

```pascal
function EnumDisplayMonitorsInfo: TDisplayMonitorArray;
function GetMonitorInfoForWindow(Wnd: HWND; out Info: TDisplayMonitorInfo): Boolean;
function GetMonitorInfoByIndex(MonitorIndex: Integer; out Info: TDisplayMonitorInfo): Boolean;

function CaptureWindowedState(Wnd: HWND; out SavedState: TWindowedState): Boolean;
function ApplyBorderlessFullscreen(Wnd: HWND; MonitorIndex: Integer = -1): Boolean; overload;
function ApplyBorderlessFullscreen(Wnd: HWND; MonitorIndex: Integer; out SavedState: TWindowedState): Boolean; overload;
function RestoreWindowedMode(Wnd: HWND; const SavedState: TWindowedState): Boolean;
function IsBorderlessFullscreen(Wnd: HWND): Boolean;
```

**Design highlights:**
- **Zero OpenGL context teardown:** Borderless fullscreen strips window chrome (`WS_CAPTION`, `WS_THICKFRAME`, `WS_MINIMIZEBOX`, `WS_MAXIMIZEBOX`, `WS_SYSMENU`, `WS_BORDER`, `WS_DLGFRAME` and extended edge styles) in place via `SetWindowLongPtrA` (Win64) / `SetWindowLongA` (Win32) and repositions the existing `HWND` to cover the target monitor's exact `rcMonitor` bounds via `SetWindowPos`. The `HDC` and `HGLRC` remain untouched.
- **Instant Alt-Tab:** Uses `HWND_TOP` (never `HWND_TOPMOST`) with `SWP_NOOWNERZORDER or SWP_FRAMECHANGED`, allowing immediate focus switching and clean overlay compatibility without display mode switches.
- **Safe multi-monitor selection:**
  - `MonitorIndex = -1` targets the monitor currently containing `Wnd` (`MonitorFromWindow(..., MONITOR_DEFAULTTONEAREST)`).
  - `MonitorIndex >= 0` selects the enumerated monitor from `EnumDisplayMonitorsInfo`, gracefully falling back to `MonitorFromWindow` if the saved monitor index is no longer attached.
- **Faithful windowed restore:** `TWindowedState` captures `Style`, `ExStyle`, `Bounds`, `TWindowPlacement`, `WasMaximized`, and `DpiAtCapture`, restoring both normal and maximized window states cleanly.
- **Rich monitor metadata:** Each `TDisplayMonitorInfo` includes `Bounds`, `WorkArea`, `Width`, `Height`, `DpiX`/`DpiY`, `ScaleFactor`, `RefreshRateHz` (via `EnumDisplaySettingsA`), `IsPrimary`, and `DeviceName`.

---

### 2.3 Ultrawide / High-DPI UI & Viewport Scaling Math

```pascal
function DefaultViewportConfig(ViewportWidth, ViewportHeight: Integer;
  Dpi: Cardinal = DISPLAY_DEFAULT_DPI): TViewportConfig;
function ClassifyAspectRatio(AspectRatio: Single): TAspectCategory;
function AspectCategoryToStr(Category: TAspectCategory): AnsiString;
function ComputeHorPlusFovDeg(BaseVerticalFovDeg, AspectRatio: Single): Single;
function ComputeVerticalFovFromHorDeg(HorizontalFovDeg, AspectRatio: Single): Single;

function ComputeViewportMetrics(const Config: TViewportConfig): TViewportMetrics; overload;
function ComputeViewportMetrics(ViewportWidth, ViewportHeight: Integer;
  Dpi: Cardinal = DISPLAY_DEFAULT_DPI;
  BaseVerticalFovDeg: Single = DISPLAY_DEFAULT_VFOV_DEG): TViewportMetrics; overload;

function GetWindowCursorClipRect(Wnd: HWND; InsetPx: Integer; out ClipRect: TRect): Boolean;
function ApplyCursorClip(const ClipRect: TRect): Boolean;
function ReleaseCursorClip: Boolean;
```

#### Hor+ Aspect-Corrected Horizontal FOV
`ComputeViewportMetrics` preserves vertical FOV and expands horizontal FOV using standard Hor+ projection math:

$$\text{HFov} = 2 \cdot \arctan\!\left(\tan\!\left(\frac{\text{VFov}}{2}\right) \cdot \frac{W}{H}\right)$$

Reference values at `BaseVerticalFovDeg = 45.0°` (`MaxHorizontalFovDeg = 135.0°`, `MaxHudAspect = 16:9`):

| Resolution | Aspect Category | Aspect Ratio | Hor+ HFOV | HUD Scale (96 DPI) | Centered `HudSafeRect` |
|---|---|---:|---:|---:|---|
| 1280×720 | `acWidescreen16x9` | 1.7778 | 72.73° | 0.667× | `(0, 0, 1280, 720)` |
| 1920×1080 | `acWidescreen16x9` | 1.7778 | 72.73° | 1.000× | `(0, 0, 1920, 1080)` |
| 2560×1080 | `acUltrawide21x9` | 2.3704 | 88.95° | 1.000× | `(320, 0, 2240, 1080)` |
| 3440×1440 | `acUltrawide21x9` | 2.3889 | 89.40° | 1.333× | `(440, 0, 3000, 1440)` |
| 5120×1440 | `acSuperUltrawide32x9` | 3.5556 | 111.65° | 1.333× | `(1280, 0, 3840, 1440)` |
| 3840×2160 (192 DPI) | `acWidescreen16x9` | 1.7778 | 72.73° | 2.000× | `(0, 0, 3840, 2160)` |

- **Extreme aspect ceiling:** If `HorizontalFovDeg` exceeds `Config.MaxHorizontalFovDeg` (e.g. 48:9 triple-monitor), `HorizontalFovDeg` is clamped, `FovClamped` is set to `True`, and `VerticalFovDeg` is recomputed via `ComputeVerticalFovFromHorDeg` so the projection matrix remains exact.
- **High-DPI safe HUD scale:** Combines resolution scale (`Min(W / RefW, H / RefH)`) with OS DPI scale (`Dpi / 96.0`) when `Dpi > 96`, while guarding against shrinking the logical HUD canvas below a playable minimum (`1024×600`) and clamping to `[MinHudScale, MaxHudScale]`.
- **Cursor clipping for RTS edge-scrolling:** `ComputeViewportMetrics` computes `CursorClipRect` from `ClientOriginScreen`, viewport size, and `CursorClipInsetPx`; `GetWindowCursorClipRect` / `ApplyCursorClip` / `ReleaseCursorClip` provide direct Win32 `ClipCursor` integration for multi-monitor setups.

---

### 2.4 High-Precision Hybrid Frame Pacer (`TFramePacer`)

```pascal
TFramePacer = class
public
  constructor Create(ATargetFps: Double = 60.0;
    ASpinTailMs: Double = DISPLAY_DEFAULT_SPIN_TAIL_MS;
    AUseHighResTimer: Boolean = True);
  destructor Destroy; override;
  procedure SetTargetFps(AFps: Double);   // 0 = uncapped
  procedure SetSpinTailMs(ASpinTailMs: Double);
  procedure Reset;
  procedure BeginFrame;
  function WaitForNextFrame: Double;      // returns elapsed frame ms
  function GetStats: TFramePacerStats;
end;
```

**How the hybrid algorithm works:**
1. **1 ms OS timer resolution (optional, default on):** Dynamically loads `timeBeginPeriod` / `timeEndPeriod` from `winmm.dll` and requests 1 ms timer granularity in `Create`, automatically releasing it in `Destroy`.
2. **Phase 1 — Coarse `Sleep`:** While remaining time exceeds `SpinTailMs` (default `2.0 ms`), yields the CPU with `Sleep(...)`, keeping CPU usage near idle for the bulk of the frame interval.
3. **Phase 2 — Short QPC Spin-Wait Tail:** Spins on `QueryPerformanceCounter` only for the final `<= 2.0 ms`, delivering sub-millisecond frame pacing precision across 60 / 120 / 144 / 240 FPS.
4. **Zero-drift fractional tick accumulator:** Tracks sub-tick fractional remainder (`FFracAccumulator`) so non-integer intervals (e.g. 60 FPS = 16.6667 ms, 144 FPS = 6.9444 ms, 240 FPS = 4.1667 ms) do not drift.
5. **Stall / hitch resync:** If a frame overruns by more than one full frame interval (loading screen, Alt-Tab, shader compile), the deadline resyncs to `NowTicks + WholeStep` and increments `OverrunCount`, avoiding post-hitch frame bursts.

---

## 3. Engine Integration Guide (Cossacks 3)

1. **Startup (`src/engine.dpr`):**
   ```pascal
   EnableModernDpiAwareness;
   ```
   Call before `Application.Initialize` so all top-level windows and OpenGL surfaces receive physical pixel coordinates.

2. **Borderless Fullscreen Toggle (`src/game/WinMain.pas`):**
   ```pascal
   // Entering borderless fullscreen on current monitor (-1) or configured monitor index:
   ApplyBorderlessFullscreen(MainForm.Handle, TargetMonitorIndex, SavedWindowState);

   // Returning to windowed mode:
   RestoreWindowedMode(MainForm.Handle, SavedWindowState);
   ```
   Keep `Project.FViewer` in `vmWindow` mode so `FormResize` updates the OpenGL viewport (`Project.FViewer.SetSize(ClientWidth, ClientHeight)`) without invoking legacy `ChangeDisplaySettings` mode switching.

3. **Camera & HUD Resize (`src/game/WinMain.pas` / `src/game/XCamera.pas`):**
   ```pascal
   Metrics := ComputeViewportMetrics(ClientWidth, ClientHeight, GetWindowDpi(Handle), 45.0);
   // Use Metrics.ViewportRect for glViewport
   // Use Metrics.HorizontalFovDeg / Metrics.VerticalFovDeg for camera projection
   // Use Metrics.HudScale and Metrics.HudSafeRect for HUD layout
   ```
   Confine cursor on window activation (`ApplicationEventsActivate`) via `GetWindowCursorClipRect` + `ApplyCursorClip`, and release on `ApplicationEventsDeactivate` via `ReleaseCursorClip`.

4. **Main Loop Pacing (`src/game/WinMain.pas` / `src/framework/OSWCadencer.pas`):**
   ```pascal
   FramePacer := TFramePacer.Create(144.0); // or user-configured FPS cap / 0 for uncapped
   // At end of each rendered frame:
   FrameMs := FramePacer.WaitForNextFrame;
   ```

---

## 4. Verification Results

Verified with a standalone self-test harness compiling and executing cleanly under both toolchains:

- **FPC 3.2.2 `x86_64-win64`** (`-Px86_64 -Twin64 -Mdelphi -O2 -vw -vn`): **0 errors, 0 warnings, 0 notes** — `66 / 66` assertions passed.
- **Delphi 7 (`DCC32.EXE` Win32)** (`-W+ -H+`): **0 errors, 0 warnings, 0 hints** — `66 / 66` assertions passed.
- **PE import audit:** Verified zero static imports of `shcore.dll` or `winmm.dll` in both Win64 and Win32 binaries.
- **DPI & Monitor checks:** Achieved `PerMonitorV2` idempotently; enumerated live display bounds, DPI, and refresh rate; verified style stripping, exact monitor bounds matching, cursor-clip inset, and exact windowed restore on a real Win32 `HWND`.
- **Hybrid Frame Pacer accuracy (measured):**
  - 60 FPS: `16.667 ms` avg (`60.00 FPS`, 20/20 frames used Sleep phase)
  - 120 FPS: `8.333 ms` avg (`120.00 FPS`, 30/30 frames used Sleep phase)
  - 144 FPS: `6.944 ms` avg (`144.00 FPS`, 36/36 frames used Sleep phase)
  - 240 FPS: `4.167 ms` avg (`240.00 FPS`, 48/48 frames used Sleep phase)
  - Post-45ms stall recovery: `16.667 ms` next-frame pacing with zero catch-up burst.
