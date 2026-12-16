# Which Failures of the 711-Function Publication Can Be Seen in Advance

Check dated November 19, 2026. Across 67 historical batches, two diagnostic rules flagged both builds with a problematic Delphi search scope and one problematic `ListView` binding. Across 62 pairs of successful checks, the archive confirmed identical assigned reports. Confirmed skippable re-checks between those two revisions: **0 of 62**. [Per-row results](results.json)

## Early Detection

Only Git objects existing at the start of each attempt were used for prediction. The baseline is `79ada40c`. The 711-body manifest and ledger are identical across all four snapshots. Compilation-scope changes were read from the installer version in each snapshot. Postmortem logs were consulted only during evaluation. The rules were chosen retrospectively for known failure classes; precision on an independent publication remains to be measured.

Current `inspect_project` and `inspect_ledger` checks accepted 67 layers / 711 functions. None of the 67 entry points had a supported contract for the current `Classes` MAP forecast. `review-refusals --archive-index` lists separate `Actions` and `VCL` builds; the DLL/MAP pairs checked there are not receipts of the two builds in this publication. Standard manifest validation and the `Classes` forecast produced none of the three concrete diagnoses.

| Diagnostic in this experiment | Visible before launch | Checked against outcome |
| --- | --- | --- |
| Extra-source scan | For each layer, declared sources were compared against PAS/DCU files visible in the build directory and search paths, accounting for cases where the installer copied only declared files into the build. At `cdc77a46`, 4 of 17 builds (8 of 67 layers) triggered a warning, including `ListView` and `ImageList`, both seeing extra `ActnList`, `Buttons`, `ExtDlgs`, and `Menus`. | After fixing `ListView`, 3 builds still warned; after fixing `ImageList`, 2 remained. With those two (`SynEdit` and `Win32Geometry`), the full EXE matched in attempt 3. An extra visible file indicates a linking-change risk; actual inclusion requires separate confirmation. |
| Transition from overload resolution to already-accepted code | In the old `ListView` report, a dependency was marked `exact_retained_overload`. In the new manifest composition, the same address already belongs to `classes-geometry`. Out of 67 groups, the rule flagged one: `Classes.InvalidPoint`, address `0x42370C`. | The old verifier on that branch required a single address by name and got multiple. In attempt 5, warnings among the 62 passing groups were 0. Four other groups did not produce a result then. |

Both rules provide hints for targeted pre-checks. Confidence is higher for the specific overload warning. Blocking a build solely on adjacent visible files would also have stopped two passing builds.

## What Is Known About Re-Running the 62 Groups

Comparing `677e9c9b` and `2ad31382`. For each group, we matched the verifier name actually executed in timers, the ledger assignment, the pinned-input list, the pipeline log, and both artifact inventories. Identical artifact filenames are compared by hash after stripping the temporary run-directory prefix.

| Comparison | Result |
| --- | --- |
| Assigned verifier, pinned-input list, changes to files in that list | Unchanged in 62/62. A separate 63rd group (`ListView`) changed verifier and serves as the mandatory re-check control. |
| Saved Pascal/DPR and assigned reports | Listed Pascal/DPR files and all assigned reports matched in 62/62, including a report with a non-standard name. Reports are pinned in Git and were checked in both successful runs of each group. |
| Transition between revisions | One verifier assignment changed in the ledger. In the native index, only the ledger hash changed. The new `ListView` verifier and its input list were added. |
| Aggregate input hash | Differs in 62/62. The pipeline hashes a snapshot of the entire tree, including changed files. The certificate key additionally includes exact `HEAD`. |
| Same-named DLL and MAP files | DLL and MAP hashes differ in 62/62. Inventories record hashes, while the publication archive does not store the file pairs themselves. Hashes alone cannot isolate whether the difference lies in headers, paths, code, or addresses. |

The active mechanism reused 0 certificates. Independently proving transfer of even a single proof from these reports was also impossible. Matching a frozen report across two fresh successful runs does not establish completeness of all compiler and verifier inputs. For the next check (#13), the most useful step is to preserve **both** DLL/MAP pairs of one group along with the actually resolved PAS/DCU files, environment, and verifier inputs. Then code sections, addresses, and bindings can be compared, and rejection verified when a significant input changes. Time savings remain unmeasured.

## Reproduction

Requires the recovery Python environment, Git objects from the archive branch `origin/temp/FG/recovery-711-postmortem` (commit `758b2605`), and the main project history. Run from the repository root:

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/publication-711-review/review.py --check
```

Without `--check`, the command prints the full JSON to stdout. It uses only Git reads, data analysis, and a temporary copy of the checked producer file. It does not invoke Delphi, install functions, or issue certificates.

## Standard Validator Queue

The `iteration126` route now writes `proof-queue.json` to the run log directory after preflight audit. It records ordering, priority reasons, worker count, and preparation time. Within each worker's queue, overload conflicts come first, followed by builds with extra visible PAS/DCU files, then the remaining groups in original order. This preserves working directories and cache keys. Each assigned verifier runs through the regular pool exactly once. The receipt lists results in the original audit order. Detailed failure output appears in `<group>/verifier.log` as execution proceeds.

On the snapshot before attempt 1, the queue highlighted four builds, including `ListView` and `ImageList`. After fixing `ListView`, the `ImageList` warning remained. Such a hint flags risk before building the full EXE. A strict per-group verifier can still pass even when canonical linking diverges.

| Four workers | Original log | Reordered queue, model |
| --- | ---: | ---: |
| `ListView` verifier position in attempt 5 | 51 (13th on its worker) | 3 (1st on the same worker) |
| First failure notice from runner start | 1:02:43 | 8:46 |
| Groups that started preparation by then | 54 | 6 |
| Verifier processes started by then | 52 | 5 |
| Entire successful attempt 6 run | 1:26:53.07 | 1:26:53.75 |
| Assigned and passing groups in successful run | 67 | 67 |

In the model, savings **until failure detection** were 53 min 58 s (rounding the difference of original timers). The other workers continue under normal rules. Expected return time of the entire failed command remained around 1:14:50.

Scheduling overhead was measured directly on four historical input sets (five warm runs per snapshot, medians 0.41–0.43 s). The model reproduces the original order and first-failure time from the log, then transfers observed intervals from the start of one group's preparation to the start of the next preparation on the same worker, preserving internal offsets to verifier launch and result. For the final group, archiving or failure completion is used. The shared tail and out-of-pool time remain unchanged. Therefore, on a successful run, the modeled duration change equals the cost of scheduling plus the extra test suite. Changes in disk contention and locking under the new ordering must be established by a live run. [Measurements and both queues](queue-results.json)

Reproduce the comparison against the current scheduler and print JSON from the project root:

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/publication-711-review/benchmark_queue.py
```
