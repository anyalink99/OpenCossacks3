# Standard Re-Verification After the Last Binding

`tools/recovery.py prepare-bindings --last-dependency` checks ready bodies first. It then checks evidence groups on the saved VCL142 carrier and passes a body to the strict verifier as soon as its final address pair is confirmed. The queue is built from the input forecast. The `--forecast`, `--carrier`, `--receipt`, and optional `--rank` flags retain their normal meanings.

In the output JSON, `queue.providers` shows the source of each new pair and its consumers. In `queue.attempts`, each strict probe records elapsed time from queue start and the hash of the full result if it succeeded. `verdicts` separates strict failures, open bindings (`waiting_for_bindings`), and initial blocking conditions (`ineligible`). A failed evidence group is discarded as a whole while the rest continue to be checked. The MAP boundary cache lives within a single verified carrier instance.

Example from the repository root for the full archived list of 49 bodies:

```powershell
$py = '.local/recovery-venv/Scripts/python.exe'
& $py tools/recovery.py prepare-bindings --last-dependency --carrier .local/paired19/12 --forecast decomp/experiments/heldout-carriers-20261119/prediction.json --receipt 853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458
```

Out of 49 bodies, the original exhaustive run with `--family-evidence --verify` proved 27. The new queue reproduced all 27 plus 11 more from the [archived remainder](../last-dependency-20261119/README.md), totaling 38 strict probes and 38 proofs. Nine bodies await bindings and two are barred by the initial plan, so the command exits with code 2 while preserving results for all 38 succeeding bodies in its output.

## How It Was Measured

The same 11-body forecast, one pinned producer receipt, and the same six evidence groups. Each mode launches a separate standard CLI process. In the control process, boundaries come from the previous `code_symbols` function called separately per module. In the treatment process, method coordinates are indexed once, accounting for all module contribution boundaries and anonymous symbols. Five paired runs in alternating order. Command duration is measured externally until process exit. Native-index reading, PE loading, compilation-context verification, DLL, MAP, and DCU checks remain in both modes.

Median total command time fell from 5.142 s to 3.570 s (−1.572 s, or −30.6%). Five-run ranges were 4.833–5.458 s and 3.492–4.354 s. In both modes the queue ran 11 strict probes and confirmed 883 archived bytes.

| Stage, median in seconds | Previous boundary calculation | MAP index |
|---|---:|---:|
| Native image, index, and manifest inputs | 1.231 | 1.198 |
| Build context, saved artifacts, and initial DLL/MAP parse | 1.042 | 0.865 |
| Symbols and source directory | 0.054 | 0.048 |
| Per-body plan preparation | 0.201 | 0.199 |
| Shared boundary index creation | — | 0.013 |
| Queue with evidence, boundary lookup, and strict verification | 2.005 | 0.682 |
| Command from start to process exit | 5.142 | 3.570 |

Rows are individual medians. Total time also includes Python startup, module imports, ledger reading, and report output. The primary reduction occurred in boundary lookup during queue verification. The sum of medians of the two largest remaining preparation costs is 2.063 s.

Boundary-by-boundary comparison between the original and indexed implementations covers 66 modules and 6,042 methods in this MAP. All 11 strict proof hashes matched the frozen archived results. Shifting the `FindOptions` address by +4 left `MessageHook` queued while all ten neighboring proofs matched. The negative control with an invalid carrier receipt failed on open with `Producer receipt differs`.

Reproduce the benchmark and checks with:

```powershell
& $py decomp/experiments/queued-prebind-20261119/benchmark.py
& $py tools/test_recovery_queue.py
& $py tools/test_recovery_yield.py
```

Timings here reflect replay on archived DLL/MAP files. Recovery throughput for new source code requires measurement during an authorized live batch. [Raw measurements and checks](results.json).
