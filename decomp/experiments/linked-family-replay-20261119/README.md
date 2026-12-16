# Selecting One or Two Families on the VCL142 Archive

The starting queue is frozen at `837b45ad` with 40 families and 49 unique bodies, 38 of which later entered the ledger at `989ac528`. All modes share one authenticated DLL/MAP producer. The strict verifier checks Pascal, boundaries, CFG, relocations, and native byte replay; a separate step compares owner and full proof against the archive. Ledger gain in this experiment is zero. [Comparison design](design.json) · [Initial forecast](../heldout-carriers-20261119/prediction.json)

## Which Dependencies Closed

| Verified case | Bodies | Bytes | Decisive check |
| --- | ---: | ---: | --- |
| Controls dock registry | 2 | 438 | Same address in `nil` check, constructor result store, and `TList.IndexOf` receiver load. Dropping the separate `QualifyingSites` binding re-triggers failure on `GetDockSiteAtPos`. |
| Object lookup by HWND | 2 | 311 | `RegisterWindowMessageA` result stored to slot; `ObjectFromHWnd` passes it to `SendMessageA`, and `DefaultHandler` compares the same message. |
| Two dialog hooks | 2 | 234 | `Self` stored by `TaskModalDialog` identifies the receiver in both handlers. Substituting another known 32-bit variable (`Dialogs.HelpMsg`) is rejected in both cases. |
| Menu hook use and release | 2 | 198 | Install return value, release argument, and post-release clear converge; state slots are also proven for `ReleaseToolMenuHooks`. |
| Window lookup via callback | 2 | 155 | `EnumThreadWindows` argument, callback result writes, and `FindTopMostWindow` reads are verified. |
| Large menu handler | 1 | 724 | 26 address pairs verified, including three retained calls. The legacy planner left 11 open pairs. |

For the large handler, sequential re-verification added one independently obtained witness for the reported operand after each rejection: 11 rejections were followed by the 12th passing trial. Preparing all bindings upfront produced the same full proof in one trial—a comparison of two archive-replay strategies, not a measurement of the historical author's iteration count. [All operands, rejections, and negative controls](diagnostics.json)

Seven families named in the task guided development; the remaining 33 were evaluated separately. Some historical checks were procedure-specific. To test generality, only prior bindings and the rule "`nil` → constructor → store to same slot" were kept: the same code confirmed `Controls.RegisterDockSite` and both 32-byte `Graphics` accessors, while a neighboring address failed on all three. [Transfer control without Graphics-specific rules](transfer-results.json)

## How the Next Batch Is Selected

Ranking prioritizes bytes whose evidence is already complete, then the maximum bytes unlocked by a single remaining binding (breaking ties by previous rank). In two-family mode, a second family is chosen by the same ranking if it shares a historically unresolved data-access operand: 6 of 780 pairs qualify, all in `ComCtrls`. Each family is processed once per full-queue pass.

In ranking benchmarks, shared queue pre-checking is inside the timer. A proven pair is reused only on the same images and only for bodies that request it. Control modes compare historical order, size sorting, and the proposed ranking under identical pre-checking; an extra control splits chosen pairs into single decisions while preserving function order.

In detailed tests of each of the six links, both modes receive identical families in identical order, including one carrier setup per pair. Single mode runs the planner per family sequentially; paired mode invokes it on both together. One function may appear across multiple independent pair tests; full-queue and per-pair comparisons have different denominators.

## Results on the 49-Body Queue

Medians across three alternating passes. The timer starts before opening the forecast and carrier; time-to-acceptance uses the same origin, and throughput uses full pass duration. Tampering controls and archive proof comparisons are timed separately.

| Mode | Trials | Bodies / bytes | To first / last match, s | Full pass, s | Archive bytes/h |
| --- | ---: | ---: | ---: | ---: | ---: |
| Legacy rules, old order | 49 | 4 / 315 | 3.33 / 5.30 | 6.44 | 176 091 |
| Extended rules locally per family, old order | 49 | 25 / 2 881 | 2.75 / 6.43 | 6.46 | 1 606 219 |
| Shared evidence + ranking, one at a time | 49 | 27 / 2 910 | 4.96 / 5.81 | 6.38 | 1 641 152 |
| Shared evidence + ranking, up to two linked | 49 | 27 / 2 910 | 4.88 / 5.73 | 6.31 | 1 661 380 |
| One at a time, in exact paired-mode order | 49 | 27 / 2 910 | 4.92 / 5.76 | 6.34 | 1 651 519 |
| Strict trial only when "ready", one at a time | 27 | 27 / 2 910 | 5.06 / 5.91 | 5.91 | 1 771 243 |
| Strict trial only when "ready", up to two | 27 | 27 / 2 910 | 5.14 / 6.01 | 6.01 | 1 742 734 |

Shared preparation gave the second `Forms` family a proven `WakeMainThread` address, adding `HookSynchronizeWakeup` and `UnhookSynchronizeWakeup` (29 bytes). All 27 full proofs matched history: 12/12 on the seven dev families and 15/37 on the rest (26 of which were later accepted), with zero false "ready" flags across the entire queue. All 44 binding-tamper controls on passing bodies plus removing `QualifyingSites` failed as expected. [Summary and non-dev metrics](summary.json) · [Per-body timers](samples.json) · [Selective ready-only runs](selective.json)

| Order under shared preparation | First 3 families | First 5 | First 10 |
| --- | ---: | ---: | ---: |
| Historical | 479 bytes | 557 bytes | 854 bytes |
| By candidate size | 1 162 bytes | 1 162 bytes | 1 965 bytes |
| By ready bytes and last binding, single | 1 473 bytes | 1 965 bytes | 2 536 bytes |
| Same ranking, up to two linked | 1 420 bytes | 1 965 bytes | 2 536 bytes |

Counted by **decisions**, paired mode yielded 1,731 / 2,195 / 2,648 bytes in 3 / 5 / 10 decisions (forming 2 pairs and 36 single decisions across the queue). Within a 6-second budget, both ranked modes hit median 2,910 bytes versus 2,301 for size sorting and 854 for historical order with shared prep. First acceptance occurred later with shared prep than with per-family local prep; repeat variance is comparable to the speed gap between single and paired modes.

## Gain from Two Truly Linked Families

Each of the six links ran three times across three modes sharing one carrier per scenario. The 3,984-byte total includes bodies shared across overlapping scenarios; throughput divides by the 6-scenario time sum, while first/last match times are per-pair medians. [All 54 runs and full proof hashes](related-results.json)

| Mode | Trials across 6 scenarios | First / last match in pair, s | Total, s | Archive bytes/h |
| --- | ---: | ---: | ---: | ---: |
| Legacy trial, then targeted repeat with new evidence | 26 | 2.92 / 3.41 | 20.32 | 705 872 |
| New evidence, families one by one | 14 | 2.78 / 3.09 | 18.29 | 784 270 |
| New evidence, two families together | 14 | 2.99 / 3.02 | 18.26 | 785 387 |

Pre-trial evidence preparation eliminated 12 of 26 trials with identical proofs. Pairing added ~0.14% throughput across these six comparisons; the largest local gain was joint analysis of `InitToolMenuHooks` and `ToolMenuGetMsgHook` (ranks 26 and 39, `3.20 → 2.94 s`), while sequential execution beat pairing on pairs 10/39 and 24/29. In archive selection, it is reasonable to start with the most ready family and attach a second when a shared dependency is proven.

Across the entire held-out set, 11 of 38 later-accepted bodies (883 bytes) remained, led by `Dialogs.TFindDialog.MessageHook` (222 bytes) and `Controls.TControl.BeginDrag` (194 bytes). New-source acceptance and full EXE builds were excluded from these timings.

## Reproduction

From the repository root using Python in `.local/recovery-venv` (requires the initial forecast, saved carrier `.local/paired19/12`, and archive Git objects):

```powershell
$py = '.local/recovery-venv/Scripts/python.exe'
$exp = 'decomp/experiments/linked-family-replay-20261119'
& $py "$exp/transfer.py"
& $py "$exp/replay.py" diagnostics "$exp/diagnostics.json"
& $py "$exp/benchmark.py"
& $py "$exp/benchmark.py" --selective
& $py "$exp/related.py"
```

Standard `tools/recovery.py prepare-bindings` supports `--family-evidence`, reporting ready bytes and single-missing-binding consumers under `family_priority`; adding `--verify` runs strict verification of selected bodies on the saved carrier.
