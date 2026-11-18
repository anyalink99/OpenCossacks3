# One carrier for Forms and Graphics

The runner verifies the six already installed VCL142 routines in [batch.json](batch.json).
It copies the pinned sources to a fresh directory, builds one Delphi DLL and
uses its MAP for both families. The adapters reuse the original independent
Forms BSS and Graphics data/API witnesses. Each successful body must reproduce
its entire frozen proof row, including both CFGs, the instruction layout,
relocations, hashes and exact replay. The runner also checks the installed
carrier configuration, function entry and ledger ownership. Source credit is zero.

## Run

From the repository root with the configured recovery Python environment, use
the active claim for the authorized workload and the usual guarded run.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/shared-batch-proof-20261118/run.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/shared-batch-proof-20261118/run.py --exercise-partial
```

The default runs the positive case. The exercise compiles once, verifies the
baseline, removes the Windows.CallNextHookEx binding, then substitutes the native
Windows.UnhookWindowsHookEx address. Each override applies to the binding table
offered to the strict linker. The checker determines which bodies use that entry.
The exercise returns success only for the expected verdicts and persisted proofs.
For an ordinary run that returns a failing process status, use
`--omit-binding Windows.CallNextHookEx`.

## Measured result

| Scenario on the same carrier | Passed | Failed | Proved bytes | Per-body verification and output |
| --- | ---: | ---: | ---: | ---: |
| Complete bindings | 6 | 0 | 504 | 0.133 s |
| Binding omitted | 5 | 1 | 439 | 0.106 s |
| Wrong native target | 5 | 1 | 439 | 0.130 s |

On 18 November the exercise took 3.05 s inside the runner, including 0.45 s in
the fresh compiler helper. A Python process audit hook observed one launch of
the pinned DCC32.EXE across all three scenarios. The runner recorded its command
line, working directory and hash. Guard/network time is outside those measurements.
The Graphics adapter is seven lines including its definition. It calls the
existing Graphics evidence collector and shares all compilation, per-body
verification and persistence logic. This measures the adapter for an established
family with existing witnesses.

Forms.HintGetMsgHook was the first body checked and the only refusal in both
negative cases. The linker reported unresolved_address_identity for the relative
call operand at body offset 25, compiled target 0x0040693C, native target
0x004087C4. The two subsequent Forms bodies supplied 207 bytes and the three
Graphics bodies supplied 232 bytes. The persisted proof files for all five
were identical to the positive run. A separate invocation of the ordinary
omission mode returned exit code 1 with five successful proofs and one refusal.

## Results and failure scope

Each invocation prints its unique directory under `.local/shared-batch-proof`.
`run.json` records input and artifact hashes, compiler launches, scenario
timings and outcomes. The copied sources, DLL, MAP, DCUs and compiler log stay
in that directory. Each scenario writes an atomic summary after every body and
a separate JSON file for each proof or refusal. On a link refusal the existing
attempt recorder preserves both byte sequences, CFGs and hashes. The summary
adds the checker reason, available MAP name and operand offsets.

An interrupted invocation can retain completed body files with a running
summary. A failed family-wide witness prevents dependent bodies from passing;
the other family is still evaluated. Shared input or compiler failure ends the
invocation. The implemented body profiles are ordinary routines and the Delphi
conditional constructor. This is a read-only installed-proof experiment. It
does not install proposals, update the ledger or run the whole EXE.

## Repair one binding from a closed producer process

For the six installed VCL142 bodies, the producer prints a run ID and SHA256 of its completed `run.json`. Keep the digest from that invocation independently of the directory. It binds the actual DCC command and working directory, compiler and library inventory, search settings, copied sources and resources, verification inputs, DLL/MAP hashes and per-scenario summary hashes. Each summary binds the evidence files of its successful and refused bodies. Receipts predating the compilation-context record cannot be used for this operation.

The following exercise uses one compiler launch and records **two independent partial scenarios** on its output. An exit code of 1 is expected for the producer. Each retry below runs in a new Python process. Substitute the same ID and digest from the producer for both calls.

```powershell
$tool = 'decomp/experiments/shared-batch-proof-20261118'
python "$tool/run.py" --omit-binding Windows.CallNextHookEx --omit-binding Windows.GetDeviceCaps
python "$tool/retry.py" RUN_ID --receipt RECEIPT_SHA256 --scenario missing --body Forms.HintGetMsgHook --binding Windows.CallNextHookEx
python "$tool/retry.py" RUN_ID --receipt RECEIPT_SHA256 --scenario missing-2 --body Graphics.InitScreenLogPixels --binding Windows.GetDeviceCaps
```

The retry checks the exact producer, recipe, frozen proofs, pin inventories, installed ledger, expanded project and its manifest shards. It verifies the DLL/MAP and checks both source trees, compiler binaries, library/search context and relevant environment settings. Matching hashes of the installed project and all shards allow reuse of the producer's manifest equivalence check. The current native image/index, saved DLL and detailed MAP are loaded for the verification. The selected family's original evidence adapter must independently resolve the failed compiled and native target pair. A binding name must identify the recorded failing MAP operand. The supported correction restores that witnessed binding after an omission or wrong-target refusal.

Only the selected function goes through strict bounds, both CFGs, linking, exact replay, frozen-row comparison and installed-ownership verification. The process guard rejects child launches. Each attempt writes to a separate `retries/<id>` directory. Its summary links the new proof and the original evidence for the other bodies. Repeated attempts leave the original refusal and sibling proofs available. Separate retries start from the selected original scenario.

This reuse covers the same installed batch on the same local build path. Changes to its Pascal, effective build inputs, checkers or installed project invalidate the retry. The experiment grants zero source credit and supplies no general cross-commit proof certificate.

[Recorded results](retry-results.json) include producer and artifact hashes, fresh and retained counts, and phase timings for each serial retry. To reproduce the two checks and the negative controls from the same producer output, run:

```powershell
python "$tool/test_retry.py" RUN_ID --receipt RECEIPT_SHA256
```

## Mixed archive reviews

```powershell
python tools/recovery.py review-refusals --archive-index
python tools/recovery.py review-refusals --list names.txt --replay
python tools/recovery.py review-refusals --list names.txt --replay --previous-review REPORT_SHA256
python tools/recovery.py review-refusals --symbol Classes.TBasicAction.Destroy --dpr path/to/ActionFamily.dpr
```

Put one qualified symbol per line. The index lists archive directories, inventoried file identities, proof paths, journals and run IDs. For relocated Actions carriers, pass `--family-archives` or `--dispatch-archives`. The optional DPR forecast runs on the proposed Pascal source and the earlier RTLProbe103 reference, before opening the candidate MAP. It reports the required public names and which are expected to be missing. The four-probe comparison in replay uses the archived DPRs.

The VCL worker can recheck an individual supported body. ActionDispatch verifies both methods together. ActionFamily replays the original fourteen-target workload with its strict caller checks and the ABI, ownership and installed-layer audits. Its return values refer to those original probes. Two callers were still refused and FreeNotification entered the claim on probe four. The mixed command keeps a verdict for each requested name. A missing archive in one family leaves the other families available.

Reports and action evidence are stored by content hash under `.local/refusal-review`. On an explicit resume the Actions route checks live input hashes, current ownership inputs and verifier context. Cached evidence must also reproduce the frozen archive study. Changed inputs cause a fresh verification. Fixing an archive path can rerun a single family, while a corrected VCL input can rerun a single body. A review makes no claims and grants zero source credit.

The [Click and SetDown inventory](vcl-archive-inventory.json) records a retrospective comparison of the actual sources, DLL, MAP, DCUs and compiler log in three Click directories and two SetDown directories. All five contain the 22 expected source files at the frozen hashes. The DCUs and MAPs vary by invocation. None of the available VCL producer receipts binds the complete required DCU set to the corresponding archived DLL and MAP. Click needs Controls, Buttons and ComCtrls DCUs. SetDown needs ComCtrls. The common command records that gap. `vcl_archive_inventory.py` repeats the inspection on a host with read access to the original directories.

### Recording subsequent trial decisions

Each review writes an individual event file in `.local/refusal-review/journal` with the selected checks, outcomes, elapsed time and prior report if supplied. Guarded runs with `--capture-spec` also write start and completion events automatically. Link the reason and the changed fact to a prior decision with the following optional arguments.

```powershell
python tools/recovery.py run --claim CLAIM --review-report REPORT_SHA256 --review-symbol UNIT.METHOD --changed-fact "new evidence for the refused operand" --capture-spec SPEC -- python PRODUCER.py
```

The claim guard runs first. The linked trial records its reason before launching the producer and saves exit status and the attempt manifest afterwards. A capture specification may declare a fresh JSON output with role `compiler_receipt` and field `compiler_launches` (count or list), and a `report` with per-body results. Missing or stale receipts leave the Delphi launch count unknown. A zero exit alone gives no body verdict. This wrapper was exercised with a local fixture producer.

### Evaluation

The [benchmark and mixed outcomes](mixed-review-results.json) cover 26 named bodies. Twenty passed on the saved inputs, two had outstanding callee bindings, one fell outside the original claim and three lacked a matching DCU receipt. Three distinct historical compiler runs already had evidence for removal in earlier studies. The new route consolidates that evidence. The count of additional historical runs demonstrated avoidable in this evaluation is zero.

Dispatch median wall time fell from 4.67 to 2.69 seconds. The producer now supplies its already authenticated native inputs to the observer, and both use the same saved DLL object. PE parses fell from four to two. Both strict links, both byte replays and the installed ownership audit still ran. On the mixed list, full verification took 22.73 seconds, a complete resume took 8.32 seconds, and restoring the missing Dispatch archive after a partial run took 10.72 seconds.

Run `python decomp/experiments/shared-batch-proof-20261118/measure_mixed_review.py` from the repository root. The benchmark compares the original and current dispatch commands in three alternating pairs against the same full proof digest. Separate profiling runs count file reads, hashes, PE and MAP parses, binding and ownership checks. Inclusive profiler times can overlap. The mixed-command timings are individual observations for full replay, resume and repair of one missing family. No source-recovery throughput estimate follows from those archive timings.

The retry tests compare hashes and modification times of the original evidence, follow every resulting proof link, and reject a wrong binding, a passed body, a wrong receipt and changed copies of a sibling proof, DLL, MAP and Pascal source.

## Reuse direct-call bindings on saved DLL/MAP pairs

### ActionFamily MAP requirements before compilation

The original first probe compiled successfully and then stopped inside the Classes helper on `TCollection.GetCount`. The preparation command forecasts missing public names from the proposed DPR, the earlier RTLProbe103 Keep list and 95 mandatory lookups. The scorer independently authenticates the two archived carriers, grades the complete name set with the original MAP parser and invokes the frozen helper on each DLL. The corrected DPR and second MAP enter only during grading.

```powershell
$archives = '.local/binding-reuse-action-audit'
$first = "$archives/carrier-dxns2mov/pascal-action-family/ActionFamily.dpr"
python decomp/experiments/batch-preparation-20261118/map_requirements.py --dpr $first > .local/action-family-first-forecast.json
python decomp/experiments/shared-batch-proof-20261118/grade_map_requirements.py --archives $archives --forecast .local/action-family-first-forecast.json
```

The [archive report](map-requirements-results.json) records five correct warnings, ten false warnings and three missed Variant helpers on probe 1. The proposed ten class references reproduce the entire second DPR token for token (ignoring case of identifiers, whitespace and comments). Its MAP contains all 95 names and the frozen binding helper finishes. A later check in that same second probe refused an unrelated alias. This comparison supports skipping the first exploratory compiler run, `a8014b857c4e6baa`. The independent saved-carrier replay below accounts for run 3. Both counts refer to the same four historical exploratory runs. Source credit is zero.

The original first-failure log must be present under `.local/action-family-milestone` for grading. Historical Git objects and the archived DPR and Classes source suffice for the forecast. The helper profile is explicit. A producer that imports the Classes build module but never calls its terminals helper has a different MAP contract.

For a recorded direct-branch refusal the retry checks the actual compiled and native operands before proving the body. A matching relocated import thunk in both images establishes the DLL name, import name and target addresses. Add `--reuse-calls` to require this independent route. Each saved retry summary records the pair, consumers and evidence. A disagreement prevents substitution.

The [ActionFamily replay](action-call-reuse.json) uses the accepted ledger and callee proofs at the journal's starting commit. It rechecks archives 2 and 3 against the committed inventory, derives demand from the decoded branches, and shares validated pairs among the original 14 callers. The original harness's source-identity rule is limited to its pinned Classes unit and a unique MAP entry. An accepted callee from another carrier requires complete compiled/native bounds, linking and byte replay on the saved images. Each caller still goes through its original strict proof. The later result grades the replay and supplies the unchanged siblings for the separate ABI, ownership and installed-layer audit.

On archive 2 the historical limited resolver reproduces archive 3's 11 successful bodies and all three refusal reasons. Preflight reuses five additional pairs beyond the carrier's existing witnesses. Four were available to the limited resolver. The fifth, `SysUtils.FreeAndNil`, proves the 88-byte destructor and leaves two callers blocked. Journal entries 6 and 7 identify **one avoidable DCC invocation**, probe 3. The first two compilations used different DPRs. Probe 4 included a new claimed body. Acceptance and checkpoint builds are outside this count. The saved images have distinct DLL and MAP hashes; each replay uses its own pair.

The [VCL142 survey](vcl-call-reuse.json) reads original refusal pairs and uses callee evidence from the parent of the first archive commit. Of 126 repeated branch pairs, 121 have at least one aligned operand on the saved VCL carrier. The report lists compatible consumers, missing or ambiguous operands and the status of each pair. The survey inspects callee identities only. Its refusal rows have no independent count of compiler launches.

Run from the repository root with the recovery environment. For a relocated ActionFamily archive, pass `--archives PATH` pointing to the directory of inventoried carrier copies. The original milestone journal's local claim and probe logs must also be available.

```powershell
python "$tool/action_archive.py"
python "$tool/vcl_call_audit.py" RUN_ID --receipt RECEIPT_SHA256
python "$tool/test_call_bindings.py" --saved
```

## Measured retries on the merged carrier

### ActionDispatch fixture refusal (roadmap 1, 4 and 11)

On probe 2 the DLL and native image both give an 84-byte TBasicAction. The compiler gives its test descendant TActionLayout 88 bytes. OnExecute and OnUpdate are TNotifyEvent properties at offsets 64 and 72. Both compiled methods move EAX into EDX to pass Sender. The diagnostic reads the VMTs, RTTI, MAP and complete method instructions before running the corrected assertions.

Run these from the repository root with the recovery Python. Set `$archives` to the original local ActionDispatch experiment directory or to a directory of exact archived copies.

```powershell
$tool = 'decomp/experiments/shared-batch-proof-20261118'
$archives = '.local/dispatch-layout-replay'
python "$tool/retry.py" dispatch-layout --archives $archives --inspect-only
python "$tool/retry.py" dispatch-layout --archives $archives --replay-only
python "$tool/retry.py" dispatch-layout --archives $archives
python "$tool/test_dispatch_layout.py" --archives $archives
```

Inspection and strict replay need only the second local archive. The historical comparison also checks the first failed compiler log, both compiled carriers, the separate third proof and the run journal. The original journal and summary identify the runs and archive names. Their per-file inventories were empty. The [archive fingerprints](dispatch-layout-inputs.json) were taken during this retrospective inspection. Original compiler-log times fall within the three recorded invocations. The archive records do not capture the full historical process environment.

The verifier checks the archived Pascal inputs, pinned compiler, libraries and support files, native image and original acceptance helpers. It substitutes the saved DLL and MAP only at the compilation step. The frozen producer then runs its source, layout, ABI, CFG, relocation, byte replay and ownership checks, and compares the installed layer. A process guard forbids child launches. [The replay](dispatch-layout-results.json) reproduced the complete serialized proof for both methods (52 bytes). Journal invocation `1a2ac43bbba7a325` therefore needed proof work but could skip its Delphi compilation. The journal's 15.68 seconds cover the entire invocation. The first probe's path failure belongs to the existing preparation preflight.

### Forms and Graphics

For a single link refusal with one recorded MAP operand the scenario is sufficient:

```powershell
python "$tool/retry.py" RUN_ID --receipt RECEIPT_SHA256 --scenario missing
```

The summary anchored by the producer receipt identifies the refused body and operand. An independent family witness must still establish both target addresses. An ambiguous body, ambiguous symbol or unsupported refusal stage requires investigation. The explicit two-argument correction remains available. A compiler-context refusal now identifies which recorded field changed.

The first retry derives the native and DLL relocation indexes with the frozen address checker, reads the detailed MAP with the original parser, and selects every installed project row intersecting any of the six oracle intervals. Each later retry reads these derived inputs from the local authenticated cache. Its key binds the independently supplied receipt digest, parser and cache implementation, pefile and Python version. Each invocation checks the original protected inputs and compiler context before and after the proof, reads and authenticates the live native/index and carrier bytes, and checks current ownership. Corrupt cache entries are rebuilt. An unrelated local commit (`ee176dfb`) retained the same carrier and producer receipt from the merged tree.

The [paired timings](retry-benchmark.json) record five unprofiled warm pairs per family, alternating old/new order, in separate Python processes. Parent wall time includes process startup and exit. Warmups are listed separately. The [read profile](retry-reads.json) counts whole-file reads through pathlib, including repeated reads served by the OS cache. The [controls](retry-context-controls.json) compare all six bodies with their frozen rows, verify raw relocation blocks and MAP data against the original parsers, exercise explicit and recorded corrections, change the DCC environment and corrupt three derived inputs in a private cache.

```powershell
python "$tool/benchmark_retry.py" RUN_ID --receipt RECEIPT_SHA256 --output .local/retry-benchmark.json
python "$tool/profile_reads.py" RUN_ID --receipt RECEIPT_SHA256 --output .local/retry-reads.json
python "$tool/test_retry.py" RUN_ID --receipt RECEIPT_SHA256
```
