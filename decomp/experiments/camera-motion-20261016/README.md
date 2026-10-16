# Camera motion: exact Pascal recovery to the 1% stop point

Recovery stopped immediately after checkpoint `pass05`: **9/9 complete bodies,
3,868 new indexed bytes**. The deduplicated source ledger now contains **916
functions / 30,000 of 2,997,258 indexed bytes = 1.0009148361602505%**.
The exact 1% integer threshold is 29,973 bytes; this checkpoint finishes the whole
518-byte boundary function that crosses it. No subsequent candidate recovery
was performed. Production manifest, native index and shared proof checkers were
not changed. This is an isolated source experiment, not production integration.

| Native VA | Recovered body | Bytes |
| --- | --- | ---: |
| `007A5D44` | Start/stop camera movement | 862 |
| `007A9400` | Apply camera preset properties | 486 |
| `007A66D0` | Advance movement by a time delta | 488 |
| `007A8C14` | Set mode at `+1C9` and cancel competing movement | 37 |
| `007A8D6C` | Set mode at `+1CA` and cancel competing movement | 37 |
| `007A8D94` | Set mode at `+1CB` and cancel competing movement | 37 |
| `007AE2A4` | Normalize relative position while preserving the world sum | 122 |
| `007ADC74` | Prepare focal/factor interpolation endpoints from heights | 1,281 |
| `007AD5D8` | Restrict the destination using boundary edges | 518 |

`CameraMotion.pas` contains ordinary editable Pascal, with no inline assembly.
Its declared external helper bodies are **compiler-only placeholders**. They
are explicitly bound to native identities and receive no source credit; never
install the compiled DLL or its placeholders as a game replacement. Native
assembly decides the ABI and offsets; recovered descriptive names do not claim
the original Delphi names or complete class declarations. The update routine
uses an EDX pointer to a Double delta; the original callback record declaration
is not established by this experiment.

The update accumulates `Elapsed`, reads `Camera.Presets.SmoothingTime / 1000`,
clamps at that duration, interpolates the relative and target vectors with
`-Cos(Elapsed / Duration * Pi) / 2 + 0.5`, and stops on completion or a sufficiently
close endpoint (including focal-length proximity). Boundary restriction and
elastic-height handling are preserved. This establishes the actual consumer of
the preset manager's millisecond duration. Focal/factor application elsewhere
in the full frame pipeline remains outside these nine recovered bodies.

## Proofs and counting

- `build.py` compiles with the pinned Delphi 7 toolchain. Independent MAP symbols
  and reachable CFG bounds identify compiled functions; the existing strict
  address linker proves every byte after explicit address binding.
- Read-only scalar constants require equal operand width and equal complete
  literal bytes, with a unique native slot. No opcode or non-address byte is
  masked. Calls use named native contracts and existing catalog/fingerprint RTL
  identities. Runtime identities are not recovered source.
- `pass05/` freezes source, DLL/MAP, log, full proofs and disassembly.
  `archive.json` pins curated artifacts; `verify.py` replays the archived image
  and independently recompiles the source, requiring the same nine proofs.
- `evidence/` preserves Ghidra decompilation and the native assembly used for
  the recovered bodies and selected boundary contracts. Ghidra is read only.
- `coverage.py` reconstructs the existing 907-body / 26,132-byte baseline from
  accepted reports, then unions VA/owned-byte intervals. `GetCameraInfoManager`
  is the one duplicate and counts once. The 30 proved bytes outside the native
  index remain excluded; full proved Pascal bytes are 30,030. Stock DCU remain
  separate: 94 bodies / 4,115 bytes. The production source remains 796 bodies /
  17,572 bytes; the additional experiments now contribute 120 / 12,428.

## Validation

- Fresh source compilation and archived replay: **9/9 / 3,868 bytes** exact.
- `MotionTests.dpr` / `behavior.py`: **264 checks** in a real compiled Delphi
  executable. Covers layout, managed strings, apply/cancel/start, cosine samples
  at 250/1,000/3,000 ms, overshoot, endpoint and idle handling, elastic state,
  interpolation height ranges and both destination-boundary branches.
  Geometry, terrain, scene transforms and shape functions are named fixtures;
  the nine recovered bodies remain unchanged. `behavior-fixture/` freezes what
  was executed, including compiler log, executable and hashes.
- **107** toolchain tests, **3** previous camera RTTI tests and **4** new proof
  negative controls passed. The latter reject a corrupted scalar literal,
  changed non-address instruction and wrong callee identity.
- Previous camera module: **30 / 3,755 bytes** replayed and freshly recompiled,
  including its edited-image reconstruction. Complex regression: **5 / 197**
  plus the earlier **23 / 731** exact proofs still pass.

`native_runtime.py` / `native_probe.cpp` also test the original engine in an
owned isolated process. All engine calls execute on the main window thread;
the DLL worker only dispatches messages. With `SmoothingTime = 600 ms`, six
explicit update calls of 150 ms give these smoothing-state samples:

| Elapsed seconds | Smoothed target X | Moving |
| ---: | ---: | ---: |
| 0 | 0 | 1 |
| 0.15 | 18.7451668 | 1 |
| 0.30 | 64.0000076 | 1 |
| 0.45 | 109.254837 | 1 |
| 0.60 | 128 | 0 |
| Further calls | 128 | 0 |

Preset count was restored from 0 to 0, the original duration/smoothing setting
were restored, and the owned process was stopped. Installed game files were
not replaced. `runtime-artifacts/` freezes the tested probe DLL and observation.
The C++ probe's small inline assembly supplies the observed Delphi register ABI;
it is a test adapter and earns no Pascal source credit.

This is **state progression through explicit update calls**, not spontaneous
rendered-frame progression. The target transform stayed at X=0 inside the one
synchronous callback. An earlier asynchronous menu attempt is preserved in
`runtime-attempt01/`: between callbacks the menu canceled movement and the final
preset count differed, so that run is marked failed. No loaded-map animation or
renderer equivalence claim follows. The next logical task, if separately
authorized, is production integration and a loaded-map frame-pipeline test;
recovery has stopped at the requested threshold.

## Usage measurement

Sanitized snapshots are stored as `usage-parent-before.json`,
`usage-agent-before.json`, `usage-threshold.json`, `usage-agent-after.json` and
`usage-final.json` and `usage-post-commit.json`.
The account-wide weekly `codex.primary` window has 10,080 minutes and reset
timestamp `1792649594`. At the agent baseline (01:48:35 UTC) and the ending
observation (02:11:29 UTC, after commit/push), the tool displayed **15% used → 15% used**, a visible
delta of **0 percentage points** for **3,868 new indexed bytes**.

That integer reading does **not** establish zero consumption. It is an
account-wide, quantized indicator, not a per-model token or billing meter;
reporting delay and parent dispatch/review overhead cannot be isolated. No
whole-EXE cost forecast is inferred from this measurement. See `usage-summary.json`
for the final same-window check and measurement limits.

## Reproduction from the repository root

```powershell
python decomp/experiments/camera-motion-20261016/verify.py
python decomp/experiments/camera-motion-20261016/coverage.py
python decomp/experiments/camera-motion-20261016/test_motion_evidence.py
python decomp/experiments/camera-motion-20261016/behavior.py
python -m unittest discover -s decomp/toolchain/c3 -p test_*.py
python decomp/experiments/camera-motion-20261016/native_runtime.py
```

Behavior/native runs preserve new artifacts in uniquely named local scratch.
The checked-in artifact sets are frozen and retained on reruns; use
`--artifacts PATH` with a new destination to archive another fixture or native
observation. Top-level latest-run reports may update. The native test requires
the installed Steam assets and x86 MSVC; it refuses to attach to an existing
game and terminates only its own process.
