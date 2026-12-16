# Re-Verifying Forms and Graphics After an Unrelated Edit

Six previously accepted VCL142 bodies—three in `Forms` and three in `Graphics`, totaling 504 bytes—were tested. Across five paired comparisons against the standard fresh run, re-verifying from a saved receipt finished faster every time. Median end-to-end command time dropped by 0.70 s (12.4%). Installing or crediting new sources is outside the scope of this experiment. [Pairs against the standard build](ordinary-runner.json)

| Series | Pairs | Fresh compile and verify | Repeat via receipt | Delphi runs per repeat |
| --- | ---: | ---: | ---: | ---: |
| Existing `shared-batch-proof` command | 5 | 5.628 s | 4.928 s | 0 |
| Same profile with Delphi dependency logging | 6 | 6.048 s | 4.583 s | 0 |

Wall time was measured externally until command exit. Each pair includes Python startup, reading inputs, and verifying results, with variants alternated. Before the six-pair series, preparing the isolated directory took 0.823 s, and the initial build issuing the receipt took 6.541 s. Factor these one-time costs in when deciding whether to build a receipt for a single check. [All timings, six proof hashes, and rejection reasons](results.json)

## What Delphi Selected

A fresh `DCC32` run with `-B --depends` recorded 18 emitted DCUs, 47 library DCUs, two INCs, and the DPR in `VCLProbe142.d`. In an empty working directory, `Forms.dcu` appeared alongside `vcl/Forms.pas`, and `Graphics.dcu` alongside `graphics/Graphics.pas`. Library units selected included `System`, `SysInit`, and `Windows`. Path and SHA-256 were captured for every entry, plus the emitted DCU hash for each compiled PAS. Search-path order is pinned in the `DCC32` arguments. [Compiler-order list and flags](selection.json)

The archive's original DPR does not include text INCs. Only the working copy adds two directives from two separate directories, the first defining a symbol tested by the second. `RES` resources are verified by hashing the full input set. Fresh compilation reproduced all six original proofs in full, including CFG, boundaries, bindings, relocations, and replay output. [Original family check](../shared-batch-proof-20261118/README.md)

## What Permits Repeat Verification

The producer issues a receipt SHA-256 only after fresh compilation and strict verification. Re-verification requires that trusted hash and the same local directory. It re-reads all inputs and checks the environment, settings, verifier code, reference image, project, ledger, and stored outputs. Full proof lines are compared against frozen results, and ownership of every range is re-checked.

Two commits in a separate local Git repository differed only in `notes.md`. After the second commit, fresh and repeat runs returned the same six proofs. A child-process counter monitored every `DCC32` launch. Individual byte-level tampering tests preserved file size and mtime, covering both target PAS files, a library DCU, INC, RES, DLL, MAP, emitted `Graphics.dcu`, stored proofs, and the receipt itself. In the eleventh control, an exact copy of `Windows.dcu` was placed earlier in the search path. All eleven repeats failed before invoking the compiler; restoring the original files allowed repeat verification to pass again. [Protocol](results.json)

## Reproduction

From the project root in a configured recovery environment, prepare a receipt and use the producer's hash for subsequent repeats in the same directory:

```powershell
$py = (Resolve-Path .local/recovery-venv/Scripts/python.exe).Path
$project = '.local/forms-graphics-receipt'
& $py tools/recovery.py vcl-receipt init $project
$producer = & $py tools/recovery.py vcl-receipt produce $project | ConvertFrom-Json
& $py tools/recovery.py vcl-receipt repeat $project --receipt $producer.receipt_sha256
```

To reproduce the benchmark series, use an active resource claim. The first command runs the unrelated-edit and tampering controls; the second compares against the standard fresh runner. Both write measurements into the experiment directory.

```powershell
$exp = 'decomp/experiments/forms-graphics-receipt-20261119'
& $py tools/recovery.py run --claim CLAIM_UUID -- $py "$exp/measure.py"
& $py tools/recovery.py run --claim CLAIM_UUID -- $py "$exp/compare_runner.py"
```
