# First-Trial Binding Proofs

17 previously accepted bodies totaling 2,360 bytes were checked across six saved carriers. Candidates come from two forecasts produced prior to the original batches. Standard rules re-verify bindings on the current DLL/native pair before the first strict invocation. Evidence includes returning `CaptureControl`, passing and storing a WinAPI hook, `Self` assignment, and a local integer-constant table indexed by an enum before `ShowWindow`. The latter rule extracts the procedure, parameter, enum, and table names from source. Verified Delphi 7 instruction forms are supported; arbitrary operand forms may leave an open dependency.

## Archive Comparison

| Family | Accepted bytes | Trials per log | With pre-first-trial preparation | Substitutions causing rejection |
| --- | ---: | ---: | ---: | ---: |
| Controls, DragObject | 811 | 13 | 6 | 24 |
| Controls, ActiveDrag | 803 | 5 | 2 | 11 |
| Controls, CaptureControl | 276 | 8 | 3 | 10 |
| Controls, ControlAtom | 336 | 8 | 3 | 15 |
| ComCtrls, menu hook | 71 | 4 | 2 | 3 |
| Forms, SetWindowState | 63 | 2 | 1 | 1 |
| **Total** | **2 360** | **40** | **17** | **64** |

Each variant ran three times on the same six carriers. A fresh process was spawned per family and variant in alternating order. The timer starts before verifying the receipt, compile context, and saved files, and stops after the family's final strict verdict. Interpreter startup, independent comparison against the reference report, and negative controls are excluded from the total.

| Order | Median sum across six families |
| --- | ---: |
| Previous stages, opening and verifying the carrier at each stage | 44.70 s |
| Same stages and trials in one process, opening each carrier once | 15.05 s |
| Bindings verified before the first trial, opening each carrier once | 14.60 s |

The difference between the endpoints was 30.10 s. On a shared carrier, the median difference was 0.44 s, and in one of three runs the prepared first trial took longer. The prior order was reconstructed from stage logs: each replay sees only the bindings available at that stage. Today's independent rules were used for verification. Historical time spent discovering rules manually and getting compilation working is excluded. This benchmark measures repeatability on known binding types; savings on an unexplored family require separate measurement.

In every positive case, the full strict result—including CFG, address fields, and replay—matched the frozen proof. Ledger ranges were checked separately. For each newly verified binding across all its consumers, a strict run with the native address shifted by `+4` was executed, verifying rejection specifically on the altered pair. [Per-run timings and all bindings](results.json)

## Usage

Run the command from the producer's Python environment:

```powershell
& ./.local/recovery-venv/Scripts/python.exe tools/recovery.py prepare-bindings --forecast decomp/experiments/batch-storage-selection-20261119/forecast.json --carrier .local/storage-selection/dependencies --receipt d81fe5b9caa57e3bc6810d6587b47d74262d5aa1963478626406fab5dc02604d --rank 3 --verify
```

Without `--verify`, the command prints a preliminary plan. For each address, `consumers` lists all dependent bodies, `alone` lists bodies for which this binding alone suffices in the initial state, and `with_other_witnesses` lists bodies it helps when combined with the remaining confirmed pairs. The latter sets may overlap; `ready` counts each body once. Ambiguous addresses, competing owners, or a changed receipt produce no positive forecast. This probe is read-only with zero source credit. If any body fails under `--verify`, the command prints verdicts and exits with code 2.

In a new verifier, call `prepare_first_trial` on already verified DLL/MAP files and pass the union of initial and freshly confirmed pairs to the standard strict check. Fresh compilation of a new batch and separate installation requirements still apply. Matching is strictly bound to a specific carrier; another DLL/MAP requires its own verification. To reproduce the comparison on these saved files, run `compare.py --out PATH`.

## Build Timers

In the full EXE profile of commit `837b45ad`, 119.62 s out of 197.88 s were unattributed. The updated standard profiler measures exact spans for working-directory setup, builder context, project and file inventory, compiler inputs, layer-carrier preparation, MAP parsing, and symbol lookup. Overlapping spans are counted once. Artifact events take precedence over nested timers, followed by timer readings and stack samples.

A standalone test on a real saved MAP parsed 44 files and resolved three symbols. Nested timers, overlaps, result and exception preservation, and restoration of original functions were also verified. These checks are sufficient to validate the tool; the share of the new phases across the full EXE will be measured at the next permitted checkpoint. [Local timer probe result](timer-probe.json)
