# When to Re-Check a Body and Which Family to Pick Next

This experiment replays acceptance on saved DLL and MAP files. The input sample is the 11 bodies / 883 bytes remaining from the [previous experiment](../linked-family-replay-20261119/README.md), all of which later gained proofs in the ledger—allowing us to test queue completeness and retry cost. Family selection is evaluated separately across 11 historical snapshots using only candidates known at selection time.

## Last-Dependency Queue

1. Record VA, size, address pairs, and priorities prior to gathering new evidence in [initial.json](initial.json).
2. Start with the two largest remaining consumers: for `Dialogs.TFindDialog.MessageHook` (222 bytes), verify the `FindOptions` array; for `Controls.TControl.BeginDrag` (194 bytes), establish the `PointToSmallPoint` call address and `SCannotDragForm` resource ownership. Checking the initial evidence set also unlocks `CreateSubClass` via `MainInstance`.
3. For each independently proven pair, mark all of its consumers and trigger strict verification of a body as soon as its final open pair closes. Shifting each of the three addresses by `+4` must fail on the exact tampered operand. At the end, run an exhaustive check of all 11 bodies, compare each proof against the archive, and independently check source-owner metadata where present in archive records.

[seed.json](seed.json) records events, evidence-lookup timings, every trial, three negative controls, and exhaustive verification output. [queue-results.json](queue-results.json) records three runs for each of five modes, execution order, time from start to first and last passing check, and verified hashes. Queue timing includes carrier setup, evidence lookup, and strict checks, excluding negative controls and final cross-checking; mode order rotates across repeats. The eager control uses the same lookup order as the two-seed run; any intermediate match with an open dependency is recorded separately.

## Three Ways to Pick a Family

4. On each snapshot, freeze three rankings before inspecting the next archive receipt: (1) sort by size; (2) sort by bytes with proven bindings, then by maximum bytes unlocked by one missing pair; (3) divide expected bytes by estimated time. A named dependency costs 1 work unit, an anonymous one with known memory access costs 2, and any other costs 4. Each body's size is divided by `1 + sum(missing dependency costs)`, with blocked bodies yielding zero. In the family time estimate, shared facts are paid once plus 1 unit per family and per body. This is a heuristic; the first two searches calibrate a global time scale without changing family order.
5. Using the frozen rankings, count unique bytes from the next historical receipt within the top 3, 5, and 10 families. For equal-time comparison, use one VCL142 carrier across four compatible snapshots. Each of 56 distinct family/input sets is timed three times with evidence lookup and strict verification (including failures). All three schedules receive identical operation durations and shared DLL/MAP open overhead, crediting only matches against archived proven bodies and ranges. Historical snapshot preparation time is reported separately.

Full forecasts live in [historical-forecast.json](historical-forecast.json), ranks and bytes from the **next** receipt in [historical-results.json](historical-results.json), and measured operations and schedules across **all** proven archive bodies in [historical-clock.json](historical-clock.json). `projected_budget` uses forecasted duration and is distinct from measured operations. Five snapshots have no eligible candidates at selection time; absence of a body from the next receipt means its outcome was unknown then.

## Results

Under identical lookup order, waiting for the last dependency cut strict trials from 20 to 11 (−45%), eliminating eight premature rejections and one intermediate match on `GetComCtlVersion`. All 11 results and 883 bytes matched on final audit, including six records with separate Pascal source-ownership proofs. All three shifted-address controls failed as expected. New ledger bytes: 0.

| Mode on 11-body remainder | Trials | To first pass, s | To last pass, s | Setup, s | Archive replay bytes/h |
|---|---:|---:|---:|---:|---:|
| Check after every fact, MessageHook and BeginDrag first | 20 | 4.65 | 6.29 | 4.32 | 505 150 |
| Wait for last dependency, same order | 11 | 4.72 | 6.27 | 4.35 | 506 620 |
| Wait for last, pick by size | 11 | 4.78 | 6.44 | 4.40 | 493 577 |
| Wait for last, pick by readiness | 11 | 4.88 | 6.59 | 4.53 | 482 473 |
| Wait for last, pick by bytes/min forecast | 11 | 4.97 | 6.63 | 4.63 | 479 173 |

Medians of three repeats. Under the fixed order, `MessageHook` passed at 4.83 s and `BeginDrag` at 4.89 s. Total-time median difference between the two same-order modes was 0.018 s—smaller than run variance. On this sample, only one final binding unlocked two bodies simultaneously (`Grids.NewStrItem` and `Grids.DisposeStrItem` in one family).

| Ranking | Top 3 families, bytes | Top 5, bytes | Top 10, bytes | `SetDown` rank | `Forms` rank | `Graphics` rank |
|---|---:|---:|---:|---:|---:|---:|
| Size | 181 | 181 | 181 | 27 | 11 | 14 |
| Readiness | 181 | 181 | 685 | 35 | 9 | 9 |
| Bytes/min forecast | 181 | 181 | 507 | 10 | 18 | 6 |

Totals sum bytes from the next receipt across 11 snapshots. On two early snapshots all rankings exhaust candidates within the top two slots (110 and 71 bytes); five snapshots are empty, and on `Click` the next receipt does not overlap candidates. The remaining three separate the methods.

For `SetDown` at selection time, two calls had only native names (`GetIndex`, `UpdateButtonStates`) and table `DownMessage` lacked a proven pair, leaving 0 ready bytes. The forecast scored 94 bytes as 18.8 expected bytes over six work units. Verifying the `Boolean` index, both table entries, calls, and full CFG reproduced the archive body; historical claim-to-commit duration was 562 s for the actual choice.

Equal-time-budget comparison gives a different view: median confirmed archive bytes at **5 / 7 / 10 seconds** after opening the carrier (snapshots partially overlap, so rows do not sum).

| Snapshot | Size | Readiness | Bytes/min forecast |
|---|---:|---:|---:|
| Click | 2 338 / 4 943 / 6 074 | 1 278 / 4 876 / 6 062 | 925 / 3 201 / 6 081 |
| SetDown | 2 338 / 4 943 / 6 074 | 1 278 / 4 876 / 6 062 | 925 / 3 201 / 6 081 |
| Forms | 2 776 / 4 943 / 6 017 | 1 278 / 4 876 / 6 017 | 925 / 4 202 / 6 017 |
| Graphics | 2 338 / 4 943 / 6 017 | 1 278 / 4 876 / 6 017 | 1 142 / 4 202 / 6 017 |

For `SetDown` alone, median time was 7.78 s by size, 8.53 s by readiness, and 5.40 s by forecast. Yet across all archived bodies, size delivered more bytes at 5 s and 7 s on all four snapshots, so the bytes/min forecast remains an experimental hint. The main measurable win for the standard workflow is saving nine strict trials after new evidence arrives. Extrapolating to new-source recovery time requires separate observation.

## Reproduction

From the repository root with saved carrier `.local/paired19/12`, standard Python, and historical Git objects:

```powershell
& ./.local/recovery-venv/Scripts/python.exe decomp/experiments/last-dependency-20261119/experiment.py
& ./.local/recovery-venv/Scripts/python.exe tools/test_recovery_yield.py
```

The first script re-opens saved inputs and regenerates this experiment's benchmark reports. Compilation, code installation, and publication are outside its scope.
