# Camera presets: recovered API and source-edit demonstration

The selected scope is named camera presets, capture/apply and smoothing, followed
by an observable source modification. This directory is an isolated experiment,
not the production recovered project. `CameraPresets.pas` includes explicitly
marked compiler-only external placeholders; those bodies must never be installed.

Checkpoint `pass19`: **30/30 implemented bodies / 3755 native bytes** match after
verified address binding: all 18 API wrappers and 12 internal helpers, including
165-byte name lookup, 175-byte initialization, 295-byte capture and 594-byte apply.
The two repaired finally bodies include 30 previously unindexed bytes. These are
experimental bodies, not a production coverage increment. `pass1`/`pass2` retain
the earlier proof checkpoint; intermediate attempts remain in local scratch.

`inventory.py` records pinned native bytes, direct calls and preflight results.
It locally extends two incomplete indexed bodies (DeleteCameraInfo and the
manager's name lookup) by a strict relocated finally handler and epilogue, with
no overlap against other owned chunks. The production index remains untouched.
Recovery accepts native A5 MOVSD copies and narrowly recognized managed-local
finally epilogues; the edited-code graph profile remains unchanged.

`build.py --round NAME` compiles the current candidate source into a new immutable
round directory and runs complete MAP/CFG/body proofs. Native helper contracts
are explicit. Runtime bindings use the pinned catalog and unique Delphi 7 IDR
fingerprints. The @LStrFromString thunk is independently proved against the
native body using the identified @LStrFromPCharLen callee. A callee identity is
not a claim that the callee's source has been recovered.

Managed record allocation/copy/finalization requires a structural RTTI proof:
120-byte record with exactly two AnsiString fields at offsets 108 and 112. The
type names may differ; pointer relocations, record size, managed kinds and field
offsets must match. @PStrNCpy, @Initialize, @Finalize, @New and @Dispose also have
complete body proofs; the allocator remains an explicit IDR-identified runtime
boundary. Methods are discovered through an opt-in MAP mode; graph editing keeps
its original symbol and instruction restrictions.

Some compiler-only aliases (PresetIndexOf/DeleteIndex/CaptureCameraView) point
to bodies separately proved under class-method names. Other boundaries, including
the scene graph, camera motion engine, normalization and shared containers/RTL,
remain outside this module. Matching those calls does not recover their bodies.

`evidence/` contains read-only Ghidra decompilation of the internal functions;
native ASM, not the decompiler's inferred argument types, decides source/ABI.

## Validation and actual source modification

- `verify.py`: replays all 30 archived proofs, compiles the current source again,
  and requires identical bodies, address bindings, runtime proofs and record
  layout. It also reconstructs the edited EXE from the pinned original and
  verifies its added body against the compiled demo setter.
- `CameraTests.dpr` / `behavior.py`: 309 assertions in a real Delphi console
  executable, including managed strings, duplicate names, capture, copy, deletion,
  properties, mode guards and smooth/instant paths. Scene graph, movement and
  container boundaries are explicit fixtures, so this is not an animation test.
- 107 toolchain tests plus 3 camera RTTI corruption tests pass. Previous complex
  proofs (5 bodies / 197 bytes) and both earlier calibration sets (23 / 731)
  still replay successfully; see `previous-regression.json`.
- `demo.py`: changes exactly one Pascal statement in
  `SetCameraInfoSmoothingChange` from assigning `Value` to assigning `False`.
  Only the resulting 27-byte stdcall body is placed in the experimental EXE.
  Its two direct calls bind to the existing engine, never to compiler fixtures.
  The original 29-byte entry becomes a JMP/NOP thunk. The default integer graph
  rules still apply; this does not enable arbitrary edited FPU/SEH relocation.
- `native_runtime.py` / `native_probe.cpp`: A/B test in two owned, isolated
  game processes. Native camera API calls execute on the window thread.
  A new preset requests target X=128 from X=0:

| Observation, before the next frame | Original EXE | Edited EXE |
| --- | ---: | ---: |
| Smoothing after requesting True | 1 | 0 |
| Current target X after loading preset | 0 | 128 |
| Moving | 1 | 0 |
| Requested movement destination X | 128 | 0 (unused) |
| Presets remaining after cleanup | 0 | 0 |

The real engine honors the Pascal source edit. This measures synchronous engine
state, not rendered frame progression, animation duration or a full match.
Installed game files are not replaced. Both owned processes were stopped after
the test. The renderer, scene graph, normalization and motion scheduler remain
native external dependencies. The entire camera engine and the whole EXE have
not been recovered as editable Pascal. In particular, the actual use of
`SmoothingTime` by the motion engine still needs tracing; no duration scaling
claim is made from the setter alone.

## Reproduction (repository root, pinned toolchain)

```powershell
python decomp/experiments/camera-presets-20261016/verify.py
python decomp/experiments/camera-presets-20261016/behavior.py
python -m unittest discover -s decomp/toolchain/c3 -p test_*.py
python decomp/experiments/camera-presets-20261016/test_camera_evidence.py
python decomp/experiments/camera-presets-20261016/demo.py --output decomp/.local/camera-instant-rebuild
python decomp/experiments/camera-presets-20261016/native_runtime.py
```

Choose a new output directory for every demo build. Runtime testing needs the
installed Steam game and x86 MSVC; it refuses to start if any game process already
exists. `runtime-artifacts/` and `behavior-fixture/` preserve the tested binaries,
compiler logs and fixture source. Hashes in the reports identify what was run.
Their `report.json` snapshots are frozen; top-level reports record the latest run.
The next connected recovery target is the movement implementation at `007A5D44`
and its update/timing path, followed by a frame-progress test in a loaded map.
