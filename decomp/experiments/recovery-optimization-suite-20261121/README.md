# Accelerating Recovery of Short Delphi Functions

Three previously anonymous four-byte functions were accepted in a local clone. Before this experiment, the standard scanner tested 1,095 variants and yielded zero ready bodies. Independent verification of virtual slots linked three native addresses to editable sources. Installation passed standard preflight. Full EXE, source-edit, and runtime checks for this state await a separate checkpoint. [Pascal/MAP/CFG proofs](proof.json) · [Ledger check](acceptance.json).

| Function | VA | Machine code | Established operation |
|---|---|---|---|
| Classes.TCollection.BeginUpdate | 00425D24 | FF 40 0C C3 | Increment FUpdateCount, 32-bit, Self+12 |
| Classes.TStringList.GetCapacity | 004278D4 | 8B 40 18 C3 | Return FCapacity, 32-bit, Self+24 |
| Graphics.TGraphic.GetTransparent | 0043440C | 8A 40 21 C3 | Return FTransparent in AL, 8-bit, Self+33 |

In all three cases IDR gave only a `sub_…` name, so named selection starting at one byte skipped them. Anonymous search previously required at least 64 bytes and an 8-byte stable signature. Now the source method is selected by a unique fresh MAP entry, class owner, ancestor chain, instance size, and virtual slot index. Slot targets are read from both PEs with relocation checks, followed by Pascal line verification, field width, ownership bounds, full CFG, and replay. For example, the `GetCapacity` byte sequence occurs 28 times across executable sections and 15 times at function starts; matching four bytes alone never selects an owner.

## Measured Timing

On the same remainder, the median of two cold passes was **25.11 / 19.18 / 18.28 s** for 1 / 2 / 4 processes. This series includes loading a fixed historical revision. The standard scanner with two processes completed the same selection in 18.84 s. A full cached rerun took **8.17 s**, reusing all 1,419 refusals. After changing one witness, 194 variants were re-checked and 1,225 came from cache in 10.61 s.

End-to-end cold replay on four processes took **59.44 s** to emit the ready batch of three bodies: 19.00 s initial scan, 14.83 s plan construction, 17.73 s bound verification, and 7.88 s fresh compilations and proofs. Measured throughput on this batch is 726.8 bytes/h. Extrapolating to the entire EXE from three functions is unwarranted.

On the historical named control, both implementations found the same `GetParentComponent` (4 bytes). The old pass took 14.70 s total and 9.22 s to first result; the new pass took 19.70 s and 10.13 s respectively. When a name is already known, extra checks have measurable overhead.

## What Was Verified Across All 30 Items

| # | Change | Verification and applicability boundary |
|---:|---|---|
| 1 | One-byte threshold for a unique name pair | Repeated earlier control on old state; found 4-byte `GetParentComponent`. |
| 2 | Callee queue from proven parents | 2,560 free addresses have direct calls from already-accepted functions. Selection re-verifies `E8` bytes and target address. |
| 3 | Pre-decode filtering reasons | Each build records method count, skip reasons, selected methods, and candidates; returned results and accepted bodies are counted separately. |
| 4 | Length-bucketed queues | Ranges 1–7, 8–15, 16–47, 48+ contain 988, 546, 2,186, and 4,560 addresses respectively. Completeness and disjointness verified. |
| 5 | Anonymous 1–7-byte bodies by call or virtual slot | 110 direct-call witnesses, 2,545 VMT witnesses across builds and subclasses. Produced 324 extra results across 45 addresses; strict fresh stage confirmed three functions. |
| 6 | Two adjacent gaps around new installations | On the previous three-range gain, recomputed six gaps with two free targets; re-checked after installing the three new methods. |
| 7 | Frequency of short sequences | Measured 35 sequences with real DLL producers. `C3` occurred 60,147 times in sections and 184 times at known function starts. |
| 8 | Reusing identical bodies across DLLs | Cache shares only position-independent short leaves without relocations; all `(name, source hash)` pairs are retained. 18 signatures have multiple source variants. |
| 9 | Separate flags for address, name, observed ABI, strict proof, and installation | Plan stores each flag independently. Installed manifest includes historical layers without ledger credit. ABI observation does not assign a Pascal type. |
| 10 | Sorting unresolved bindings by consumers and bytes | Top shared dependency affects two bodies totaling 298 owned bytes; a single body may still have other blockers. |
| 11 | Inferring a global variable from multiple references | In `Variants`, two uses of a single 32-bit counter matched. Substituting `0041A858 → 008FFCDC` shifted the old refusal to call `00417A64 → 00420520`. |
| 12 | Joint `initialization`/`finalization` check | Native pair at index 32, DLL pair at index 8. Checked both tables, prologue details, relocations, and writable section; mutating finalizer to `VA+1` was rejected. |
| 13 | VMT check before expensive comparison | Rejected 20 `TSynEditMarkList.Destroy` variants from old log: DLL class size 16 vs. EXE 32, differing ancestors and slot `-4` targets. |
| 14 | Reading and writing a single field | Out of 2,431 hypotheses, verified `TMultiCaster.FDispatching` in both images: `BeginDispatch` increments it, `EndDispatch` reads and decrements it. Proved `Self+60`, width 4, and shared layout; width 2 rejected. |
| 15 | Bidirectional graph search | 4,142 free functions call already-accepted children. Reverse search preserves link to the specific participant; parent confirmation requires independent proof. |
| 16 | Parent-frame capture in nested function | On `Increment`, confirmed reads through `[EBP+8]`, offsets `-256`, `-764`, `-768`, and index strides 4 and 8. Fresh check rejected same-named neighbor. |
| 17 | MAP lines and lexical context | For short bound variants, source is checked before full graph. Empty/constant stubs and missing matching declarations pruned 300 variants; ambiguities preserve declarations and lines. |
| 18 | Typed DPR and empty control build | Generator reproduced both original DPRs. Fresh compile retained 2 `VarIsArray` overloads vs. 0 in control. Both builds contain 2 `Increment` symbols, so symbol visibility alone is insufficient. |
| 19 | First failing CFG instruction | Records side, VA, instruction, and nearby already-decoded instructions. Gathered on old refusals and repeated on current selection. |
| 20 | Dedicated check for constructors with SEH | 134 of 149 variants recognized full specialized graphs on both sides. Mutating runtime allocation or FS restore prefix is rejected. This is a constructor-shape diagnostic. |
| 21 | Jump tables | 31 variants routed to table verification; 27 produced bounded tables on both sides. Control corrupts one target and checks rejection when leaving owner bounds. |
| 22 | First block and boundary mismatch | For compared bodies, records first differing block, last `ret`, actual end, and bytes to next boundary. Identified a `JE`/`JNE` pair in `TRegistry.CloseKey`. |
| 23 | Build selection via exact neighbors | Computed producer priorities for 109 units by matching already-accepted neighbors. In `Classes`, best build had 59 matches. Priority governs check order. |
| 24 | Cache of parsed MAP, PE, relocations, CFG, and refusals | Single-unit edit recorded PE/MAP and graph cache hits. Changing inputs changes the key; corrupting saved PE/MAP index causes rejection. |
| 25 | Selective refusal replay | Control alters only the `controls` witness key; affected variants re-ran while remaining results came from cache. Ready-body set matched. |
| 26 | Stage timings | Measures scan time, aggregate worker runtime, and idle slot wait time. The latter does not measure host CPU load. |
| 27 | 1, 2, 4 process comparison | Two cold runs per mode. Measured choice can be passed via `--scaling`; explicit `--workers` overrides recommendation. |
| 28 | Value- and cost-aware dispatch | Previously productive builds run first, then best neighbor matches and longest builds. Free workers take the next build; candidates inside are ordered by graph queue. |
| 29 | Single fresh compilation per identical recipe | One build confirmed `WrapSizeHorz` and `GetParentComponent` (160+4 bytes) with separate MAP/CFG/replay. The three new functions required two distinct builds. |
| 30 | Comparison on fixed remainder and historical control | Measured scan time, time to first ready function, bytes/h, and cross-mode output match. 20 old false matches rejected. General false-positive rate on an unknown EXE is not derived from these controls. |

[Per-run timings](timings.json) · [Controls and per-direction metrics](witnesses.json) · [Ledger gain](acceptance.json). Scan-stage timing excludes plan setup and fresh compilation. On the remainder, scanner ranking yields zero standard ready bodies; the new 12 bytes came specifically from the full second VMT stage.

## Reproduction

Work in a separate prepared clone under an active claim. The frontier requires the built SQLite ABI graph and unchanged DLL/MAP outputs from the 39 builds. Full reports with intermediate addresses are written to `.local`. Snapshot `selection.json` holds the union of occupied ranges. Example from clone root with PowerShell variables pointing to local inputs:

```powershell
$exp = 'decomp/experiments/recovery-optimization-suite-20261121'
$carriers = 'C:/cossacks-deep/.local/wide-fresh'
$graph = 'C:/cossacks-deep/.local/native-abi/graph.sqlite'
python tools/recovery.py scan --carrier-root $carriers --coordination "$exp/selection.json" --replay-selection 3de036d0 --workers 2 --out .local/input.json
python tools/recovery_frontier.py --graph $graph --scan .local/input.json --coordination "$exp/selection.json" --replay-selection 3de036d0 --since c0047432 --archive decomp/experiments/vcl-app-multicast-20261120/proof.json --archive decomp/experiments/vcl-shared-controls-events-20261119/proof.json --out .local/plan.json
python "$exp/benchmark.py" --base 3de036d0 --carriers $carriers --coordination "$exp/selection.json" --frontier .local/plan.json --out .local/bench-new
python "$exp/verify.py" --scan .local/bench-new/cold-0-2.json --graph $graph --frontier .local/plan.json --out .local/witnesses.json
python "$exp/verify_vmt.py"
```

For the live remainder, use a fresh sync, the previous accepted revision in `--since`, and the current manifest. Feed the plan to `scan` via `--frontier`. New anonymous virtual candidates go through `tools/recovery_confirm_vmt.py --scan … --coordination … --out …` under a VA claim; that stage emits independent fresh graphs and replay. The batch verifier for existing layers accepts repeatable `--module` and a separate `--out`. Installation, byte accounting, and publication remain independent stages.

Single command for a standard repeatable pass in an experimental clone:

~~~powershell
python tools/recovery_planned_scan.py --graph $graph --carrier-root $carriers --coordination .local/sync.json --output .local/planned --workers 2
~~~

On first invocation you may pass `--since`; subsequent runs read the saved ledger of the last passing run to compute new adjacent gaps. To prioritize historically identified calls, repeat `--archive` from the example above. Outputs are written to `initial.json`, `frontier.json`, and `scan.json` inside the target directory.

On the verified post-installation rerun, both stages performed **0 new trials and 0 signature searches**, taking 1,095 and 1,395 results from cache respectively and reusing the full plan. Input, manifest, and occupied-interval checks still execute on every pass.
