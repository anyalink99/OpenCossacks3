# New Pascal Coverage, 25 October 2026

Under a separate user assignment, three GPT-6.1 Sol (reasoning high) agents
recovered **70 new full bodies / 4,135 unique indexed bytes**.
All seven layers are included in `recovered/project.json`; moving existing code,
native helper declarations, DCUs, and rejected candidates add no coverage credit.

| Metric | Before | After |
| --- | ---: | ---: |
| Unique proven Pascal bodies | 936 | 1,006 |
| Bytes inside the pinned index | 44,982 | 49,117 |
| Indexed byte coverage | 1.500771705% | 1.638731134% |
| Pascal bodies in the main build | 854 | 924 |
| Indexed bytes in the main build | 40,134 | 44,269 |
| Proven unindexed bytes, separately | 694 | 694 |

The denominator is unchanged: 2,997,258 bytes / 22,368 entries of the **incomplete** index.
82 prior experimental bodies / 4,848 bytes remain outside production and
are counted once. New sources do not alter existing frozen reports.
[New calculation with VAs/intervals](coverage-final.json),
[shared accepted ledger](../../../recovery/accepted.json).

| Accepted scope | Bodies | New bytes | Delphi fixture checks |
| --- | ---: | ---: | ---: |
| [Vectors and matrices](../coverage-math-20261025/README.md) | 13 | 1,232 | 663 |
| [Polygon and transforms](../coverage-math-20261025/batch02/README.md) | 6 | 563 | 607 |
| [Axis rotation](../coverage-math-20261025/batch03/README.md) | 2 | 326 | 2,527 |
| [Object container](../coverage-data-20261025/README.md) | 24 | 1,027 | 54,789 |
| [UTF-16 search and copy](../../recovered/pascal-coverage-data/text/README.md) | 2 | 130 | 33,850 |
| [Scene coordinates](../coverage-scene-20261025/README.md) | 19 | 559 | 18 |
| [Scene objects](../coverage-scene-20261025/objects/README.md) | 4 | 298 | 9 |
| **Total** | **70** | **4,135** | **92,463** |

Archives contain full Pascal, compiler DLL/MAP/log, independent native chunks,
CFGs, and strict proofs. Each fresh verifier recompiles and checks
saved hashes. Combined publish requires a fresh full mixed build,
accepted ledger verification, and all seven verifiers on a single committed HEAD.
Expected SHA-256 of the full baseline EXE:
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

## What Is Now Editable and What Is Not Proven

Working sources live in `recovered/pascal-coverage-math`,
`recovered/pascal-coverage-data`, and `recovered/pascal-coverage-scene`.
Accompanying guides document APIs, borrowed views, memory ownership,
edge conditions, and remaining native helpers. In particular, scene dirty-flag
propagation must traverse children even when the parent is already marked dirty.

These are recovered and integrated module slices with CPU fixtures.
New useful edits to the full EXE inside the engine were not tested in this pass.
Fixtures using substituted math helpers do not prove their native
implementations; placeholders are not installed. The game and installed assets were
neither launched nor modified. Completeness of the camera or the full game is not claimed.

## Quota and Halt

[Initial snapshot](usage-before.json): 8% used, 92% remaining.
[Pre-validation snapshot](usage-handoff.json): 12% / 88%.
At 12%, new candidate work stopped, reserving headroom for validate/publish.
User floor is at least 85% remaining. This is an integer account-wide counter
including the coordinator; it does not isolate Sol spend.
Weekly quota reset: around Unix `1793383168` (±1 s observed).
Yield from a single small pass cannot be extrapolated linearly to the whole EXE.

## Re-verification

After setup, sync, and registering your own maintenance claim:

```powershell
python tools/recovery.py validate --claim CLAIM_UUID `
  --proof-script decomp/experiments/coverage-math-20261025/verify.py `
  --proof-script decomp/experiments/coverage-math-20261025/batch02/verify.py `
  --proof-script decomp/experiments/coverage-math-20261025/batch03/verify.py `
  --proof-script decomp/experiments/coverage-data-20261025/verify.py `
  --proof-script decomp/experiments/coverage-data-20261025/verify_text.py `
  --proof-script decomp/experiments/coverage-scene-20261025/verify.py `
  --proof-script decomp/experiments/coverage-scene-20261025/objects/verify.py
```

The validation receipt is local and bound to the exact HEAD/base. Guarded publish
publishes only that verified HEAD. Shared registration protects contributors
within protocol bounds; accepted VAs/intervals must not be recovered again.
