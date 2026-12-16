# Camera: Contract and Restricted Managed Edits, 25 October 2026

This milestone makes the already integrated camera scope more practical for development.
It does not select new recovery candidates and does not add source coverage:
**936 unique Pascal bodies / 44,982 of 2,997,258 indexed bytes,
1.500771705%**. Of these, the three camera layers install 58 bodies; the accessor
`GetCameraInfoManager` is installed by a separate accepted Pascal layer and provides
the 59th body of the designated camera scope. The previous 694 unindexed bytes remain outside the index.
Completeness of the entire camera subsystem, tracks, native scene lifetime, and rendering is not
claimed as recovered by this stage.

## Real Developer Contract

[Fresh report](contract-report.json), [five negative/independent checks](contract-tests.json),
and [compiler probe](contract-report-probe/CameraLayout.dpr) preserve verification of the
**real** `CameraPresets`, `CameraMotion`, and `CameraFrame`. Pinned Delphi
compiles them without fixture source substitutions; the console program outputs actual
field sizes and addresses. Verified **105** sizes, offsets, and widths across nine types.
The DPR, full EXE, MAP, and compiler log are archived together; hashes are in the report.

A practically significant finding: `CameraPresets.TCameraPreset` occupies
120 bytes and is the manager's owning record; `CameraMotion.TCameraPreset`
occupies 117 bytes and is a borrowed prefix view. Matching field offsets do not
permit `New`, `Dispose`, whole-record managed assignment, or RTTI operations
through the short view. Both preset strings live at `$6C/$70`, and live camera strings
at `$1E4/$1E8`; they require Delphi RTL lifetime management. Live camera and manager views
also describe engine-owned memory rather than newly allocated objects.

The negative control inserts a real byte before `SmoothRelative`, updates the
checked interface hash, and compiles. Native offsets still reject the
shift: the check is not reduced to comparing two identical constants or hashes.

The report also includes 18 `stdcall` declarations of the installed scripting API and
all bindings of each layer. Each address is mapped to either an exact installed
Pascal entry or an original EXE section; the accepted bodies referencing it from strict
proofs are listed. `GetCameraInfoManager` corresponds to
`C3NativePrimitives.sub_00710270`, and `BoundedTarget` to
`TCameraFrameView.ComputeBoundedTarget`. Important caveat: `UnitClass` VMT
resides in CODE, so an external address in the executable section is not
automatically classified as an unrecovered function. Unused declared bindings
remain listed; this is a static contract map, not a runtime call graph.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/camera_contract.py
python tools/recovery.py run --claim CLAIM_UUID -- python -m unittest discover -s decomp/toolchain/c3 -p test_camera_contract.py -v
```

Default report: `decomp/.local/camera-contract-verification.json`; a probe artifacts
directory is created alongside it. For your own copy, add
`--project decomp/.local/my-camera`. This verifier's paths are relative to the
current directory. It can be passed to guarded `validate --proof-script`.
The game is not launched; type layout does not verify camera behavior.

## Supported Managed Recipe

In a baseline copy, only one line of `PresetApply` changes:

```pascal
A^.Camera^.TargetFocalLength:=Value^.FocalLength*(0.5);
```

A decimal multiplier is allowed from **0.125 to 8**. The rest of `CameraPresets`
must match the hash-pinned canonical source. The template preserves operation
order, `@CopyRecord`, both managed strings, and their lifetimes; new RTTI, strings,
SEH, explicit segment overrides, or arbitrary Presets edits are not permitted.
Only the existing verified 120-byte RTTI slot, scalar literal, and
full PE HIGHLOW fixups are placed. Native compiler placeholders are not installed.

[Fresh full report](../camera-managed-20261025/verification-report.json)
confirms baseline SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040` and
edited EXE
`65675999ef85bc695835e8a02c50f5676434f5adbab65c8307cf33dc801c51fb`.
`PresetApply` grew **594 -> 601 bytes**; the remaining 57 bodies of the three camera layers
were re-proven. Source coverage of the original binary did not increase.

**702 Delphi fixture checks** per variant verify target focal
80 -> 40 for multiplier 0.5, one hundred cycles of real managed record/string
copy/reassignment, independence of both strings, preservation of Previous/Fallback,
old focal length, and the immediate path. Six engine helpers are explicitly labeled
fixture functions. This tests real Delphi managed lifetime in an executable
fixture and strict full-EXE placement; **in-game execution of this new
edit is not yet proven**.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-managed-20261025/verify.py
```

## Readiness Criteria for Remaining Scope

| Level | Evidence | Boundary |
| --- | --- | --- |
| API, ownership, and layout | 18 installed stdcall APIs; 105 real compiler checks; exact binding owners | Partial views do not become owning classes; semantic names are not inferred from offsets alone |
| Full EXE of restricted managed edit | Fresh baseline and 0.5, growth 594 -> 601, full placement, and 57 strict unchanged bodies | One canonical recipe accepted, not arbitrary managed changes |
| Recipe managed lifetime | 702 real Delphi fixture checks each | Six engine helpers replaced by fixtures; native-EXE behavior is separate |
| Historical motion edit | Cosine/cubic explicit full callbacks modified real transform | 16 October evidence, not natural frames of the new test |
| Natural frame pipeline | Fresh owned baseline/cubic A/B: map, advancing game time, 8 units / 600 ms, distinct natural curves and real transform | Original Bounded=0; height enabled; Flag26C temporarily disabled and restored; active bounds and normal idle/input are separate |
| Rendered output and subsystem completeness | Separate verification of rendered output, modes, tracks, and remaining native boundaries | Not inferred from layout, coverage, or callback state |

## New Native A/B on an Owned Map

[Successful full report](../camera-runtime-20261025/run-1792883467752425500/report.json)
records two owned processes: baseline PID 21228 and cubic PID 4276; both loaded
maps with 18 units and advancing game time. Separate explicit motion/full
frame callbacks passed steps 0..600 ms in 100 ms increments. Then the **natural timer**
executed an 8-unit transition over 600 ms of game elapsed time: 12 phase observations for
baseline and 13 for cubic (609/640 ms wall clock until stop) confirmed distinct
curves over real elapsed time, application to transform,
and transition completion. The cubic EXE has SHA-256
`c27908ee3a8cf5a4274c04683c48467b5299305df7468f9ecf625193521a08d0`;
this is the motion edit, not the managed recipe above.

The scenario is explicitly bounded: original `Bounded=0` is preserved, `SkipHeight=0`
(height clamping enabled), `ProgressEnabled=1`. `Flag26C` is temporarily disabled
so idle control does not alter the endpoint; its restoration is then verified.
Preset count is restored, and both owned PIDs are stopped. Active
bounds, normal input/idle after stopping, rendering, and the new managed EXE in-game
were not tested. Previous unsuccessful runs are preserved without overwriting.

The startup refusal turned out to be caused by the first-run configuration utility in an empty
owned profile; copying `hardware.info` into the owned package allowed
reaching the map without modifying the original profile, installed mods, or guard.
The current harness command and bootstrap parameter are documented in CAMERA.md.

Current public developer entry point:
[CAMERA.md](../../recovered/CAMERA.md). Historical reports are preserved unmodified:
[16 October](../camera-module-20261016/README.md),
[23 October](../camera-editability-20261023/README.md).

## Quota

Initial anonymized [snapshot](usage-before.json): **4% used / 96%
remaining**, 10,080-minute window, reset `1793383169`. Subsequent readings may
differ by one second (`1793383168`); this is noted explicitly and not treated as
evidence of a new window. Early coordinator notification threshold is 7%, and halt threshold
for new work is 8%, preserving a reserve and at least 90% for the user.
Differences between integer account-wide readings do not represent exact
model token consumption or single-agent spend. The integrator saves the final snapshot
after final verification and publication.

[Before final verification and publication](usage-before-publication.json):
**4% -> 7% used**, visible delta **+3 percentage points**, **93%** remaining.
New game runs are complete; only verifying the merged commit and
publishing remain. The final reading is reported after push.
