# Compiler and Library Paths in Saved VCL Context

Compared `prepare-bindings --last-dependency` against the loader from `6bd25cae` on a saved DLL/MAP. The manifest lists 776 library references and 27 helper files. Both variants re-enumerated compiler and library directories and read and hashed 803 files (30,510,170 bytes). The entire v1 context matched the producer receipt, along with tree SHA256 `e575b6facb4dc8089758d92d8a382a0dbaa2f32ee9f5361d1c8c581e143aaf93`.

## Eliminated Redundancy

The old path canonicalized names during settings setup, directory traversal, and hash reconciliation. The verifier now records the mapping from exact path spelling to canonical path once while walking the tree. Manifest references use this table within the current check. Any other path spelling, including `..`, falls back to the standard OS resolver. Full tree membership still enters the digest, including unlisted files. No cross-run cache is kept for these files.

| Operation | Before | After |
|---|---:|---:|
| Path resolutions inside both roots, including `lib` directory | 2,412 | 805 |
| Of which duplicates for the same spelling | 1,608 | 1 |
| File reads | 803 | 803 |
| File content SHA256 computations | 803 | 803 |
| Settings and full compilation context, median of 7 runs | 0.297 s | 0.171 s |

In a separate trace, duplicate resolutions took 0.161 s before the change and under 0.001 s after. CLI repetitions themselves were timed without file tracing. In [results.json](results.json), `path_counts` groups specific paths by six counters: resolves before/after, reads before/after, hashes before/after.

## Full Command

Seven fresh processes per side with a warm manifest cache, alternating variant and scenario order. Time to acceptance is measured from process launch until the unmodified strict check returns.

| Families | Command, s | Prep, s | To first / last acceptance, s | Probes and bytes | Archive bytes/h |
|---|---:|---:|---|---:|---:|
| #26 | 1.163 -> 1.018 | 0.834 -> 0.690 | 1.098 / 1.098 -> 0.951 / 0.951 | 1 / 53 | 164,114 -> 187,495 |
| #26 and #39 | 1.429 -> 1.351 | 0.829 -> 0.710 | 1.322 / 1.364 -> 1.184 / 1.284 | 2 / 777 | 1,957,492 -> 2,070,960 |

All 14 paired measurements showed lower total wall time. Median reductions were 12.5% for one family and 5.5% for the pair. Across the archive queue, all 38 full proof hashes (3,793 bytes) matched. Nine of 49 candidates await bindings and two are excluded by pre-check.

## Tamper Controls

On a separate copy of the compiler, libraries, and carrier, a test receipt was bound to new absolute paths using the previous verifier. Both variants computed the identical full context; working and test receipts differed as expected in paths and the resulting digest. On the clean copy, the standard CLI reproduced the archive proof.

* Flipping a single byte in `DCC32.EXE`, `ACCCTRL.DCU`, or `BORLNDMM.DLL` while preserving original size and mtime triggered `Compiler/library input changed`. Deleting a pinned DCU caused the same refusal.
* Adding an unlisted file to the library directory triggered `Changed compiler context`. With a separate receipt for the 804-file tree, CLI passed; deleting that file under that receipt likewise triggered `Changed compiler context`.
* After restoring the tree and original test receipt, the proof hash matched again. Refusal details are in [controls.json](controls.json).

Next candidate: interval ownership check in `native_ranges.json`. In an isolated control, reading and parsing 12,440,426 bytes took 0.135 s (median of three runs). Full traversal of 22,368 records with the same overlap predicate took 0.005 s for one body, 0.008 s for two, and 0.129 s for 38. This is an isolated measurement of one strict-check condition.

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/compiler-tree-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/compiler-tree-20261119/controls.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_recovery_compiler_context.py
```
