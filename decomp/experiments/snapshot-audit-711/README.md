# Four-Worker Input Audit

On the 711-function publication tree (`2ad31382`), median control-run duration dropped from **33.48 s to 22.81 s**—a savings of **10.67 s (31.9%)**. The resulting snapshot SHA-256 matched across all six runs. [Paired measurements](comparison.json)

## What Was Measured

Each of five separate directories held the exact same 11,407 Git files (1,005,678,137 bytes), expanded `project.json`, and a copy of the native EXE. Four threads used independent working copies and a shared traversal lock, matching the production pool. End-to-end timing covered two parent-directory snapshots, two snapshots per worker, initial manifest confirmation, lock wait, and comparing all ten results. Confirmation tables started empty on every run. Directory setup, Pascal compilation, verifier runs, EXE build, and one-time validator tests are outside this benchmark.

| Pair | Order | Old implementation, s | New implementation, s |
| ---: | --- | ---: | ---: |
| 1 | Old, new | 37.89 | 22.81 |
| 2 | New, old | 32.29 | 22.43 |
| 3 | Old, new | 33.48 | 22.83 |

Median aggregate lock wait across the four workers dropped from 33.36 s to 20.90 s. Because wait intervals overlap, they cannot be added to wall-clock savings. Full checkpoint impact requires a separate benchmark with live verifiers and builder.

## Where One Warm Traversal Spent Time

Instrumented traversals ran separately from paired timings. Both versions read files from disk and returned the identical snapshot.

| Operation | Before, s | After, s |
| --- | ---: | ---: |
| Path, symlink, and Windows reparse-point checks | 0.821 | 0.345 |
| File open, read, and close | 0.754 | 0.682 |
| Computing Git SHA-1 | 0.448 | 0 calls |
| Data and aggregate SHA-256 | 0.503 | 0.535 |
| Checking expanded manifest with valid confirmation | 0.054 | 0.053 |
| Remainder, including buffer prep and instrumentation overhead | 0.266 | 0.081 |
| **Full traversal** | **2.845** | **1.696** |

Previously, path validation invoked both `is_symlink()` and `lstat()`, rebuilding ancestor lists even for files sharing a parent. Now a single `lstat()` checks file type and reparse-point flags: every file itself is checked, while parent directory traversal stops at an ancestor already verified in the same snapshot. Each new snapshot starts directory validation fresh. [Baseline profile](profile.json) · [Post-change profile](profile-after.json)

When file contents first appear, the pool verifies its Git blob ID against the tree and caches `SHA-256 → Git blob ID` in memory. In every subsequent directory, the file is still opened, read, and SHA-256 hashed; skipping Git SHA-1 occurs only when both the fresh digest and expected Git ID match. No hashes from file metadata or disk are loaded into this table. Without the table, Git SHA-1 is verified on every file as before.

## Failure Controls

One of the four workers swapped a Pascal file with bytes of another already-verified file of the same length and restored its original mtime: its audit failed naming the exact file while the other three returned the original snapshot; restoring original bytes allowed verification to succeed. Separate tests cover modifying physical `project.json` under warm cache, rejecting escapes outside the root, and rejecting symlink/reparse-point attributes (using mocked `lstat` results). [Tests](test_audit.py)

## Reproduction

From the repository root, under an active service claim for long benchmarks:

```powershell
$python = '.local/recovery-venv/Scripts/python.exe'
$bench = 'decomp/experiments/snapshot-audit-711/benchmark.py'
& $python tools/recovery.py run --claim $claim -- $python $bench --output .local/audit-comparison.json
& $python tools/recovery.py run --claim $claim -- $python $bench --profile before --output .local/audit-before.json
& $python tools/recovery.py run --claim $claim -- $python $bench --profile after --output .local/audit-after.json
& $python decomp/experiments/snapshot-audit-711/test_audit.py
```

The harness loads the previous function from `bdee61f3` and runs the new path via `Workers.snapshot`. Temporary copies are created inside `.local` and removed after measurement.
