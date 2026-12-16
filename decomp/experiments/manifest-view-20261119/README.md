# Cost of project.json During VCL142 Replay

The loader accesses a single top-level field, `pascal`, whose contents (including `libraries` and `compiler_support`) are loaded from versioned manifest parts. Equality of the entire field and the output of standard `v.settings` was verified against the full file.

The standard reader still hashes (SHA-256) all bytes of the active `project.json`. On a first-seen hash, a full parse independently computes two digests—the canonical full object and its `pascal` section—and the repository Store authenticates an entry in `.local/prebind-manifest-cache` keyed by exact file hash and reader code. On a repeat run, consumed part hashes are checked, their contents matched against the `pascal` digest, and the index's `expanded_sha256` matched against the full-object digest. Materialization stamps, file size, and mtime are ignored. This check covers compiler inputs; full bundle validation remains the responsibility of `project_manifest.py check`.

If an edit alters the full object or the index is stale, the loader falls back to parsing the local file, verifies it against the same-run SHA-256, and runs normal compilation-context validation (`full_manifest_differs`; legacy indexless format uses `full_legacy`). A corrupted consumed part raises an error before any strict trial, and a cached entry with an invalid MAC triggers full-file re-verification.

## Measurements

File size: 133,286,600 bytes. Medians across seven isolated runs: read 35.5 ms, SHA-256 59.3 ms, UTF-8 decode 20.3 ms, JSON parse 353.1 ms. The old full loader opened the file separately for parsing and hashing; a cache hit leaves a single full-file read for hashing.

| Families and mode | Command, s | Setup, s | First / last pass, s | Archive bytes/h |
|---|---:|---:|---:|---:|
| #26, legacy full parse | 1.791 | 1.366 | 1.722 / 1.722 | 106 546 |
| #26, cold cache | 2.165 | 1.827 | 2.097 / 2.097 | 88 137 |
| #26, repeat | 1.199 | 0.861 | 1.133 / 1.133 | 159 182 |
| #26 and #39, legacy full parse | 2.037 | 1.366 | 1.910 / 1.955 | 1 373 454 |
| #26 and #39, cold cache | 2.638 | 1.943 | 2.452 / 2.564 | 1 060 234 |
| #26 and #39, repeat | 1.466 | 0.864 | 1.357 / 1.401 | 1 907 530 |

Comparison against `118a7adf` ran in separate processes measuring full CLI startup-to-exit time. In both configurations, 7 of 7 paired runs were faster on repeat, with median savings of 0.592 s (33.1%) and 0.570 s (28.0%). Cold cache was measured once per configuration; initial overhead pays back in roughly 1–2 repeat runs on an unchanged manifest. One function yields 53 archived bytes in 1 trial; the pair yields 777 bytes in 2 trials.

## Controls and Reproduction

Across 49 candidates, 38 of 38 archived proof hashes (3,793 bytes) matched, with 9 awaiting bindings and 2 excluded by pre-check. Automated controls cover local edits preserving size/mtime, fake generation stamps, tampering with a shared part and coherently swapping a part + index hash, stale `expanded_sha256`, MAC-tampered cache entries, reformatted JSON, and indexless format. A separate CLI run targets a copy of the real manifest and touches only temporary test-tree and cache files.

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/manifest-view-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_recovery_manifest_view.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_project_manifest.py
```

On the large-manifest copy, unchanged input gave `verified_hit` and editing description text gave `full_manifest_differs` with the same proof. Altering the compiler checksum in the local file triggered `Compiler/library input changed`, and corrupting the library list triggered `Manifest part hash mismatch`.

In three extra warm runs, medians were 0.104 s for `v.settings`, 0.240 s for `compilation_context` validation, and 0.136 s for reading/parsing the native index. The next target is sharing the compiler/library file walk between settings setup and context validation.

Full measurements, config SHA-256, queue output, and tampering rejections live in [results.json](results.json).
