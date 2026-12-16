# Four Proof Files and Class Reference Checks in a Single Controls Plan

On the saved DLL/MAP, combining both changes delivered the best result for the queue. Full-command median dropped from 3.122 s to 2.743 s (12.2%), and time to first acceptance from 2.316 s to 1.929 s. Median peak working set grew from 283.6 to 292.2 MiB. All eight full-queue comparisons against the baseline showed a speedup.

## Variant Comparison

Same warm archive, base commit `5a7ed0f2`, eight rounds of 12 fresh processes. The order of the four variants is balanced by position and predecessor. Each process ran the standard command and reported its Windows `PeakWorkingSetSize`. Full-command timing includes process launch and exit. Times are in seconds.

| Scenario | Variant | Command | To first / last acceptance | Peak, MiB | Archive bytes/h |
|---|---|---:|---:|---:|---:|
| #26 | Base | 1.056 | 0.984 / 0.984 | 283.3 | 180,783 |
| #26 | Four files | 1.043 | 0.974 / 0.974 | 283.2 | 182,996 |
| #26 | Class bounds | 1.117 | 1.037 / 1.037 | 283.3 | 170,809 |
| #26 | Combined | 0.997 | 0.935 / 0.935 | 283.3 | 191,476 |
| #26 and #39 | Base | 1.373 | 1.195 / 1.300 | 283.2 | 2,038,017 |
| #26 and #39 | Four files | 1.357 | 1.182 / 1.283 | 283.3 | 2,061,122 |
| #26 and #39 | Class bounds | 1.377 | 1.213 / 1.308 | 283.0 | 2,031,635 |
| #26 and #39 | Combined | 1.358 | 1.177 / 1.279 | 283.3 | 2,059,374 |
| Queue | Base | 3.122 | 2.316 / 3.046 | 283.6 | 4,373,259 |
| Queue | Four files | 3.005 | 2.190 / 2.930 | 284.2 | 4,544,646 |
| Queue | Class bounds | 2.912 | 2.104 / 2.815 | 283.7 | 4,688,956 |
| Queue | Combined | 2.743 | 1.929 / 2.662 | 292.2 | 4,978,280 |

Every run compared the full report (excluding timers) against the pinned archive fingerprint. For #26, that is one probe of 53 bytes; for the pair, two probes of 777 bytes. For the queue, all 132 plan entries, 38 full proofs totaling 3,793 bytes in 38 probes, and decisions across 49 candidates matched. Nine bodies await bindings and two are excluded pre-probe. Small scenarios did not touch the four target files. Process startup jitter is noticeable relative to small-plan prep time. [All 96 measurements](results.json)

## Decoding the Four Documents

An isolated test replayed the lookup order from the standard plan. Time was measured without memory tracing; live Python object memory after file use was measured separately. The compact variant stores `symbol`, `va`, `size`, and `native_sha256` in original row order, preserving missing keys, duplicates, and malformed row types. Every request re-reads the file, and reuse requires exact byte equality.

| Archive | Lookups | Uncached parse, ms | Full cache / compact build, ms | Full / compact, MiB |
|---|---:|---:|---:|---:|
| official-vcl-124 | 2 | 59.4 | 27.6 / 39.2 | 21.93 / 7.66 |
| fast-vcl-109 | 6 | 55.6 | 9.8 / 10.2 | 7.86 / 2.75 |
| fast-classes-103 | 10 | 51.4 | 6.4 / 7.7 | 4.24 / 1.56 |
| official-vcl-110 | 4 | 38.5 | 9.9 / 12.3 | 8.14 / 2.86 |

The full 22-read sequence took 246.9 ms uncached, 72.4 ms with full documents, and 83.1 ms with compact records. Both caching variants parsed the files four times. The compact variant was chosen for the standard command: it retains 14.82 MiB instead of 42.18 MiB at a cost of 10.7 ms extra over this sequence. [Lookup breakdown, timing, and memory](costs.json)

## Bounds and Refusals

The index stores row numbers for each compiled/native pair of `native_class_reference_cell` entries. For a plan, it selects rows of declared pairs, named bounds of requested native addresses, explicit constructor entries, and initializer rows, returned in original order. The original verifier repeats its checks on that filtered list. On structural ambiguity (such as a missing class-reference address), it falls back to the full document.

Across 6,529 source rows, 73 distinct class-reference pairs appeared. 193 rows of all needed kinds remained in the plan. All 476 comparisons against full scan matched, including 16 hits across eight distinct pairs. In all 16 calls, full VMT and class-owner check results matched. In a separate timing, full scan took 148.1 ms, parsing and list construction took 10.9 ms, and subsequent reconciliation took 4.9 ms. [Lookup, tamper controls, and historical Controls groups](classes.json)

- For each of the four files, tested swapping an entry and the whole file between groups, altering SHA256 while preserving file size and mtime, truncating JSON, recovery, and duplicate handling. Checked both row orderings when a missing-field row appears before or after a valid row. [Per-file results](files.json)
- Swapping compiled address, native address, or type drops the pair from reference lookup results. The tested pair has independent evidence via the `Classes.TThreadList.Create` operand, which both versions preserved. Corrupted VMT, wrong class size, duplicate owner, and modified native image produced the same refusals as baseline.
- Separate input tampering for group #18 in the standard queue was reproduced across the four files and the bounds catalog. Verified refusal reason, full plan, and hashes of bodies passing in the same run. [Failure isolation](failures.json)

## Next Bundle on the Same Archive

In a separate trace, binding discovery in `FamilyEvidence.discover` took 0.437 s, including 0.184 s in `menu_dependencies` and 0.170 s in `lazy_storage`. Late providers `version` and `flags` took 0.193 s and 0.133 s. Some supplementary IDR maps are loaded in both stages. These numbers indicate where to measure redundancy; the removable share is not yet known. [Current queue timers](remaining.json)

1. Pin control plans, provider order, and proof hashes for three queue sizes.
2. Break down `menu`, `flags`, and `version` costs into IDR map opening, hashing, line parsing, and name merging.
3. Count repeated reads per file, expected digest, and bytes actually consumed.
4. Test reading/hashing one snapshot and reusing parsed names across stages of a single plan.
5. Compare copying the full base IDR dictionary against storing only additions and conflicting addresses.
6. Verify address sets under duplicates, case differences, and multiple owners of one name.
7. Swap a map between providers, including an edit preserving size and timestamp; verify local-file behavior and Git fallback.
8. Break down `lazy_storage` time per candidate into Pascal recognition, instruction decoding, constructor lookup, and class verification.
9. Find repeated Delphi metadata parsing between Controls and `lazy_storage`; measure the cost of sharing a single decoder.
10. Test reusing the list of matching constructors while preserving IDR and historical ABI checks.
11. Reconcile all produced compiled/native pairs, rationales, and call addresses.
12. Test VMT, class size, constructor target, and relocation swaps on modified input copies.
13. Test held menu calls and `FindItem` callback address separately, then failure of one provider alongside a passing neighbor.
14. Compare baseline, IDR optimization, `lazy_storage` optimization, and both together in interleaved processes.
15. Across three scenarios, compare wall time, first and last acceptance, retained memory, and peak working set.
16. Reconcile all 38 proofs, 49 decisions, 132 plan entries, and archive bytes per hour. Keep changes with measurable gains and expose the next expensive redundancy.

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/controls-boundary-plan-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/controls-boundary-plan-20261119/controls.py
```
