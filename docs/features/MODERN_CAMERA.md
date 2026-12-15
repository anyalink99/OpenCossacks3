# Modern RTS Camera (`XCameraModern`)

`src/engine_ext/XCameraModern.pas` implements an opt-in, modern RTS camera controller for Cossacks 3 (Act 2). It is a standalone, pure-math Pascal unit with zero VCL/OpenGL/scene dependencies that compiles cleanly with **0 errors and 0 warnings** under both **Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`)** and **Borland Delphi 7.1 (`DCC32.EXE`)**.

## Key Capabilities

1. **Opt-in `[ModernCamera]` configuration in `cossacks.ini`**
   - Disabled by default (`Enabled=0`) when the `[ModernCamera]` section is absent, preserving 100% vanilla behavior until opted in.
   - Locale-independent floating-point serialization (`System.Str` / `System.Val` with `.` decimal separator) so `cossacks.ini` works identically across all Windows regional settings.
2. **Unlocked Tactical & Strategic Zoom Altitude**
   - Raises the zoom ceiling (`MaxHeight=1600.0`, configurable up to `8000.0`) far beyond the vanilla `FRestrictInfo.SphereHeight`/`SphereLength` cap while allowing close tactical inspection (`MinHeight=60.0`).
   - Optional altitude-proportional scroll steps (`ProportionalZoom=1`) so each mouse-wheel notch feels equally responsive near the ground and at strategic overview height.
   - Automatic far-clip / depth-of-view scaling (`EffectiveFarClip = BaseDepthOfView + CurrentHeight * DepthOfViewHeightFactor`) to prevent terrain clipping when zoomed far out.
3. **Frame-Rate Independent Exponential Damping**
   - Smooth zoom, pitch, yaw, and pan interpolation using exact continuous-time exponential decay (`alpha = 1 - exp(-k * dt)`), giving identical trajectories at 30, 60, 144, and 240 FPS.
   - Shortest-arc yaw interpolation across the `±180°` wrap boundary.
4. **Tactical Pitch Curve + Free-Pitch Hold**
   - Smoothly tilts from a shallow tactical angle at `MinHeight` (`MinPitchDeg=22°`) toward a near-top-down overview at `MaxHeight` (`MaxPitchDeg=78°`) via a power curve (`AutoPitchPower=0.65`).
   - Optional free-pitch hold (`AllowFreePitchHold=1`) allowing manual elevation control within `[FreePitchMinDeg, FreePitchMaxDeg]` (`12°..86°`, strictly below `90°` to avoid gimbal lock), with optional automatic return to the curve on zoom (`ReturnToPitchCurveOnZoom=1`).
5. **Modern Panning (WASD, Edge-Scroll, Middle-Mouse Drag)**
   - Camera-yaw-relative ground panning with diagonal vector normalization, altitude-proportional speed scaling, and independent acceleration (`PanAcceleration`) and coast-down deceleration (`PanDeceleration`).
   - Screen-edge scrolling with configurable pixel margin (`EdgeScrollMarginPx`) and window-focus guard.
   - Screen-space grab-and-pull middle-mouse drag scaled to the exact ground plane span at `CurrentHeight` and `EffectiveVFOVDeg`.
6. **Automatic Ultrawide (21:9 / 32:9) FOV & Focal-Length Compensation**
   - Hor+ scaling for ultrawide monitors with a configurable maximum horizontal FOV ceiling (`MaxHorizontalFOVDeg=120°`) to prevent peripheral fisheye distortion on 32:9 / multi-monitor setups.
   - Direct `TOSWCamera.FocalLength` compensation matching `OSWScene.pas`'s `ApplyPerspective` projection math across 1080p, 1440p, 4K, 21:9, and 32:9 viewports.

---

## Camera Mathematics

### 1. Coordinate System & Pose Geometry

`TModernCameraController` matches the right-handed OpenGL convention of `TXCamera` (`src/game/XCamera.pas:463-485`) and `TOSWCamera.Apply` (`src/framework/OSWScene.pas:4508-4540`):

- World axes: `+X` right, `+Y` up (altitude / terrain elevation), `-Z` forward at `Yaw = 0°`.
- Focus point on terrain: `T = (TargetPos.X, TargetPos.Y, TargetPos.Z)` (maps to `TXCamera.FTargetPosition`).
- Relative eye offset: `O = (CameraOffset.X, CameraOffset.Y, CameraOffset.Z)` (maps to `TXCamera.FCameraPosition`).
- Absolute eye position: `C = T + O`.

Given current altitude `H = CurrentHeight`, depression pitch angle `P = CurrentPitchDeg` (clamped to `[5°, 88°]`), and azimuth `Y = CurrentYawDeg`:

```text
HorizDist = H / tan(P)

CameraOffset.X = -sin(Y) * HorizDist
CameraOffset.Y =  H
CameraOffset.Z =  cos(Y) * HorizDist
```

At `Y = 0°`, the camera sits at `(0, H, +HorizDist)` looking along `(0, -H, -HorizDist)` toward target `T`, matching `TXCamera.ResetCamera` (`FPosition = (0, 12, 6)`, `FDirection = (0, 0, -1)`).

The camera-relative ground movement basis used for WASD, edge-scroll, and middle-mouse drag is:

```text
Forward = (-sin(Y), 0, -cos(Y))
Right   = ( cos(Y), 0, -sin(Y))
```

### 2. Frame-Rate Independent Exponential Damping

Unlike vanilla `TXCamera.DoMoveElastic` / `DoMoveFreeRotation` (which accumulate discrete `StepTime*` buckets and call linear `Lerp(cur, dst, Step)`), `XCameraModern` uses continuous-time exponential damping:

```text
alpha(k, dt) = 1 - exp(-k * dt)
x(t + dt)    = x(t) + (x_target - x(t)) * alpha(k, dt)
```

For any sequence of substeps summing to `T` (`dt_1 + dt_2 + ... + dt_n = T`):

```text
prod(1 - alpha(k, dt_i)) = prod(exp(-k * dt_i)) = exp(-k * T)
```

Therefore, 60 Hz, 144 Hz, and 240 Hz frame rates converge to the exact same state over any elapsed interval `T`.

For yaw interpolation, the angular error is wrapped to `[-180°, 180°)` before damping:

```text
deltaYaw = WrapAngleDeg(DesiredYawDeg - CurrentYawDeg)
CurrentYawDeg = WrapAngleDeg(CurrentYawDeg + deltaYaw * alpha(k_yaw, dt))
```

### 3. Auto-Pitch Curve

Normalized zoom ratio:

```text
r = clamp((Height - MinHeight) / (MaxHeight - MinHeight), 0, 1)
Pitch(r) = MinPitchDeg + (MaxPitchDeg - MinPitchDeg) * r^(AutoPitchPower)
```

- `AutoPitchPower < 1.0` (default `0.65`) rises rapidly out of close-up view into a readable RTS isometric angle, then gently approaches top-down at high altitudes.
- When `AllowFreePitchHold` is enabled and the user holds free-pitch or applies manual pitch deltas, `FreePitchActive` detaches pitch from the curve and clamps within `[FreePitchMinDeg, FreePitchMaxDeg]`. If `ReturnToPitchCurveOnZoom=1` and the free-pitch key is not held, the next zoom wheel input smoothly re-engages the curve.

### 4. Smooth Panning & Middle-Mouse Drag

- WASD input `(RightAxis, ForwardAxis)` and edge-scroll input `(Ex, Ey)` are summed in camera-local XZ space and normalized if `|input| > 1.0` so diagonal scrolling never exceeds cardinal speed.
- Altitude speed scaling:
  ```text
  HeightScale = max(0.25, 1.0 + (CurrentHeight / DefaultHeight - 1.0) * PanHeightScale)
  ```
- World-space velocity `V` damps toward `TargetVel` at rate `PanAcceleration` while input is active and toward `(0, 0)` at rate `PanDeceleration` on release.
- Middle-mouse pixel drag `(dPx, dPy)` converts pixels directly to ground-plane world units at the current altitude and vertical FOV:
  ```text
  WorldPerPixel = (2 * CurrentHeight * tan(EffectiveVFOV / 2) / ViewportHeight) * MiddleDragSensitivity
  DesiredTarget += (-dPx * Right + dPy * Forward) * WorldPerPixel
  ```
  Dragging the cursor right pulls the terrain right (moving camera target left), matching modern RTS grab-pan feel.

### 5. Ultrawide FOV & `TOSWCamera.FocalLength` Compensation

In `src/framework/OSWScene.pas` (`TOSWCamera.ApplyPerspective`, lines 4567–4596), Cossacks 3 constructs its perspective frustum as:

```text
Right     = (Width  / MaxDimension) * NearPlaneBias / (2 * SceneScaleX)
Top       = (Height / MaxDimension) * NearPlaneBias / (2 * SceneScaleY)
NearPlane = FocalLength * (2 * DPI / 25.4) / MaxDimension * NearPlaneBias
```

Dividing `Right / NearPlane` and `Top / NearPlane` cancels `MaxDimension` and `NearPlaneBias`:

```text
tan(HFOV / 2) = (25.4 * ViewportWidth)  / (4 * DPI * FocalLength * SceneScaleX)
tan(VFOV / 2) = (25.4 * ViewportHeight) / (4 * DPI * FocalLength * SceneScaleY)
```

Notice two consequences in the vanilla engine:
1. Increasing resolution height (e.g. `1080p` → `1440p` or `4K`) at fixed `FocalLength = 50` inadvertently changes `VFOV` unless `FocalLength` scales proportionally with `ViewportHeight`.
2. On super-ultrawide monitors (32:9 / 48:9), uncapped Hor+ scaling can push `HFOV` past `120°`, causing severe peripheral stretching.

`XCameraModern` solves both via `ComputeUltrawideFOV` and `ComputeCompensatedFocalLength`:

```text
# 1. Hor+ with optional UltrawideBlend (0 = pure Hor+) and hard MaxHorizontalFOVDeg cap
HorPlusHFOV = 2 * atan(tan(BaseVFOV / 2) * Aspect)
TargetHFOV  = min(MaxHorizontalFOVDeg, lerp(HorPlusHFOV, BaseHFOV, UltrawideBlend))
EffectiveVFOV = 2 * atan(tan(TargetHFOV / 2) / Aspect)

# 2. Exact TOSWCamera.FocalLength mapping
EffectiveFocalLength = BaseFocalLength
                     * (ViewportHeight / ReferenceViewportHeight)
                     * (tan(BaseVFOV / 2) / tan(EffectiveVFOV / 2))
```

Verified outputs (`BaseFocalLength = 50.0`, `ReferenceViewportHeight = 1080`, `UltrawideBlend = 0.0`, `MaxHorizontalFOVDeg = 120.0`):

| Resolution | Aspect | Base VFOV | Effective VFOV | Effective HFOV | Compensated `FocalLength` |
| --- | --- | --- | --- | --- | --- |
| `1920x1080` | 16:9 (`1.78`) | `45.00°` | `45.00°` | `72.73°` | `50.00` |
| `2560x1080` | 21:9 (`2.37`) | `45.00°` | `45.00°` | `88.95°` | `50.00` |
| `3440x1440` | 21:9 (`2.39`) | `45.00°` | `45.00°` | `89.40°` | `66.67` |
| `5120x1440` | 32:9 (`3.56`) | `45.00°` | `45.00°` | `111.65°` | `66.67` |
| `5120x1440` | 32:9 (`3.56`) | `55.00°` | `51.95°` | `120.00°` *(capped)* | `71.24` |

---

## INI Configuration (`cossacks.ini`)

Add the `[ModernCamera]` section to `cossacks.ini` to opt in. All keys are optional; omitted keys fall back to `DefaultModernCameraConfig` and out-of-range values are clamped by `SanitizeModernCameraConfig`.

```ini
[ModernCamera]
Enabled=1

; Unlocked altitude limits (world units above target terrain)
MinHeight=60.0
MaxHeight=1600.0
DefaultHeight=420.0
ZoomStep=85.0
ProportionalZoom=1

; Frame-rate independent exponential damping rates (1/s; <=0 falls back to SmoothFactor)
SmoothFactor=12.0
ZoomSmoothFactor=10.0
PitchSmoothFactor=12.0
YawSmoothFactor=14.0
PanSmoothFactor=14.0

; Tactical pitch curve & optional free-pitch hold (degrees from horizon)
AutoPitchCurve=1
AutoPitchPower=0.65
MinPitchDeg=22.0
MaxPitchDeg=78.0
AllowFreePitchHold=1
FreePitchMinDeg=12.0
FreePitchMaxDeg=86.0
ReturnToPitchCurveOnZoom=1

; Panning (edge-scroll, WASD, middle-mouse drag) & rotation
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

; Ultrawide (21:9 / 32:9) FOV & focal-length compensation
UltrawideFOVCompensation=1
BaseVerticalFOVDeg=45.0
ReferenceAspectRatio=1.777778
MaxHorizontalFOVDeg=120.0
UltrawideBlend=0.0
BaseFocalLength=50.0
ReferenceViewportHeight=1080
BaseDepthOfView=2400.0
DepthOfViewHeightFactor=2.5
```

| Key | Type | Default | Description |
| --- | --- | --- | --- |
| `Enabled` | Bool (`0`/`1`) | `0` | Opt-in master switch. When `0` or section absent, vanilla `TXCamera` runs untouched. |
| `MinHeight` | Float | `60.0` | Closest tactical altitude above ground (`>= 5.0`). |
| `MaxHeight` | Float | `1600.0` | Unlocked strategic overview altitude (`<= 8000.0`). |
| `DefaultHeight` | Float | `420.0` | Initial height on reset and reference height for speed/zoom scaling. |
| `ZoomStep` | Float | `85.0` | Base altitude delta per mouse-wheel notch. |
| `ProportionalZoom` | Bool | `1` | Scales `ZoomStep` by `clamp(DesiredHeight / DefaultHeight, 0.35, 3.0)`. |
| `SmoothFactor` | Float | `12.0` | Master exponential damping rate (`1/s`). |
| `ZoomSmoothFactor` | Float | `10.0` | Zoom damping rate (`<= 0` uses `SmoothFactor`). |
| `PitchSmoothFactor` | Float | `12.0` | Pitch damping rate (`<= 0` uses `SmoothFactor`). |
| `YawSmoothFactor` | Float | `14.0` | Yaw damping rate (`<= 0` uses `SmoothFactor`). |
| `PanSmoothFactor` | Float | `14.0` | Target XZ position follow rate (`<= 0` uses `SmoothFactor`). |
| `AutoPitchCurve` | Bool | `1` | Couples target pitch to zoom ratio unless free-pitch is active. |
| `AutoPitchPower` | Float | `0.65` | Exponent of zoom-to-pitch curve (`0.1 .. 4.0`). |
| `MinPitchDeg` | Float | `22.0` | Auto-pitch angle at `MinHeight`. |
| `MaxPitchDeg` | Float | `78.0` | Auto-pitch angle at `MaxHeight`. |
| `AllowFreePitchHold` | Bool | `1` | Enables manual free-pitch control beyond auto curve. |
| `FreePitchMinDeg` | Float | `12.0` | Minimum allowed manual pitch (`>= 5°`). |
| `FreePitchMaxDeg` | Float | `86.0` | Maximum allowed manual pitch (`<= 88°`, avoids gimbal lock). |
| `ReturnToPitchCurveOnZoom` | Bool | `1` | Re-engages `AutoPitchCurve` when scrolling if free-pitch is not held. |
| `EdgeScrollEnabled` | Bool | `1` | Enables screen-edge cursor panning. |
| `EdgeScrollMarginPx` | Int | `16` | Active screen-edge border thickness in pixels (`1..256`). |
| `EdgeScrollSpeed` | Float | `650.0` | Edge-scroll speed (world units/sec at `DefaultHeight`). |
| `WasdPanEnabled` | Bool | `1` | Enables WASD / arrow-key panning. |
| `WasdPanSpeed` | Float | `750.0` | Keyboard pan speed (world units/sec at `DefaultHeight`). |
| `MiddleDragPanEnabled` | Bool | `1` | Enables middle-mouse grab-and-pull panning. |
| `MiddleDragSensitivity` | Float | `1.0` | Multiplier on screen-to-world drag conversion. |
| `PanAcceleration` | Float | `14.0` | Velocity ramp-up damping rate (`1/s`). |
| `PanDeceleration` | Float | `12.0` | Velocity coast-down damping rate (`1/s`). |
| `PanHeightScale` | Float | `1.0` | How strongly pan speed scales with altitude (`0.0` = constant speed). |
| `YawRotateSpeedDeg` | Float | `90.0` | Continuous keyboard yaw rotation speed (`deg/s`). |
| `MouseRotateSensitivity` | Float | `0.25` | Mouse drag yaw/pitch orbit sensitivity (`deg/px`). |
| `UltrawideFOVCompensation` | Bool | `1` | Enables Hor+ FOV and `FocalLength` compensation. |
| `BaseVerticalFOVDeg` | Float | `45.0` | Reference vertical FOV at `ReferenceAspectRatio`. |
| `ReferenceAspectRatio` | Float | `1.777778` | Baseline aspect ratio (`16/9`). |
| `MaxHorizontalFOVDeg` | Float | `120.0` | Upper bound on horizontal FOV for 32:9 / triple-screen displays. |
| `UltrawideBlend` | Float | `0.0` | `0.0` = pure Hor+, `1.0` = pure Vert-. |
| `BaseFocalLength` | Float | `50.0` | Baseline `TOSWCamera.FFocalLength` at `ReferenceViewportHeight`. |
| `ReferenceViewportHeight` | Int | `1080` | Baseline viewport height (px) where `BaseFocalLength` is calibrated. |
| `BaseDepthOfView` | Float | `2400.0` | Minimum far clip / depth of view distance. |
| `DepthOfViewHeightFactor` | Float | `2.5` | Additional far clip per unit of camera altitude. |

---

## Exact Engine Hook Points (`XCamera*.pas` & Related Units)

When wiring `TModernCameraController` into the Act 2 standalone / Win64 engine (without touching Act 1 byte-exact recovery layers), hook at the following exact sites while preserving all ABI/script invariants documented in `decomp/recovered/CAMERA.md`:

### 1. Configuration Load & Lifecycle (`src/game/WinMain.pas` + `src/game/XCamera.pas`)
- **Config load:** `src/game/WinMain.pas:406` (immediately after `cossacks.ini` is parsed) — call `LoadModernCameraConfig('cossacks.ini', ModernCfg)`.
- **Controller ownership:** Attach a `FModernController: TModernCameraController` instance alongside `TXCamera` (in Act 2 standalone/Win64 builds where `TXCamera` size is no longer locked to `$3D4`) or in a companion registry keyed by `TXCamera` if ABI layout stability is desired.
- **Map bounds sync:** In `TXCamera.InitDefaultProperties` (`src/game/XCamera.pas:498-531`) and `TXCamera.SetRestrictInfo` (`src/game/XCamera.pas:2586-2593`, VA `$7AB648`), call:
  ```pascal
  ModernCam.SetMapBounds(FRestrictInfo.MinX, FRestrictInfo.MaxX,
    FRestrictInfo.MinZ, FRestrictInfo.MaxZ, emCameraRestrict in FElasticModes);
  ```

### 2. Per-Frame Camera Update (`src/game/XCamera.pas` — `TXCamera.DoProgress`)
- **Hook site:** `TXCamera.DoProgress(const Times: TProgressTimes)` (`src/game/XCamera.pas:819-882`, native VA `$7A6430`).
- **Critical bypass guard (preserves cinematics, presets, and `TXCameraTrack`):**
  Only drive the camera from `TModernCameraController` when:
  - `ModernCam.Config.Enabled` is `True`,
  - `FAllowElasticMode` is `True` (interactive RTS gameplay),
  - **None** of the scripted / transition modes are active: `not FMoveToTarget`, `not FTransitionActive`, `not FMoveToMarkObject`, `not FTurnToMarkObject`, `not FTracking`, `FElasticTargetObject = nil`, and `TXCameraTrackList.FActive = False` (`src/game/XCameraTrack.pas:150`, `DoProgress` at line 171 / VA `$599B0C`).
  - Whenever any scripted transition or `TXCameraTrack` finishes, call `ModernCam.SyncFromEngine(FTargetPosition[0], FTargetPosition[1], FTargetPosition[2], FCameraPosition[0], FCameraPosition[1], FCameraPosition[2])` so interactive control resumes seamlessly with zero camera pop.
- **Interactive step (replaces lines 853–862 when active):**
  ```pascal
  ModernCam.SetTerrainHeight(TerrainRayCastByPosition(ModernCam.TargetPos.X, ModernCam.TargetPos.Z));
  ModernCam.Update(Times.DeltaTime);
  ModernCam.GetEnginePositions(
    FTargetPosition[0], FTargetPosition[1], FTargetPosition[2],
    FCameraPosition[0], FCameraPosition[1], FCameraPosition[2]
  );
  if FBounded then
    RestrictCamera(FTargetPosition);
  ```
- **Optics & Far Clip (replaces/augments `ModifyFocalLength` at line 878, VA `$7AD9B4`):**
  ```pascal
  if ModernCam.Config.UltrawideFOVCompensation then
  begin
    SetFocalLength(ModernCam.EffectiveFocalLength);
    if DepthOfView < ModernCam.EffectiveFarClip then
      SetDepthOfView(ModernCam.EffectiveFarClip);
  end;
  ```
- **Transform commit:** Lines 879–880 (`FPosition.SetAsAffineVector(FCameraPosition); TargetObject.FPosition.SetAsAffineVector(FTargetPosition);`) automatically trigger `TXCamera.CoordinateChanged` (`XCamera.pas:2559`) → `CalculateDirectionVectors` (`XCamera.pas:1692`) and update the OpenGL view matrix.

### 3. Zoom, Rotate, and Pan Input Hooks (`src/game/XManager.pas`)
- **Mouse wheel zoom:** `TXGameManager.MouseWheel` (`src/game/XManager.pas:2763-2771`, VA `$741B50`):
  - When `ModernCam.Config.Enabled`, call `ModernCam.AddZoomDelta(WheelDelta / 120.0)` instead of stepping `FElasticDistance ± FGameVars.MouseDistanceSpeed`.
- **Orbit / Free-pitch drag:** `TXGameManager` event dispatch (`src/game/XManager.pas:2436-2444`, inside `$740AB8`):
  - Route `FEventOffsetX` to `ModernCam.AddYawDelta(FEventOffsetX * ModernCam.Config.MouseRotateSensitivity)`.
  - Route `FEventOffsetY` to `ModernCam.AddPitchDelta(-FEventOffsetY * ModernCam.Config.MouseRotateSensitivity)` when free-pitch hold is active (`ModernCam.SetFreePitchHold(True)`).
- **Keyboard WASD + Q/E + Edge-scroll + Middle-mouse drag:**
  - In `TXGameManager.KeyDown`/`KeyUp` (`XManager.pas:2787-2801`) or per-frame input poll, call `ModernCam.SetWasdInput(RightAxis, ForwardAxis)` and `ModernCam.SetYawInput(YawRate)`.
  - On mouse move, feed cursor coordinates to `ModernCam.UpdateEdgeScrollFromCursor(X, Y, WindowFocused)` and middle-button drag deltas to `ModernCam.AddMiddleMouseDrag(DX, DY)`.
- **Viewport resize:** Whenever the render buffer / window resizes (before `TOSWCamera.ApplyPerspective`, `src/framework/OSWScene.pas:4544`, VA `$4CDD9C`), call `ModernCam.SetViewportSize(Width, Height)`.

### 4. Scripted API & Preset Compatibility (`decomp/recovered/CAMERA.md`)
- `CameraInfoLoadToCurrentView` / `CameraInfoLoadWithProperties` (`TXCameraList.SetCurrentCamera`, `XCamera.pas:2198`, VA `$7AA23C`) sets `FTransitionActive := True` (or applies immediately when `FInfoSmoothingChange = False`). Because `TXCamera.DoProgress` yields to `FTransitionActive` and syncs back via `SyncFromEngine` on completion, all 18 `stdcall` `CameraInfo*` APIs, `TXCameraTrack` splines (`src/game/XCameraTrack.pas`), and mission scripts remain 100% compatible.

---

## Build & Verification

### FPC 3.2.2 (`x86_64-win64`)
```powershell
python tools/build_win64.py --out-dir .local/build_win64_cam src/engine_ext/XCameraModern.pas
```

### Delphi 7.1 (`Win32`)
```powershell
decomp\recovered\tools\Delphi71\bin\DCC32.EXE -Q -B `
  -U"decomp\recovered\tools\Delphi71\lib;src\engine_ext" `
  -N".local\build_win32_cam" src\engine_ext\XCameraModern.pas
```

### Built-In Self-Test
Call `XCameraModern.RunModernCameraSelfTest` from any Win64 or Win32 console runner. It deterministically validates:
- Default opt-in (`Enabled = False`) and config sanitization (including gimbal-lock prevention `< 90°`),
- Locale-independent `[ModernCamera]` INI save/load round-trip,
- Frame-rate independence of exponential damping (60 Hz vs 240 Hz within `1e-7`),
- Shortest-arc yaw wraparound across `±180°`,
- Unlocked zoom range (`MinHeight` .. `MaxHeight >= 1600`) and clamping,
- Auto-pitch curve monotonicity and free-pitch hold override/re-engagement,
- WASD acceleration/deceleration, edge-scroll, middle-mouse drag, and 2D map bounds clamping,
- Ultrawide Hor+ FOV, 32:9 / 48:9 `MaxHorizontalFOVDeg` capping, and `TOSWCamera.FocalLength` scaling,
- `SyncFromEngine` / `GetEnginePositions` round-trip accuracy.
