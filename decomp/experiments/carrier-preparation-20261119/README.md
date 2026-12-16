# Preparation of Saved VCL142 DLL/MAP

Comparison of standard `prepare-bindings --last-dependency` against the loader from commit `4224d69b` on carrier `.local/paired19/12`. One scenario selects `ComCtrls.InitToolMenuHooks` (#26, 53 bytes); the second adds the related family `ComCtrls.ToolMenuGetMsgHook` (#39, 777 bytes combined). Forecast and receipt are identical in both scenarios.

The old loader computed bounds for all `Controls` methods via `code_symbols`, which repeatedly called `map_entries` internally. When starting the queue, a shared bounds index was built additionally. The loader now passes already extracted entries into the shared index and immediately checks `Controls` using it. Receipt, DLL, and MAP are each read once. Hashing and parsing operate on the same bytes. Validation of the list and contents of all DCUs and the compilation context is preserved.

## How to Read the Measurements

Constructor profiling and command timing run separately in fresh processes. The profiler measures each version three times. Nested call durations are subtracted from the parent operation. Text reading includes decoding. In the old version's profile, building the shared queue index happened after the constructor; in the new version, it is part of preparation. Full-command timing includes this stage on both sides.

Across five paired repetitions, version order and scenario order alternate. Time to first and last acceptance is measured from child process launch until the unmodified strict check returns. Total time includes Python startup, output, and reading the report. Identical timing harness code is used for both versions. For each probe, the result hash is verified against the archive.

## Results

The previous series measured 2.22 s for preparing the pair. In the fresh comparison without profiling overhead, the baseline median is 2.275 s and after the fix is 2.000 s. For one family, preparation dropped from 2.283 s to 2.059 s. Constructor profiling adds instrumentation overhead, so absolute times in the table below come from the separate profiled series.

| Selected operations, s | Before | After |
|---|---:|---:|
| Relocations of two PEs | 0.707 | 0.669 |
| Manifest JSON parsing | 0.378 | 0.355 |
| Native-index JSON parsing | 0.126 | 0.128 |
| All read calls via Path | 0.223 | 0.214 |
| SHA256 via hashlib.sha256 | 0.108 | 0.092 |
| First / repeated path resolution | 0.077 / 0.139 | 0.069 / 0.149 |
| MAP entry parsing | 0.115 (2 calls) | 0.068 (1 call) |
| Controls bounds via old function, excluding nested MAP parse | 0.156 | 0 |
| Shared index and Controls lookup inside constructor | 0 | 0.015 |
| Full constructor with instrumentation | 2.387 | 2.102 |

MAP is now opened once instead of three times, and DLL once instead of twice. The change eliminated duplicate map parsing and bounds search; faster disk reads alone explain only a small fraction of the gain. Both PEs differ, so their relocations are still processed independently. The source index is still opened twice.

| Families | Full command before -> after, s | To first acceptance, s | To last acceptance, s | Strict probes | Archive bytes/h |
|---|---:|---:|---:|---:|---:|
| #26 | 2.897 -> 2.678 | 2.678 -> 2.452 | 2.678 -> 2.452 | 1 -> 1 | 65,867 -> 71,246 |
| #26 and #39 | 3.140 -> 2.901 | 2.893 -> 2.623 | 2.937 -> 2.671 | 2 -> 2 | 890,833 -> 964,196 |

In the first series, single-rank won 5 of 5 pairs, and two-rank won 3 of 5. Full-command medians dropped by 7.5% and 7.6% respectively.

For two families, we ran five more repetitions with reversed initial variant order. In that series, medians were 3.097 s and 2.940 s (-5.1%), with 4 of 5 pairs faster. Across both series, the overall score is 7 of 10. Thus the speedup is consistent in both series medians, though an individual run can take longer.

**Controls.** All 6,042 bounds across 66 modules matched the original calculation. All 11 remainder bodies matched full strict proof hashes. Across the full archive of 49 candidates, all 38 proofs (3,793 bytes) matched; nine bodies await bindings and two are excluded by pre-check. Shifting the FindOptions address by +4 held back only MessageHook, while ten neighboring proofs remained intact. An invalid receipt hash was rejected with `Producer receipt differs`. On a valid copy, both bodies passed initially, while individual swaps of MAP and DLL were rejected with `Changed DLL/MAP/DCU`.

## Reproduction

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/carrier-preparation-20261119/measure.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_recovery_queue.py
```

Requires the base revision Git object and the saved carrier. All tamper checks use a temporary directory. Full profiles, timers, raw repetitions, and control results are in [results.json](results.json).
