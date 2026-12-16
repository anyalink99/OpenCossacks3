# Camera: Practical Edit Cycle, 23 October 2026

This milestone improves workflow for the already integrated camera. It does not recover
new native bodies and does not change the pinned incomplete index. Total verified
Pascal remains **936 bodies / 44,982 unique indexed bytes of 2,997,258
(1.500771705%)**; the camera contains 59 proven bodies in the main build.
694 unindexed bytes are tracked separately, as before this milestone.

## Delivered Interface

Commands from the checkout root:

```powershell
python decomp/decomp.py camera init --project .local/my-camera --example cubic
python decomp/decomp.py camera inspect --project .local/my-camera
python decomp/decomp.py camera build --project .local/my-camera
```

These commands create a standalone project, inspect public contract and source
changes, and build a full EXE. The cubic example modifies two interpolation
coefficients in `UpdateCameraMovement`. The main build and its proven baseline
preserve original behavior. The backend retains strict refusals for unsupported
managed/SEH/ABI edits.

[CAMERA.md](../../recovered/CAMERA.md) documents the API, time units, flow
from API to transform, types, ownership rules, and remaining native boundaries.
README, direction, CONTRIBUTING, AGENTS, and the repo-owned skill now require
delivering clear cohesive scopes to `main` with an "edit -> full EXE -> behavior" loop.
Reaching a coverage percentage does not mean an entire subsystem is complete.

## Build and Workflow Verification

[Fresh backend verification](backend-verification.json) passed:

- Full baseline EXE: SHA-256
  `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`,
  byte-for-byte identical to the pinned original EXE.
- Full cubic EXE: SHA-256
  `c27908ee3a8cf5a4274c04683c48467b5299305df7468f9ecf625193521a08d0`.
  One body changed (`UpdateCameraMovement`, **488 -> 538 bytes**);
  the remaining 57 camera-layer bodies were re-proven unchanged.
- Fresh verifier checked strict proofs and full replay of the edited image.
  **15 camera checks passed** via guarded run: 8 workflow regressions
  and 7 placement checks.
- Dependency copies `CameraMotion.pas`/`CameraPresets.pas` inside the frame layer
  are pinned. Editing those copies is rejected prior to compilation as
  `camera_dependency_source_changed`, including in direct mixed builds; edits
  must be made in each layer's own implementation. This prevents bypassing ABI checks
  via imported types.
- `ledger --check` in the docs worktree passed via guarded run and
  confirmed the same 936 bodies / 44,982 indexed / 694 unindexed bytes.
  `git diff --check` found no whitespace errors.

Reproducible verification command:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/verify_camera_workflow.py
```

The same check is passed to guarded `validate` via
`--proof-script decomp/toolchain/c3/verify_camera_workflow.py` after integration.
It verifies fresh build and placement without launching the game.

## Fresh Isolated Runtime

[Report of a single bounded run](../camera-runtime-20261023/run-1792718247475068700/report.json)
records a **failed map load**, not a successful camera test.
A full owned snapshot was created: **17,160 files / 7,383,042,646 bytes**,
of which 17,114 small files were content-verified and 46 large files size-verified.
This is not a complete cryptographic proof of all assets. Profile `none` has no
active mods and applies only to the owned environment.

The baseline EXE launched as owned PID `20904`; the bridge confirmed that PID,
`game_mode=0`, `project_mode=0`, no live match, and no game units.
`start_skirmish` was rejected with `error_code=3` and message
`c3agent controls single-player matches only`. This is an observation of the bridge guard;
it does not prove a multiplayer match was running. The root cause of the native guard refusal
was not established. Probe compilation succeeded, but the harness never reached injection.

No map was loaded; `explicit_callback_verified`, `natural_frames_verified`, and
`rendered_output_verified` are all **false**. The cubic process was not launched
in this attempt. The owned baseline process was stopped; no retries,
guard relaxations, or edits to the installed game/mods were performed.
No script-compile modal was observed in this attempt; the log line about
`SteamPrepareWorkshop returned false` does not by itself establish the cause.

Inspection of pinned `IsLanGame` and `GetLanMode` instructions showed the same
ordinary boolean value; a binding-name mismatch does not explain the refusal.
[Diagnosis](../camera-runtime-20261023/guard-diagnosis.json) was saved without
changing the guard or relaunching. Seven owned-assets tests and seven
negative observation tests passed; an earlier broader run included
120 tests, of which 21 were skipped. Final integration repeats targeted
camera/environment checks and the archive verifier without a new game launch.

Reproduction in a fresh owned environment:

```powershell
python tools/recovery.py runtime-assets --installed "C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3" --destination .local/owned-assets
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-runtime-20261023/native_runtime.py --assets .local/owned-assets --edited-project decomp/.local/my-camera
```

The harness verifies the owned PID, waits for a native-ready map, and only then
tests explicit calls and natural frames; an error before map readiness
must not be interpreted as failure/success of interpolation itself. The next runtime scope is to
diagnose the bridge refusal when starting an owned skirmish map while keeping the guard intact,
and then separately verify natural animation. Rendering, managed edits,
and full subsystem completeness remain open.

## Scope Boundaries

Proven Pascal bodies and an exact EXE are an independent layer from engine runtime behavior.
The historical A/B pair with explicit full-callback steps and real transform mutation
is documented in the [previous report](../camera-module-20261016/README.md).
It does not prove natural animation on a loaded map, rendering,
arbitrary managed edits, or completeness of camera tracks/controls.
The fresh attempt above did not reach the camera probe; the historical A/B pair remains
separate evidence with its original boundaries. This stage added no new successful
confirmations of natural frames on a map.

## Quota Limit

The user required keeping at least **90% of the weekly quota**. Initial
anonymized [snapshot](usage-before.json): **2% used / 98% remaining**,
10,080-minute window, reset `1793293868`. New work stops at 8%
usage to keep a reserve for integration and publication; at 7%,
early coordinator notification is required.

The indicator is integer-valued and account-wide. Snapshot deltas reflect visible
percentage-point changes within one window rather than exact Sol 6.1, single-agent,
or token usage; counter updates may lag. The final snapshot and
boundaries of the last check are recorded during integration.

[Snapshot before final verification and publication](usage-before-publication.json):
**2% -> 5% used**, visible delta **+3 percentage points**;
**95%** remaining within the same weekly reset. Final verification and publication follow
this snapshot; the final reading is reported separately after push.
