# Camera System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/camera/{_misc,info,track,dyn,elastic}.c`
(141 functions across 5 sub-buckets). Date: 2026-05-18.

Addendum 2026-10-16: [presets](../../decomp/experiments/camera-presets-20261016/README.md)
and [motion](../../decomp/experiments/camera-motion-20261016/README.md) now
have compilable Pascal bodies with exact machine-byte match. Below is the
original pseudocode overview; take exact ABI/fields from the new proofs.
In particular, step `007A66D0` reads camera `+E8` → manager `+114`, divides
time by `1000`, accumulates `Double` delta into `Single` elapsed `+130`,
and computes `-Cos(elapsed/duration*Pi)/2+0.5` for two vectors. A native
test with explicit steps confirmed intermediate values and stopping at
600 ms; natural animation on a loaded map has not yet been tested.

## Summary

The camera in Cossacks 3 is a complex subsystem with **three independent
layers**:

1. **Live camera** (`camera/_misc`, 68 funcs) — current position, FOV,
   user control, constraints. Direct control.
2. **`CameraInfo` / presets** (`camera/info`, 18 funcs) — saved camera
   snapshots with interpolation between them. Used for cutscenes and view
   switches.
3. **`CameraTrack` / waypoints** (`camera/track`, 24 funcs) — animated
   tracks (sequences of points) along which the camera moves automatically.
   Used for scripted cinematic flythroughs.

Plus two specialized behavioral models:
- **`DynCamera`** (`camera/dyn`) — dynamic (physical inertia?)
- **`ElasticCamera`** (`camera/elastic`) — elastic (snap-back)

## Architecture

```
DMScriptRoot
  └─ +0x4c  submanager
       ├─ ?  → FUN_00710280  CameraManager (live camera state)
       ├─ ?  → FUN_00710270  CameraInfoManager (presets collection)
       └─ ?  → FUN_00705df4  CameraTrackManager (animated tracks)
```

Three separate submanager getters — **three distinct sub-objects** inside
the submanager. Exact offsets require decompiling those `FUN`s.

## Live Camera API (`camera/_misc`, 68 funcs)

### Position and Orientation

- `GetCameraAbsolutePosition(var x, y, z: Float)` — world coordinates
- `GetCameraTargetPosition` — where the camera is looking
- `GetCameraAbsoluteForwardDirection`, `BackwardDirection`,
  `LeftDirection`, `RightDirection` — view directions
- `GetCameraAbsoluteHeightByXZ(x, z): Float` — surface height at the given
  XZ point (for clamping camera height to terrain)
- `GetCameraPosition` — relative position (in scene coordinates)
- `GetCameraHeightTarget` / `SetCameraHeightTarget` — target height

### FOV / Focal Length / Depth of Field

- `GetCameraFieldOfViewByFocalLength(fl): Float` — conversion
- `GetCameraFocalLengthByFieldOfView(fov): Float` — inverse conversion
- `GetCameraFocalLengthInfo` / `Set` — current focal length
- `GetCameraDepthOfView / SetCameraDepthOfView` — DOF
- `GetCameraDynamicDOF / SetCameraDynamicDOF(bool)` — dynamic DOF toggle
- `GetCameraDynamicFocalLength / Set(bool)` — same for focal length
- `GetCameraFrustumQuadrangle(...)` — visibility quad (for minimap/culling
  and FOW)

### User Control

- `GetCameraControlMode / SetCameraControlMode(int)` — user control mode
  (standard / free / locked?)
- `GetCameraControlMouseWheelDistance / Rotate / Set*` — mouse wheel
  behavior (distance = zoom, rotate = rotate)
- `GetCameraMouseDistanceSpeed / Set` — zoom sensitivity
- `GetCameraMouseRotateFactor / Set` — rotation sensitivity
- `SetCameraEventDistance` / `SetCameraEventWheelDelta` — programmatically
  simulate user input

### Constraints

- `GetCameraBounded / SetCameraBounded(bool)` — clamp to map borders
- `GetCameraRestrictInfo / SetCameraRestrictInfo(...)` — height, angle,
  and distance limits (large, 117 / 120 byte bodies)
- `GetCameraFreeRotationMode / GetFreeRotationInfo / SetFreeRotationInfo` —
  free-rotation settings

### Mark-Object (Follow Camera)

- `GetCameraMarkObjectHandle / SetCameraMarkObjectByHandle(handle)` —
  attach camera to an object
- `GetCameraMoveToMarkObject / Set` — move toward marked object
- `GetCameraTurnToMarkObject / Set` — rotate toward it
- `Get/SetCameraMoveSpeedToMark` — movement speed
- `Get/SetCameraTurnSpeedToMark` — rotation speed
- `GetCameraRelativeMarkQuarter` — which quadrant of the marked object is
  in frame

This is a **follow camera**, typical for RTS games — click a unit and the
camera smoothly centers on it. Speed parameters allow tuning the feel.

### Miscellaneous

- `GetCameraExist(...)` — check whether camera exists
- `GetCameraHandle / GetCameraTargetHandle` — handles of camera and target
- `IsCameraMoveToPosition` — whether currently moving
- `GetCameraDistToGroups / Set` — distance to selected groups
- `GetCameraDistanceToTargetObject` — distance to target
- `GetCameraSceneScale / Set` — scene scale (for zoom levels)
- `GetCameraAutoRayCast / Set(bool)` — automatic raycast from camera
  (for targeting / tooltips)
- `GetCameraProgressEnable / Set(bool)` — enable "progress" (animated movement)

## `CameraInfo` API (`camera/info`, 18 funcs)

`CameraInfo` provides **named camera presets**. You can save the current
position + orientation + parameters and reload them later.

- `AddCameraInfo(name)` — create empty preset
- `DeleteCameraInfo(name)` — delete
- `CameraInfoSaveFromCurrentView(name)` — save current view
- `CameraInfoLoadToCurrentView(name)` — load preset
- `CameraInfoAssignFromCamera(toname, fromname)` — copy
- `CameraInfoSaveWithProperties / LoadWithProperties` — same + DOF/FOV/etc.
- `CameraInfoReadProperties / ReadDepthOfView / WriteDepthOfView` —
  access individual preset fields
- `CameraInfoNormalizeToElastic / NormalizeToFreeRotation` — convert
  between camera model types
- `GetCameraInfoCount / GetCameraInfoNameByIndex` — iteration
- `Get/SetCameraInfoSmoothingTime` — interpolation duration on load
- `Get/SetCameraInfoSmoothingChange(bool)` — toggle smooth transitions

**Smoothing** provides a gradual transition between presets instead of an
instant jump. Used in cutscenes and view switches.

## `CameraTrack` API (`camera/track`, 24 funcs)

`CameraTrack` is a **sequence of waypoints** along which the camera moves
with animation.

- `AddCameraTrack(): Integer` — create a new track
- `AddCameraTrackPoint(...)` — add a waypoint
- `DeleteCameraTrack(name) / DeleteCameraTrackPointByIndex(...)` — delete
- `CameraTrackClear / CameraTrackListClear` — clear

### Identification

- `GetCameraTrackListCount` — number of tracks
- `GetCameraTrackIndexByName(name) / NameByIndex(ind)`
- `GetCameraCurrentTrackIndex / SetCameraCurrentTrackIndex` — active track

### Playback Control

- `Get/SetCameraTrackListEnable(bool)` — enable tracks
- `Get/SetCameraTrackMovementMode(...)` — movement mode along track
  (linear / smooth / loop?)
- `SetCameraTrackAccelerationFactor` — acceleration between waypoints

### Smoothing

- `Get/SetCameraTrackSmooth(bool)` — enable smooth interpolation
- `Get/SetCameraTrackSmoothMoveTime` — interpolation duration
- `Get/SetCameraTrackSmoothMoveStep` — interpolation step
- `SetCameraTrackSmoothMoveStepInterval` — interval between steps
- `Get/SetCameraTrackSmoothLocalMoveTime / LocalMoveStep /
   LocalMoveStepInterval` — same for **local** movements

**Local vs. Global smoothing** — two levels of smoothing. Global handles
motion between track waypoints. Local handles micro-movements within a
single point (likely subtle sway/tremor to make camera motion feel alive).

## `DynCamera` and `ElasticCamera`

Not analyzed in detail, though the bucket names show:
- **`DynCamera`** — physical inertia response to user input
- **`ElasticCamera`** — elasticity / snap-back after user control is
  interrupted

These are **two independent camera models** that can be switched between
(via `CameraInfoNormalizeToElastic`).

## Architectural Conclusions

1. **Three parallel camera subsystems**: live (real-time control), info
   (presets), track (animated paths). They are **independent** and can be
   used separately or together.

2. **Rich smoothing controls**: separate interpolation parameters for
   presets and tracks, giving cutscene cameras a smooth, cinematic feel
   rather than jerky motion.

3. **DOF / FocalLength** — realistic bokeh support. Not for gameplay, meant
   for cinematic sequences.

4. **Mark-object follow** — standard RTS pattern, flexibly configurable
   (separate move and turn speeds, relative quarter, etc.).

5. **3 separate submanager getters** (`FUN_00710280 / 00710270 / 00705df4`) —
   each subsystem lives in its own slot in the submanager. Thus the camera
   is **not a monolith**, but three distinct modules.

## Open Questions

1. **Decompile `FUN_00710280 / 00710270 / 00705df4`** — obtain exact
   offsets for `CameraManager` / `CameraInfoManager` / `CameraTrackManager`
   in the submanager struct.
2. **Exact values of `ControlMode`, `MovementMode`** — check call sites in
   scripts or real calls in game scripts.
3. **Does the camera affect gameplay RNG?** If the `OnCameraRotate` event
   (see `findings/systems/gui_event_dispatch.md`) triggers an SM state that
   calls `Random()`, that is a potential multiplayer sync bug.
4. **`DynCamera` + `ElasticCamera`** — detailed breakdown of the models if
   useful for mods.

## Cross-References

- `findings/systems/gui_event_dispatch.md` — `OnCameraRotate`, `OnCameraDistance`
  events let scripts intercept camera input.
- `findings/meta/struct_layouts.md` — submanager has 3 undocumented
  camera-related fields.
- Public `internals/engine/animation_system.md` — animation system works
  with the camera via the same `.aaf`/`.acl` model.
