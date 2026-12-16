# Finding Delphi Globals from Archived Refusals

`tools/recovery_storage.py` takes a function name from a VCL142 refusal or an explicit address pair. It checks hashes of the compiler receipt, DLL, MAP, and source, locates the declaration in the `implementation` section, decodes accesses to the native cell, and searches for a separate named function writing to it. The report lists source file and line, type, Delphi revision, reader/writer instructions, access width, and value provenance where determinable.

From the project root on the saved `Controls` build:

```powershell
& ./.local/recovery-venv/Scripts/python.exe tools/recovery_storage.py --carrier .local/paired19/12 --receipt-sha256 853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458 --symbol Controls.DoDragOver
```

The command locates `Controls.DragObject`, its `TDragObject` declaration at line 2033, and the write in `DragInit`. For the window atom it reports the `AX` write after `GlobalAddAtomA`, for `HintHook` the `SetWindowsHookExA` result, and for DPI the `GetDeviceCaps` result. A qualified write from another unit is allowed when its source matches exactly. Duplicate MAP names, conflicting address pairs, or lack of a separate writer leave the binding open. Source assignment lists tie to function and variable; multiple assignments require extra checks to pinpoint one line.

## Comparison on the Same Functions

Across 13 original `Controls` refusals, the right name previously appeared anywhere in the list 4 times and in top-3 3 times. The new query ranked it first in **13/13**. A separate check on `DragTo`—where old search emitted no address probe—also returned the right name. Every cell in this set had an unambiguous MAP name, so MAP-address lookup alone yields #1 in every case.

| Archive | Functions / distinct cells | Correct #1 name | Separate writer found and strict replay passed |
| --- | ---: | ---: | ---: |
| `Controls`, baseline comparison | 13 / 4 | 13 | 12 |
| `Controls.DragTo`, separate case of same `ActiveDrag` cell | 1 / 1 | 1 | 1 |
| `Forms` | 3 / 1 | 3 | 3 |
| `Graphics` | 3 / 1 | 3 | 2 |

In total, 20 functions access six distinct globals. `SetCaptureControl` and `InitScreenLogPixels` turned out to be the sole found writers to their own cells; both have MAP names and readers, and remain marked `unresolved` in live output. For the remaining 18 functions, verification accepted the binding on attempt 1, while shifting the native address to the neighboring word at `+4` produced 18 refusals with zero recompiles. Other bindings and typed constants in this strict control come from each body's accepted proof, isolating verification of one address pair.

| On the 13 original `Controls` functions | Strict attempts | Successes | To first success, median | All 13, median |
| --- | ---: | ---: | ---: | ---: |
| Legacy list, top three names | 8 | 3 | 1.353 s | 1.359 s |
| Single name by MAP address | 13 | 13 | 1.457 s | 1.484 s |
| MAP plus separate writer | 12 | 12 | 1.350 s | 1.411 s |

Each variant ran three times in alternating order, including the same archive open/index step in all timers. Legacy hint lists and scoring proofs were preloaded. Names without an unambiguous MAP address never ran the strict verifier. The new method had zero failed attempts vs. five legacy failures and yielded more successes. Time to first success is dominated by archive setup; this test does not establish speedup on new source recovery. [Raw timings](benchmark.json)

## Reproduction and Limits

1. Run `predict.py predictions.json` from the experiment directory. It opens the VCL142 refusal archive, pinned native EXE/index/IDR, and saved carrier, writing predictions before reading ground truth. The DLL/MAP archive postdates the historical `Forms` and `Graphics` attempts, making comparison retrospective.
2. Run `score.py predictions.json scores.json`. It opens accepted proofs and verifies names, full bodies, CFGs, address patches, and byte-exact replay. The score file records the prediction file's hash. [Predictions](predictions.json) · [Scores](scores.json)
3. `benchmark.py` repeats timing comparisons. `test_storage.py` tests local shadowing, initialized globals, overloads, receipt tampering, MAP name conflicts, pair tampering, and the sole-writer case. Run long jobs under a service claim.

Recognition is limited to declarations in supported Delphi 7 source format and `HIGHLOW` fields in indexed ranges; unrecognized and indirect accesses remain open. Values and conditions are static. Reports cite the immediate conditional branch where linked to a jump, and caller counts come from the index. Game launch, accepting new bodies, and transferring data ownership are outside this experiment.
