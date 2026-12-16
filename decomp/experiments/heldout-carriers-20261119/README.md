# Archive Evaluation of Bindings, MAP Index, and Delphi Dependencies

## First Trial

A queue snapshot at `837b45ad` yielded 40 families and 49 unique VCL142 candidates, respecting ledger and claims at decision time. The forecast was recorded by a separate command, and bindings were prepared from source operands and a verified older carrier. After both strict-trial variants ran, the script inspected the ledger at `989ac528`: 38 of the 556 subsequently accepted bodies were present in this queue, while the remaining 11 queue candidates failed both trials. [Forecast snapshot](prediction.json) · [Verdicts and failure reasons](heldout.json)

| Metric | Standard first trial | Pre-trial binding preparation |
| --- | ---: | ---: |
| Accepted on first trial in held-out sample | 0/38 | 4/38 |
| First-trial bytes | 0 | 315 |
| Strict trials across whole queue (incl. targeted repeat for standard mode) | 53 | 49 |
| Trials per queue candidate | 1.08 | 1.00 |
| Median time to last of four matches | 5.52 s | 5.32 s |
| Median time for entire queue | 6.73 s | 6.40 s |

All four "ready" predictions held up, each matching its full serialized proof including CFG and relocation patches. The other 34 held-out bodies stopped at `unresolved_address_identity`; their historical completion time is excluded from these medians. Each paired measurement ran in separate processes against the same prebuilt DLL/MAP. In comparative mode, after initial rejections, the same planner chose targeted repeats—measuring the cost of both archive replay strategies. [Three paired runs](attempt-results.json)

The next candidate rule targets `Controls.DockSiteList`, the first unproven address `0x009000B4` shared by two consumers totaling 438 bytes. The later archive holds an independent chain from list creation to access via `TList.IndexOf`; for `GetDockSiteAtPos`, `QualifyingSites` must be checked separately. These facts were inspected only after grading the forecast. [Archive of the accepted pair](../controls-dock-sites-20261119/README.md)

## MAP Index

In the `5a3c6713` build log, all 84 VCL142 layers share one compilation key. Entry authenticity and DLL/MAP bytes were verified through the Store. Across all 1,193 rows, both strategies resolved the exact address from the pinned link proof. Over three repeats, median index-building and symbol-resolution time dropped from 11.203 s to 0.194 s. The reuse path hashes both artifacts (SHA-256) per layer; modifying either artifact independently caused a cache miss. [Key, hashes, address control, and timings](map-results.json)

Only the phase after fetching artifacts and loading the PE was timed. The experiment holds one index per chosen carrier for the duration of a run; when integrating on the shared tree, reserve a dedicated cache slot so intervening carriers do not evict it. The standard builder and its acceptance policy are unchanged.

## Cross-Commit Reuse

An isolated directory for `CoverageMath` was assembled from historical Git blobs containing only two sources, pinned `DCC32` with `RLINK32`, and two library DCUs. The key covers the entire prepared directory, search order, flags, environment, Python runtime, verifier code, layer, ledger, and native image. Delphi 7 with `-B --depends` emitted `Pilot.d` listing `CoverageMath.dcu` (compiled from the single PAS) plus library `SysInit.dcu` and `System.dcu`, visible in compiler output. [Input inventory and results](unit-results.json)

At `aed3fbb9`, fresh compilation and strict replay verified 13 bodies (1,232 bytes). At `5a3c6713`, an unrelated file changed. Given the pinned receipt hash from the first run, the consumer verified the key and both artifacts and returned the exact same 13 proofs without compiling; an independent fresh build on the second commit confirmed the result. All 10 negative controls failed: tampering with the PAS, each library DCU, a higher-priority shadowed file, a directive, search path, saved proof, verifier code in the key, DLL, and MAP. The receipt hash is passed from a trusted producer within the experiment.

Timing on the second tree showed 1.085 s to reconstruct and verify inputs, 0.00022 s for key lookup and artifact verification, versus 0.887 s for a fresh compile and verification of all bodies. One-shot environment validation costs more than a fresh run for this tiny carrier; multi-carrier sessions require a separate benchmark sharing one environment inventory. Retrospective misses on the older 711-body archive still require their own evidence.

## Reproduction

From the repository root, use the recovery Python environment and a standard guarded run for long measurements. Paths after script names are relative to the working directory. MAP replay needs the saved log and authenticated cache of the corresponding full run; the first-trial test needs producer `.local/paired19/12` with the receipt pinned in the script.

```powershell
$exp = 'decomp/experiments/heldout-carriers-20261119'
$py = '.local/recovery-venv/Scripts/python.exe'
& $py "$exp/holdout.py" predict "$exp/prediction.json"
& $py "$exp/holdout.py" grade "$exp/prediction.json" --results "$exp/heldout.json"
& $py "$exp/attempts.py"
& $py "$exp/map_reuse.py" .local/p123/validation-c698da5d-be70-46f2-b9fc-38ec3bd40052/.local/baseline95/artifact-timings.json .local/cache310 "$exp/map-results.json"
& $py "$exp/unit_receipt.py"
```
