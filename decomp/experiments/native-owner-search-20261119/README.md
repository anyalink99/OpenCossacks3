# Archived Owner Verification in native_ranges.json

On the archived DLL and MAP, the 49-candidate queue completed in 4.056 s instead of 4.237 s (median of seven paired runs). Across all runs, hashes of all 38 full proofs and decisions for every candidate matched. Nine bodies await bindings, and two are excluded during planning. 3 793 archived bytes were re-verified; net new source gain is zero.

## Operation Costs

Reading 12 440 426 bytes took 4.2 ms, SHA256 took 6.2 ms, and JSON decoding/parsing took 141.3 ms in a separate measurement. Previously the frozen reader opened the file first as text and then as bytes. The standard path now parses and hashes a single snapshot. A control compared parsed data and the entire input-digest dictionary against the original reader.

| Strict checks | Overlap via full scan, ms | Lookup via built index, ms |
|---|---:|---:|
| 1 | 10.39 | 0.023 |
| 2 | 12.32 | 0.026 |
| 6 | 38.42 | 0.041 |
| 12 | 73.10 | 0.060 |
| 38 | 233.18 | 0.140 |

In an isolated measurement, building the index took an additional 59.06 ms. For 38 bodies, total time for this stage was about 59.2 ms. In the standard command, index build was measured separately and took 16.51 ms median. Those series measured different segments under different conditions. The threshold was chosen conservatively from the isolated 6- and 12-body comparison. The queue builds the index at 12 ready bodies; this archive started at 27. Small requests keep the full scan. The threshold is tied to this archive and machine.

The index holds all parts of all owners. Lookup narrows the range by interval start and prefix maximum end, then checks the end of each matched part. Unchanged strict receives all overlapping owner entries and the full entry of the claimed owner, including parts outside the verified body. Planning and binding search work with the full original dictionary.

## Full Command

Baseline is local commit `7561edac`. For each scenario, seven pairs ran in fresh processes with a warm manifest cache, alternating variant order. First and last acceptance times were measured from process start. Index construction is included in total time.

| Scenario | Probes / bytes | Command before → after, s | First accept before → after, s | Last accept before → after, s | Archived bytes/h before → after | Faster pairs |
|---|---:|---:|---:|---:|---:|---:|
| #26 | 1 / 53 | 1.012 → 1.010 | 0.952 → 0.948 | 0.952 → 0.948 | 188 463 → 188 830 | 4/7 |
| #26 and #39 | 2 / 777 | 1.351 → 1.321 | 1.195 → 1.161 | 1.290 → 1.255 | 2 070 167 → 2 117 763 | 5/7 |
| Full queue | 38 / 3 793 | 4.237 → 4.056 | 3.234 → 3.253 | 4.162 → 3.983 | 3 222 685 → 3 366 881 | 6/7 |

The full queue finished 4.3% faster. Time to first result rose by 19 ms. Effect on small requests varied between runs. Full outputs of normal preview for #26 and `--verify` mode for all 49 candidates were checked separately against the baseline commit. Individual timings, decision fingerprints, and reference hashes are in [results.json](results.json).

## Boundaries and Tampering

- An independent pass verified owner sets across 103 409 distinct queries over 23 290 parts of 22 368 owners, including whole parts and 1 byte on each side of every boundary. Additionally, 38 direct comparisons against full scan and 378 queries on a synthetic map with nested, touching, coincident, and composite intervals were executed.
- On an on-disk copy of the real index, both implementations identically rejected truncated, moved, extra, and deleted fragments, a missing owner, and nested or enclosing competitors. The truncated range preserved file size and mtime. When replacing the file between parsing and hashing, the active check retained the first snapshot while the next reader saw the tamper.
- An added range adjacent to `ComCtrls.InitToolMenuHooks` preserved its proof. The same range entered neighboring `ComCtrls.ToolMenuGetMsgHook`, which failed due to overlap. After restoring the original, both archived hashes matched. [controls.json](controls.json) records file digests, decisions of both implementations, and timers.

## Next Step

In a separate queue trace, two `witnesses.extra` calls for Controls took 1.746 s out of 2.127 s of plan preparation. Next, measure shared and group-specific operations, remove the costliest confirmed repeat within a single run, compare all produced bindings and failure reasons, test owner/operand tampering, then rerun the three scenarios and check all 38 proofs.

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/native-owner-search-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/native-owner-search-20261119/controls.py
```
