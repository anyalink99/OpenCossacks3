# Re-Checking Auxiliary IDR Maps and lazy_storage

On the VCL142 archive, the combined change reduced full-queue median runtime by 242 ms (8.3%) relative to baseline `8fd3f159`. Comparison covers the entire plan including negative decisions. Archive throughput counts 3,793 previously accepted bytes; new source credit is zero.

## Time and Memory

Each cell shows median process wall time (seconds) and median peak Python working set (MiB) across eight rounds and 96 separate processes with alternating variant positions and scenario order. Wall time includes Git; child Git working set is outside Python's measurement. [All samples, first/last acceptance times, and hashes](results.json)

| Archive selection | Baseline | IDR only | `lazy_storage` only | Both |
|---|---:|---:|---:|---:|
| #26, 53 bytes | 1.030 / 285.5 | 1.077 / 287.2 | 1.048 / 285.7 | 1.102 / 287.2 |
| #26 and #39, 777 bytes | 1.341 / 286.9 | 1.386 / 283.6 | 1.375 / 283.7 | 1.436 / 283.5 |
| Full queue, 3,793 bytes | 2.906 / 292.3 | 2.778 / 300.8 | 2.740 / 283.9 | 2.664 / 283.9 |

On the full queue, IDR beat baseline in 7 of 8 pairs, and each variant with the new `lazy_storage` won 8 of 8. With both changes, first acceptance shifted from 2.080 s to 1.870 s, and last acceptance from 2.835 s to 2.565 s; archive verification throughput rose from 4.70 to 5.13 MB/h. On small selections, the combined variant won only 1 of 8 pairs each because the harness imports the full experimental module bundle before dispatching.

A separate `tracemalloc` pass measures live allocations from `FamilyEvidence` creation, showing MiB after queue completion (including current-carrier caches, excluding pre-trace objects; post-initial-plan figures are also saved). [Retained allocations](retained.json)

| Selection | Baseline | IDR | `lazy_storage` | Both |
|---|---:|---:|---:|---:|
| #26 | 3.59 | 3.59 | 3.59 | 3.60 |
| #26 and #39 | 3.66 | 13.23 | 3.66 | 13.24 |
| Full queue | 14.84 | 15.99 | 45.16 | 46.31 |

Another 36 runs compare baseline vs. combined loading only the chosen implementation. Across six alternating pairs, the full queue sped up from 2.740 s to 2.600 s (5.1%, winning 5 pairs); single-family moved 1.039 → 1.055 s and two-family 1.360 → 1.375 s (each winning 3 of 6 pairs). Both experiments confirm the gain on the full queue. [Independent paired comparison](confirm.json)

## IDR

Three distinct paths share one 25,560-line map. In `fast-script-98aa`, the local SHA-256 differs from the pinned value, so the regular queue exercises reading from Git, whereas menus require local byte equality. For `flags`, `managed`, and `version`, bytes of all six files—and, on mismatch, the corresponding `HEAD` object—are verified before every use. One child Git process serves queue queries and closes on exit.

Parse count fell from eight to four. Across three profiled runs, median pure parse time per sequence dropped from 57.6 ms to 24.0 ms; file reads took 3.5 vs. 2.6 ms, SHA-256 took 4.4 vs. 6.6 ms, and Git queries took 46.0 vs. 43.9 ms. For `flags`, median step time moved from 122.6 ms to 54.5 ms; late re-verification added 4.7 ms for `managed` and 4.5 ms for `version`. Separate phase medians do not sum to total command time. [Paths, pinned hashes, counters, and time breakdown](idr.json)

Across the same 25,451 names, a full copy was compared against overlaying deltas onto the base map. Building already-parsed sets took median 6.1 vs. 8.3 ms with retained allocations of 6.16 vs. 5.54 MiB, with identical address sets at every stage. Case-variant repeats, multiple owners, missing names, and base-map immutability were all verified.

## Constructors and Fault Isolation

Across 49 candidates, separate timings measured Pascal recognition (`5.6 → 4.1 ms`), instructions (`2.3 → 2.4 ms`), class (`147.1 → 21.9 ms`), and constructor (`10.3 → 4.5 ms`) in one instrumented profile. Across three `lazy_storage` calls, three metadata file reads remained while repeat JSON decodes dropped from three to zero. Historical constructor-row filtering is reused per matching name, while MAP, current IDR addresses, and historical ABI declarations are checked per candidate. [Per-candidate stages and Controls checks](lazy.json)

For `Controls.RegisterDockSite`, `Graphics.GetClipboardFormats`, and `Graphics.GetFileFormats`, slot addresses, class references, constructors, binding justifications, and callsites matched on both sides, agreeing across early and all six late providers. Tampering with call target, VMT, class size, `HIGHLOW`, owner, and ABI was still rejected after warmup. `GetParentMenu`, `HiWord`, and the `FindItem` callback were checked individually. [Address pairs, rejection reasons, and tampering controls](controls.json)

Tampering with the map while preserving size and mtime triggered a strict menu-verification failure while independent providers preserved all 38 confirmations. Tampering right before `version` with a valid Git object kept the entire plan intact; tampering with Git bytes as well caused only the `version` provider to fail while 37 confirmations held. A missing object and a `tree` response followed by reading a valid `blob` through the same process were also verified.

In the standard run, all 38 proof SHA-256 hashes, 49 decisions (38 confirmed, 9 pending, 2 excluded), and 132 binding entries (including 77 with separate evidence) matched, with trial count unchanged at 38. Normalized full-plan digest: `ecd28c0460731ace965554e94ad988455b8a3f0dc0dc3d492fac82ebff503499`.

## Next Chain on the Same Archive

1. Capture live allocations before `Controls`, after `Controls`, after `lazy_storage`, and on plan exit.
2. Attribute raw metadata bytes, parsed class records, and IDR structures by owner.
3. Determine the last access to each object across all three selection sizes.
4. Compare freeing the decoded document after the plan against its current lifetime.
5. Compare the full document against only the subset of fields read by the class verifier.
6. Test repeating the plan on the same carrier, byte changes, and duplicate owners after warmup.
7. Measure the three MAP-entry passes when emitting direct pairs from `flags`, `managed`, and `version`.
8. Test re-emitting confirmed pairs keyed by actual map and MAP digests.
9. Verify ordering, duplicates, multi-address names, and justifications for every emitted pair.
10. Test distinct pinned hashes across consecutive providers, late tampering, and Git failures.
11. Compare baseline, data-lifetime changes, pair reuse, and combined across all three selections, including separate child-Git accounting.
12. Cross-check 38 proofs, 49 decisions, 132 entries, time to first acceptance, total time, and retained MiB.

## Reproduction

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/idr-lazy-plan-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/idr-lazy-plan-20261119/confirm.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/idr-lazy-plan-20261119/profile_inputs.py
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/idr-lazy-plan-20261119/controls.py
```
