# Streaming Delphi Search and Batch Acceptance

The scanner emits candidates while traversing saved DLL/MAP builds. Acceptance still requires fresh compilation from source and batch-specific verification. The replay summary is stored in [evidence.json](evidence.json).

On the historical slice, all variants returned the same queue of **22 functions covering 5,747 unique bytes**. Two workers found the first ready body in 8.42 s. Out of 10,260 signature queries, only 1,256 EXE-section searches were needed.

| Variant on the same 39 builds | First ready body, s | Full search, s |
|---|---:|---:|
| Sequential control, separate search per signature | 34.92 | 119.39 |
| Streaming pipeline, 1 worker | 12.92 | 87.48 |
| Streaming pipeline, 2 workers | 8.42 | 49.41 |
| Streaming pipeline, 4 workers | 8.95 | 35.45 |
| Rerun with refusal cache, 2 workers | 8.67 | 13.56 |

The rerun skipped 3,750 refusal entries. With import verification enabled, strict selection passed four additional historical functions totaling 1,616 bytes. On the largest, `Grids.TCustomGrid.MouseDown` (972 bytes), the final binding was closed by `user32.dll!SetTimer`; the other three used `PostMessageA`, `DeleteObject`, and `LoadCursorA`. These functions were already accepted in the project. Batch acceptance independently reproduced two other archived functions (490 bytes) in a single pack, ledger, and preflight cycle.

On the current local baseline, the same 39 builds with a 48-byte minimum yielded **0 new ready functions**. As a reproducibility control, one DLL was rebuilt from scratch: executable sections matched; the MAP changed its temporary filename and 24 bytes outside executable sections changed in the DLL. All 31 verification entries for that build—including proofs and 140 ready bytes on the historical slice—matched once the physical build ID was excluded.

## Searching the Current Tree

From the root of a configured clone, save standard `sync` output. In the example, `$claim` holds an active coordination claim ID and `$carriers` points to prepared Delphi builds (repeat `--carrier-root` for multiple directories). Use distinct output filenames for concurrent runs.

~~~powershell
$py = ".local/recovery310/Scripts/python.exe"
& $py tools/recovery.py sync > .local/scan-sync.json
& $py tools/recovery.py run --claim $claim -- $py tools/recovery.py scan --carrier-root $carriers --coordination .local/scan-sync.json --out .local/scan.json --live-queue .local/ready.json --workers 2
~~~

Broad search defaults to bodies ≥64 bytes. `--min-size` sets the lower bound, `--unit` filters units, and `--named-only` restricts to named matching. Within each root, the scanner locates MAP and adjacent DLL files in the original build layout, comparing source copies against the manifest layer and editable project files. Distinct compilations of a unit may have different addresses.

### Reading the Queue

- **ready** lists individual VAs that passed source-line MAP verification, ownership, CFG, operand checks, and byte-exact replay on a saved build. `ready_unique_bytes` computes the interval union. Entries appear in `--live-queue` as soon as the first qualifying DLL/MAP finishes. The final queue is deterministic regardless of worker completion order.
- **last_dependency** shows which address mapping would close a body's sole remaining dependency; the checker runs a speculative replay with that hypothesis. `unique_bytes` counts available bytes once after subtracting ready intervals. `alternatives` lists other builds yielding the same consumer set for the same native target. Opportunities across rows may overlap.
- **deferred** in `results` records refusal reasons. For instance, a signature match in anonymous code locates a site in the EXE while exact ownership or full bounds still need separate proof. Non-standard profiles and off-index ownership are handled by family-specific experiments.

Excluded prior to selection are all local installed layer intervals, accepted intervals in local and synced remote ledgers, claimed snapshot intervals, and hash-verified code/data ranges of the C zlib and JPEG cores. Filtering is address-based: e.g., `ZLib.deflateInit_` falls inside the C core while `ZLib.Finalization` starts on the first byte after it.

The source-layer and MAP file list is built once. Identical EXE-section search fragments share one hit list, while each consumer checks its own mask. Discovering the next DLL and running strict checks on earlier ones execute concurrently. Standard bodies, Delphi `finally` frames, jump tables, and several exception-frame variants are verified by existing linkers. External API references can be witnessed via both import tables, relocations, and unique executable thunks across both PEs; `operand_witnesses` stores DLL name, API name, and both addresses.

The refusal cache keys on DLL, MAP, sources, profile, game image, native index, IDR map, checker code, and library versions. When occupancy changes, candidates are re-selected; refusals whose checked range keeps the same occupancy are retained. Completely failed unchanged builds are skipped wholesale, while positive results are always re-checked. `--retry` forces re-verification. The scanner reports processed build counts and, on longer runs, estimated remaining time.

## Batch Acceptance

Select prepared experiments on a shared base, each providing `verify.py --install` and standard fresh verification. Acquire ownership VA claims before new VA work. `$workspace` points to a new isolated clone directory; pass each extra prepared source directory via `--input`. To verify alignment with a scanner queue, pass `--queue` with the final or live queue file.

~~~powershell
& $py tools/recovery.py run --claim $claim -- $py tools/recovery.py accept-batches --workspace $workspace --base HEAD --batch $experimentA --batch $experimentB --input $sourcesA --input $sourcesB
~~~

The command builds and installs each experiment in order, runs pack, ledger, and preflight once, then repeats fresh checks for both experiments and verifies added VAs. On success, the verified local commit and receipt `.local/group-accept.json` live in the isolated clone. Re-running with identical inputs validates the receipt and returns the same commit; on failure, intermediate state is preserved for inspection.

To apply into the original clone, add `--apply` and a separate `--claim` for each ownership VA claim after `accept-batches`. This verifies the base and coverage of all added intervals, then performs a local fast-forward. Shared checkpoint and publication follow the normal integrator protocol.

## Reproducing Measurements

[evidence.json](evidence.json) holds the 39 build recipes, DLL/MAP hashes, time to first result and completion, occupancy-change control, and queue comparisons. [selection.json](selection.json) reproduces the remote revision and occupied intervals used; live work requires a fresh `sync`.

~~~powershell
$exp = "decomp/experiments/recovery-stream-pipeline-20261121"
& $py tools/recovery.py run --claim $claim -- $py "$exp/rebuild_carriers.py" --out .local/rebuilt-carriers --workers 2
& $py tools/recovery.py run --claim $claim -- $py "$exp/benchmark.py" --carrier-root .local/rebuilt-carriers --coordination "$exp/selection.json" --out .local/scan-comparison --replay-selection ec95ea6aeca63ee280937a5ef5ab15fe1f57ec5e
~~~

The sequential control gathers all DLL candidates first, searches every signature afresh, and checks candidates sequentially. The 1-, 2-, and 4-worker runs use identical sources and strict checks, comparing hashes of full proof records and queues. Timings reflect single runs per variant on this machine. The historical revision defines occupancy at selection time, while sources and DLLs come from a later saved tree; agreement with later-accepted bodies is checked separately by VA, size, and native-byte SHA-256.

To reproduce the batch example, choose base `ec8bf3aa`, experiments `delphi-toolbar-button-index-20261121` and `delphi-thread-entry-20261121` in that order, and source directories `pascal-vcl-toolbar-button-index` and `pascal-rtl-thread-entry` under `decomp/experiments` and `decomp/recovered`. The audit compares the source/layer tree, both experiments, and ledger against historical commit `fb07bf90`. Run `audit.py --help` to see inputs for saving a compact report.
