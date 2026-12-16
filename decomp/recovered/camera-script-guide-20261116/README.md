# Camera Script APIs, November 16, 2026

This supplements the historical [camera guide](../CAMERA.md). 91 new Pascal callback
bodies / 3,821 unique indexed bytes have been integrated into the main build. The
camera subsystem now has 150 proved bodies in total: 149 bodies across camera layers
plus the already counted `GetCameraInfoManager` from another layer. Accepting a new
callback means an exact Pascal/MAP/CFG/ABI/link replay match; in-game behavior of
editing these script APIs has not been separately tested.

| Source | Supported Edits | Eliminated Dependency |
| --- | --- | --- |
| [CameraDirections.pas](../pascal-camera-directions-20261116/CameraDirections.pas) | Reading left/right/forward/backward | 4 native callback bodies |
| [CameraScalarsA.pas](../pascal-camera-scalars-a-20261116/CameraScalarsA.pas) | Distance, bounded, target height, free rotation, dynamic focal length | 8 native callback bodies |
| [CameraDepthDof.pas](../pascal-camera-depth-dof-20261116/CameraDepthDof.pas) | Depth of view and dynamic DOF | 4 native callback bodies |
| [CameraInfoRecords.pas](../pascal-camera-info-records-20261116/CameraInfoRecords.pas) | Bounds and free rotation record | 4 native callback bodies |
| [CameraFocalScene.pas](../pascal-camera-focal-scene-20261116/CameraFocalScene.pas) | Focal length, scene scale, frustum quadrangle | 5 native callback bodies |
| [CameraMark.pas](../pascal-camera-mark-20261116/CameraMark.pas) | Move/rotate to mark and autoraycast | 10 native callback bodies |
| [CameraControls.pas](../pascal-camera-controls-20261116/CameraControls.pas) | Progress, wheel flags, mouse speed/factor, handles, event distance | 13 native callback bodies |
| [CameraTrackControls.pas](../pascal-camera-track-controls-20261116/CameraTrackControls.pas) | Track index, track-list enable, camera moving flag | 5 native callback bodies |
| [CameraTrackList.pas](../pascal-camera-track-list-20261116/CameraTrackList.pas) | Clear list, delete, count, and add tracks | 4 native callback bodies |
| [CameraTrackSmoothing.pas](../pascal-camera-track-smoothing-20261116/CameraTrackSmoothing.pas) | Step, interval, and acceleration properties of a named track | 5 native callback bodies |
| [CameraTrackSmoothApi.pas](../pascal-camera-track-smooth-api-20261116/CameraTrackSmoothApi.pas) | Smooth flag and two movement times of a named track | 6 native callback bodies |
| [CameraElasticApi.pas](../pascal-camera-elastic-api-20261116/CameraElasticApi.pas) | Distance, raycast, move/rotate factors, target | 15 native callback bodies |
| [CameraTrackFogExtras.pas](../pascal-camera-track-fog-extras-20261116/CameraTrackFogExtras.pas) | Track lookup and mutation, dynamic fog setters | 8 native callback bodies |

New classes in these units are borrowed views of engine-owned objects. Their compiler
VMTs are not installed. These classes must not be constructed, destroyed, or copied as
owning objects. Detailed offsets, ABI, and restrictions for each layer are documented
in the README next to its source.

Remaining dependencies: `GetDMScriptRoot`, camera/info/frustum manager lookups, setter
methods, transforms, and camera data still come from native. Deferred positional
callbacks `005FF540`, `005FF594`, and `005FF5C8` received no source credit: the first
uses a 16-byte vector and a different output register order, while the other two have a
different `EBX`/`EDX` allocation. After one targeted fix, the proof did not close. Next
step: establish the ABI of those outputs from independent source/types, then attempt to
link already accepted implementations via explicit symbols. These native boundaries must
not be considered eliminated merely due to a Pascal declaration or compiler-only stub.

`SetCameraEventWheelDelta` (`00601060`) is also deferred: the current Pascal probe
diverged in branching and FPU stack layout. Its 139 bytes remain native and are not
included in the 3,821 bytes of new camera coverage.

Edit workflow: modify the Pascal unit, run its `verify.py` via `tools/recovery.py run`
under a claim, then run `camera_contract.py` and the single
`tools/recovery_fast_validate.py` on the final HEAD. That last check builds the full
EXE and compares the entire image against the pinned baseline. Claiming edited behavior
requires a separate owned runtime scenario; the new script callbacks have not yet been
exercised in a live game flow.
