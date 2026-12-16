# Camera Module

The main build installs 59 proved camera bodies: 18 `CameraInfo` APIs, internal preset
operations, nine motion functions, and 20 frame-layer bodies. 58 bodies are added by
these layers; `GetCameraInfoManager` is already included by another layer and is not
duplicated. This is the defined camera slice, not the entire track and control subsystem.

- [CameraPresets.pas](pascal-camera-presets/CameraPresets.pas): named presets,
  capture/apply, smoothing parameters, and script `stdcall` APIs.
- [CameraMotion.pas](pascal-camera-motion/CameraMotion.pas): start/stop, interpolation
  step, parameter preparation, normalization, and destination clamping.
- [CameraFrame.pas](pascal-camera-frame/CameraFrame.pas): full callback, free/elastic
  camera, tracking, height, and boundary geometry.
- `project.json`: accepted bodies, native VAs, MAP names, and link proofs.
- [Project Direction](../../DEVELOPMENT_DIRECTION.md): readiness criteria and the next
  connected task.

## Where to Edit and Which API to Use

| Task | Primary Source and Entry Points | Scope of Responsibility |
| --- | --- | --- |
| Named views, reading/writing parameters | `CameraPresets.pas`: 18 `stdcall` `CameraInfo*`/`*CameraInfo*` APIs, `PresetApply`, capture/assign | Presets and parameters; does not create the game context itself |
| Motion profile between two views | `CameraMotion.pas`: `StartCameraMovement`, `UpdateCameraMovement`, `PrepareInterpolation` | Start/target state and interpolation; transforms are applied by the frame layer |
| Destination clamping, height, and modes | `CameraMotion.pas`: `BoundDestination`, `NormalizeRelative`; `CameraFrame.pas`: `ClampHeight`, `UpdateFree`, `UpdateElastic`, `UpdateMarked` | Requires real scene/terrain/target dependencies |
| One complete camera step | `CameraFrame.pas`: `ProgressCamera(A, Times)` / native `007A6430` | Reads transform, selects mode, updates state, and writes transform |

First locate the function in `functions` of the corresponding layer in `project.json`:
that list is what gets installed into the EXE. The presence of a Pascal declaration in
`interface` does not by itself mean its implementation is recovered: compiler-only
boundaries are declared there as well. Do not call the carrier DLL as a camera library.

`CameraInfoLoadWithProperties(TX,TY,TZ,CX,CY,CZ)` takes target point `T` and absolute
camera position `C`; internally it stores the relative vector `C−T`.
`CameraInfoReadProperties` returns the same pair. Smoothing is configured by
`SetCameraInfoSmoothingChange` and `SetCameraInfoSmoothingTime`; time is in
**milliseconds**, and the setter accepts only values greater than zero.
`UpdateCameraMovement` takes `var Double` in **seconds**; `TProgressTime` contains
`DeltaTime` and `NewTime` of type `Double`. A direct motion step updates
`SmoothRelative`/`SmoothTarget`, and `ProgressCamera` applies them to real transforms.
Testing visible movement requires the entire path.

The named APIs operate in an already initialized game context via
`GetDMScriptRoot → SubManager → Bridge → Owner → Presets`. They have no general
nil-safe bootstrap. `CameraInfoSaveFromCurrentView` and `CameraInfoLoadToCurrentView`
skip the operation when `Mode1C9`/`Mode1CA`/`Mode1CB` are active;
`CameraInfoLoadWithProperties` returns `False` in that case. Unknown mode values must
not be renamed into invented product features.

## Types and Ownership

| Data | Contract |
| --- | --- |
| `PLiveCamera`, `PCamera`, `PCameraFrame` | Borrowed views of one engine-owned object; each layer declares the fields it needs. Do not allocate/free the object through these records and do not change offsets/packing |
| `CameraPresets.TCameraPreset` / `PCameraPreset` | Owning record of 120 bytes: `string[20]` name, vectors, parameters, and two `AnsiString`s. `PresetAdd` allocates a preset, `PresetDeleteIndex` frees it; the returned pointer belongs to the manager and does not outlive deletion |
| `CameraMotion.TCameraPreset` | Borrowed prefix of 117 bytes with the same motion-relevant fields up to `Flag74`. It does not substitute for the 120-byte owning record for `New`, `Dispose`, full assignment, or RTTI/managed lifetime |
| `Fallback`, `Previous` | Embedded values of `TPresetManager`. On a miss, `PresetByName`/`Index` return the address of `Fallback`, not `nil`; check the index before mutating a named preset |
| `PropertyA`, `PropertyB` | Managed `AnsiString`s handled by Delphi RTL. Use proved assignment/deletion operations; do not copy the whole record with raw `Move` and do not zero live memory |
| `Transform`, `Bounds`, `TargetObject`, `MarkedObject` | Borrowed engine-owned pointers. Their lifetime and scene/container operations remain native boundaries |

The code uses the 32-bit Delphi ABI. Ordinary internal functions use Delphi calling
conventions, while external script APIs are explicitly `stdcall`; they are not
interchangeable C APIs. Different units define identically named types with partial
object views: preserve unit qualification when working across multiple layers.
`ValueXXX`, `FactorXXX`, and `ModeXXX` record observed offsets rather than fully
established semantics. `TCameraFrame` is 980 bytes.

The contract can be verified without launching the game:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/camera_contract.py
```

The check imports the **real sources** of all three layers into a standalone console
program and uses the pinned Delphi compiler to verify 105 sizes, offsets, and field
widths across nine views. In particular, shared fields of borrowed camera views and
manager smoothing must overlap at the exact same offsets, both preset `AnsiString`s
must reside at `$6C`/`$70`, and live camera strings at `$1E4`/`$1E8`. This is an ABI
check, not permission to allocate engine-owned objects via partial records. A negative
test genuinely inserts a field before `SmoothRelative`, updates the interface hash, and
compiles: the independent native-offset check still rejects the shift. `Mode1C8`, which
has identical `Byte`/`Boolean` width, gains no new semantics from layout checking.

Output: `decomp/.local/camera-contract-verification.json` and directory
`camera-contract-verification-probe/` with DPR/EXE/MAP/compiler log. The JSON also
lists declarations of all 18 installed `stdcall` APIs and **all** bindings of each
layer with native VA, installed Pascal owner, and accepted bodies referencing that
address. `GetCameraInfoManager` resolves to the already installed
`C3NativePrimitives.sub_00710270` (`00710270`); `BoundedTarget` resolves to
`TCameraFrameView.ComputeBoundedTarget`. Aliases do not inflate body count. External
bindings are classified by EXE section: the `UnitClass` VMT lies in an executable
section, so that attribute alone does not label an address an unrecovered function.
This is an inventory of declared capabilities and static proof references, not a call
trace or a count of remaining functions.

For your own working copy, pass `--project decomp/.local/my-camera`; for this
standalone command, paths are resolved relative to the current directory. It can be
invoked as `validate --proof-script decomp/toolchain/c3/camera_contract.py`.
[Fresh check and saved artifacts](../experiments/camera-completion-20261025/contract-report.json).

From the repository root:

```powershell
python decomp/decomp.py mixed build --project recovered
```

Initial integration confirmed the full EXE SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
At initial integration, the main build contained 834 Pascal bodies / 25,182 full bytes
(25,152 inside the index). Moving already proved code does not change the project's
total numerator: it stayed at 30,000 unique indexed bytes at that time. After the frame
stage, the main build contained 854 bodies / 40,134 indexed bytes; the full project
contained 936 bodies / 44,982 indexed bytes (1.500771705%).

`CameraInfoLoadToCurrentView(Name)` applies a named view immediately or starts a
transition. `SetCameraInfoSmoothingChange` enables smoothing, and
`SetCameraInfoSmoothingTime` sets milliseconds. `UpdateCameraMovement` receives a
pointer to a `Double` delta in seconds and updates smoothed vectors; applying them to
the transform is performed by frame callback `007A6430`.

`PLiveCamera` and `PCamera` are observed packed memory views of one native object, not
complete recovered Delphi classes. The VMT occupies the first four bytes. Do not change
sizes, types, or calling conventions without a separate ABI proof. Offset-based factor
names reflect still-unknown semantics.

Compiler-only boundaries in `implementation` allow Delphi to generate a direct call
with the required ABI. The linker binds it to the native VA; stub bodies are **never
installed into the EXE**, and the carrier DLL is never loaded into the game process.
The `camera_bindings` list pins scene transforms, geometry, terrain/constraints, shared
containers, specialized normalization, and RTL.

## How to Change Motion

Short workflow from the repository root after `setup`/`doctor`:

```powershell
python decomp/decomp.py camera init --project .local/my-camera --example cubic
python decomp/decomp.py camera inspect --project .local/my-camera
python decomp/decomp.py camera build --project .local/my-camera
```

`init` creates a standalone copy of the full build and refuses to overwrite an existing
project. Without `--example cubic`, it produces the original baseline. The example
changes only two `LerpVector` factors inside `UpdateCameraMovement`. Edit Pascal under
`decomp/.local/my-camera/`; `inspect` reports changed sources and public contract
status, and `build` builds the **entire EXE** with the existing strict backend and
prints report paths. Passing `inspect` does not prove edit validity and does not
replace building or behavioral verification. This short workflow accepts camera
implementation edits; changes to the manifest, public ABI, or other layers' sources are
rejected before compilation. A new coherent increment that changes contracts requires a
separate proved integration path rather than bypassing CLI rejection.
Inside `pascal-camera-frame/` reside private dependency copies of `CameraMotion.pas`
and `CameraPresets.pas`: their hashes are pinned and they must not be edited. Edit
implementations in their own `pascal-camera-motion/` or `pascal-camera-presets/`. The
`camera_dependency_source_changed` error protects consistency of imported types and
also applies to direct `mixed build --allow-changes`.

All `--project` paths are relative to `decomp/`. The copy is a working project, not a
ready runtime environment. Full game assets and game state are configured separately.
New behavior does not add to source coverage of the original binary.

Build summary: `build/camera-workflow-report.json` inside the project, recording EXE
path and SHA-256, `whole_file_byte_exact`, edited sources, names and old/new sizes of
modified bodies, count of unchanged bodies, and paths to the full build/placement
reports. `runtime_tested: false` indicates the build itself did not launch the game.
`inspect` reports the 58 bodies of the three camera layers; the 59th,
`GetCameraInfoManager`, is already installed by a separate accepted layer. That is not
a missing body from copying.

For verifying the workflow itself, there is a fresh verifier:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/verify_camera_workflow.py
```

It freshly verifies the full baseline and cubic variant; it can be passed to
`validate --proof-script decomp/toolchain/c3/verify_camera_workflow.py`. This verifies
building and placement, not natural camera animation.

Low-level commands remain available; equivalent manual copy creation:

Create an owned working copy of the full build:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-camera
```

Edit `decomp/.local/my-camera/pascal-camera-motion/CameraMotion.pas`.
For example, in both `LerpVector` calls inside `UpdateCameraMovement`, replace the
cosine factor with the cube of normalized time:

```pascal
(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))*
(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))*
(A^.Elapsed/(A^.Presets^.SmoothingTime/1000))
```

Rebuild the entire EXE:

```powershell
python decomp/decomp.py mixed build --project .local/my-camera --allow-changes --output .local/my-camera/build/cossacks.cubic.exe
```

Argument paths for this command are relative to `decomp/`. Build report:
`decomp/.local/my-camera/build/report.json`; camera placement report:
`camera-edit-report.json` alongside it. The installed game is never modified. Launching
requires owned game data. The current isolated harness is
`decomp/experiments/camera-runtime-20261023/native_runtime.py`; the exact command and
result appear in the [stage report](../experiments/camera-editability-20261023/README.md).

This edit is verified: the function grew **488 → 538 bytes**; the main mixed build
placed its code, read-only scalar constants, and PE HIGHLOW fixups. In two owned game
processes, explicit 150 ms steps of the full camera callback over a 600 ms duration
yielded target transform X:

- Original cosine: `0 → 18.745 → 64 → 109.255 → 128`.
- Modified cubic: `0 → 2 → 16 → 54 → 128`.

Presets/parameters were restored and processes stopped. In this test, bounds were
disabled and height clamping skipped, then flags were restored. These were explicit
calls to the full callback on the window thread including application to the real
transform; the natural game timer and rendered output were not verified.
[Full report and archive](../experiments/camera-module-20261016/).

## Supported Edits and Limitations

Public types/ABI and the export project are pinned. Implementations of proved functions
may be edited with `--allow-changes`. Unchanged bodies are re-proved; modified ordinary
functions support x87, new sizes, direct declared calls, and 2/4/8/10-byte read-only
scalars. The return stack ABI must be preserved. Old tails remain after the 5-byte JMP
so their prior loader relocations remain valid.

Modified SEH/`finally`, new managed data, indirect calls/jumps, writes to absolute
addresses, and new undeclared helper calls are rejected. For managed presets, one
restricted recipe is supported below; arbitrary lifetime changes or arbitrary edits to
any module function are not yet supported. Typical algorithmic edits to
motion/normalization/constraints follow the same strict build path; the concrete
A/B-proved example is the cubic interpolation above. Compiler-only bodies do not
replace native dependencies.

### Restricted Managed Preset Edit

In an owned baseline copy of `pascal-camera-presets/CameraPresets.pas`, you may replace
only the smoothed target focal-length assignment inside `PresetApply`:

```pascal
A^.Camera^.TargetFocalLength:=Value^.FocalLength*(0.5);
```

The original line ends with `:=Value^.FocalLength;`. The backend accepts a decimal
multiplier from **0.125 to 8**; the entire rest of `CameraPresets` must match the
pinned canonical source exactly. No other expressions in this unit may be changed at
the same time. Then run the usual `camera inspect` and `camera build` in your copy.
The change applies only to the smoothed path; instant application, managed copy order,
prior focal length, `Previous`, and `Fallback` retain their original operations.

Placement permits only the existing 120-byte `TCameraPreset` RTTI slot and unchanged
record/string lifetime structure, read-only scalar literal, and loader fixups. This is
not general support for new strings, RTTI, SEH, or arbitrary managed edits. A fresh
full baseline matched the original EXE; multiplier `0.5` grew `PresetApply` **594 → 601
bytes**, and all 57 remaining bodies across the three camera layers were re-proved.
Compiled Delphi fixtures passed 702 baseline checks and 702 edit checks: target focal
80 → 40, one hundred copy/assign cycles of both real `AnsiString`s, copy independence,
and preservation of `Previous`/`Fallback` and the instant path. Six engine helpers are
replaced here by explicitly marked fixture functions; this is **not an in-game process
check of the modified EXE**.

Fresh verifier:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-managed-20261025/verify.py
```

[Full placement and fixture proofs](../experiments/camera-managed-20261025/verification-report.json).

| Remaining Boundary | Example Explicit Bindings | What This Limits |
| --- | --- | --- |
| Scene and transform lifecycle | `BaseProgress` (`004CBB04`), `GetPosition` (`00890D28`), `SetPosition` (`00890D00`) | Camera creation/destruction, natural timer linkage, and rendering are not recovered by this module |
| Terrain and map space | `GetTerrain`, `BaseTerrainHeight`, `TerrainCell`, `CellHeight`, `InsideBounds` | Proved camera algorithms rely on native height and geometry sources |
| Bounds storage and math primitives | `ClearBounds`, `AddBound`, `ClosestPoint`, vector helpers | No standalone Pascal implementation of all containers and math |
| Game context, object types, and RTL | `ScriptRootSlot` (`008FC414`), `UnitClass`, Delphi string/memory/runtime bindings | Cannot run the camera as an independent library or change managed lifetime without ABI and backend verification |

This is a family map, not a replacement for the exhaustive `camera_bindings` manifest.
Bindings may also point to already-installed Pascal in another layer: crossing between
layers does not by itself prove remaining opaque code. For a specific edit, check the
native VA against `functions` rather than assuming every binding is a new dependency.

## Frame Layer

`pascal-camera-frame/CameraFrame.pas` additionally includes 20 proved bodies: the full
callback, free and elastic camera, tracking, height constraints, parameter
interpolation, and two nested timers. For nested timers, Delphi passes an implicit
parent stack frame link; they remain nested Pascal functions. `TCameraFrame` is a typed
view of native memory, 980 bytes. Field offsets are annotated; `ValueXXX` denotes
unnamed fields rather than new user parameters. `TProgressTime` holds two `Double`s.

This layer is installed from source in the exact baseline. Its 664-byte callback is
outside the original index and is accounted for separately. The other 14,982 bytes
count toward indexed coverage. 219 fixture checks do not substitute for testing the
natural game timer on a map; the earlier A/B test of the full callback confirmed real
application of editable motion to the transform.

Actual layer boundaries are listed in the `camera_bindings` manifest and
`build_recovery.py:EXTERNAL/GLOBALS`. One-line empty bodies describe the ABI to the
compiler; the builder installs only `functions` from the manifest. Editing managed data
and ABI remains restricted by the verifying backend.

`TCameraFrameView.ComputeBoundedTarget` uses a class view with identical native field
offsets and creates no new game object. `FrameMethodAnchor` only keeps the method alive
in the compiler carrier; that anchor and the new VMT are not installed into the game.
The historical extra-motion stack captures `InitialRelative`, which is never read
afterward; the source preserves this behavior. Bounds collection and expansion,
terrain/object height, and extra motion are now also installed from proved Pascal.
Undocumented native boundary functions remain explicit dependencies; the full camera
subsystem is not declared completely recovered.

A runtime follow-up on October 16 encountered an external script-compile modal when
Workshop mods were enabled. The exact mod/line was not determined. The historical
passing A/B pair is preserved, and new builds share the same full SHAs. The new harness
requires a full owned asset snapshot, does not share mutable scripts/mods with the
installation, and disables mods only in an explicitly chosen owned `none` profile.
Environment isolation is covered by dedicated negative tests. For the fresh check's
status and exact level, see the [October 23 report](../experiments/camera-editability-20261023/README.md).
In a fresh owned run, baseline reached the menu, but the bridge rejected starting a
skirmish before map load. The camera probe was not injected and cubic did not run; that
stage added no new natural-frame proof. On October 25, that startup blocker was
resolved in the owned profile by copying `hardware.info` (reading the original profile
without modification); the single-player guard remained intact. Separate baseline and
cubic processes loaded owned maps with 18 units.
[Passing A/B and preserved earlier failures](../experiments/camera-runtime-20261025/run-1792883467752425500/report.json)
confirmed explicit 0..600 ms steps at 100 ms intervals and a **natural** 8-unit
transition over 600 ms: both interpolation profiles produced the expected
`SmoothTarget.X` matching the live transform, with elapsed values driven by the game
timer.

Exact scope of the natural test: original `Bounded=0` kept, height clamping enabled
(`SkipHeight=0`), `ProgressEnabled=1`; `Flag26C` temporarily set to `False` to exclude
idle-control interference, then restored and verified. Preset count was restored and
both owned PIDs terminated. Active bounds, regular input/idle after stopping, and
rendered output were not verified. This is a new native proof of the cubic motion edit;
the restricted managed `PresetApply` recipe remains verified only by full build and
Delphi fixtures.

Reproduction requires an owned `hardware.info` for an initialized profile (the harness
copies the file only into the owned package):

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-runtime-20261025/native_runtime.py --assets .local/owned-assets --edited-project decomp/.local/my-camera --hardware-info PATH_TO_OWN_HARDWARE_INFO
```

`my-camera` here must contain the built cubic edit, not the managed recipe. Next
increments cover the listed modes/bounds and native testing of the managed edit, rather
than re-chasing a coverage percentage.
