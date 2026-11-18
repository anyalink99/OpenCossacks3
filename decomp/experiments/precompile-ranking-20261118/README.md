# Storage dependencies before compilation and historical selection results

From the repository root, the first command lists the highest-ranked free VCL storage families and the work remaining for each. The second reproduces the pre-claim Graphics decision with individual operand sites, compiled and native targets, and evidence pointers.

```powershell
python decomp/experiments/precompile-ranking-20261118/dependencies.py --limit 3
python decomp/experiments/precompile-ranking-20261118/dependencies.py --snapshot graphics --storage 0x008FFD58 --json
python decomp/experiments/precompile-ranking-20261118/backtest.py
python decomp/experiments/precompile-ranking-20261118/test_replay.py
```

The preview reads Git objects, the configured local reference image and the selector's pinned refusal archive. The default uses committed HEAD and the cached remote refs. An explicit storage address inspects the archive even if its owners have since been accepted or claimed. The scope is single-hit VCL refusals with an archived image-memory operand. A refusal row can contain more external operands than the first one reported by the original checker.

| Preview status | Evidence available and work remaining |
| --- | --- |
| `recorded_pair` | The carrier already records the compiled and native target addresses, or the same interior offset in a named span. The new use still needs width, ABI and replay checks. |
| `native_only` | The native target has a known call boundary or an installed owner. Its compiled counterpart still needs a binding. |
| `candidate` | An IDR name, source literal bytes, or a named call followed by a relocated result store suggests an identity. Confirm it independently in the fresh carrier. |
| `ambiguous` | Evidence admits competing associations. Inspect the evidence for each operand before reusing a binding. |
| `unresolved` | The operand and its targets are visible. An identifying witness is still missing. |

The JSON retains one-sided, duplicated or incompatible operand sites under `unmatched_sites`. The recorded width is the encoded operand width. Source hints handle a limited set of Pascal forms. The preview cannot discover dependencies absent from the archived probe. All classifications are diagnostic and carry zero source credit.

At the **Graphics** cutoff all three callers already showed the same candidate for ScreenLogPixels. The preview also found the 16-color `Pal16` constant, the `SystemPalette16` result store and the short string assigned to `DefFontData.Name`. The archived carrier already supplied target pairs for `DefFontData`, `FontManager` and `SysUtils.SysLocale.cell`. At the **Forms** cutoff it associated three callers with `HintHook` and also identified `HintDoneEvent` and `HintThread` as candidates. The reference to `0x00900044` remained unresolved. Both previews use only inputs available at their respective decision commits.

## Historical comparison

Both strategies receive the same single-hit candidates, local and upstream ledger exclusions, and active interval claims. The production selector prioritizes an imported API result store, then body count and bytes. The baseline sorts by descending total bytes. Both use ascending storage VA to break a final tie. Only after fixing both orders does the replay open the next proof and its ledger. A hit requires the same native entry and Pascal symbol. The report also checks the exact extent and reports forecast error when every member has an observed outcome.

| Decision | Eligible families | Position of subsequently accepted family, selector / bytes | Forecast / accepted bytes for that family |
| --- | ---: | ---: | ---: |
| SetDown | 49 | 31 / 27 | 94 / 94 |
| Forms | 48 | 1 / 11 | 272 / 272 |
| Graphics | 47 | 1 / 14 | 232 / 232 |

For these three decisions the top selector choice overlapped the next receipt twice (504 bytes). The largest candidate was the same 811-byte family in all three snapshots. Its owners have no acceptance result in those receipts, so its achievable yield and cost remain unknown. Graphics reproduces its saved pre-claim forecast and was selected using this heuristic. Forms and SetDown are retrospective. The evidence supports the heuristic for prioritizing a review, while comparative accepted bytes per hour remain unmeasured.

The other eight snapshots are included in the report. Five earlier VCL transitions had zero eligible families. For VCL133→136 both strategies ordered the two eligible families identically and both appeared in the next proof. VCL139→142 offered one family. Click's two accepted direct-call bodies fell outside the storage selector's scope.

[Decision inputs](snapshots.json) pin separate selection and outcome revisions. For the seven older VCL transitions the cutoff is the commit introducing that refusal archive. The coordination ref is reconstructed from its history at that time. The upstream ledger is taken from the recorded claim base and is an approximation of the contemporaneous main ref. Older outcomes use the later registered ledger solely to corroborate the next VCL proof. For the four recent cases the coordination snapshot is the immediate parent of the batch's claim. Reproduction requires those Git objects and the pinned local reference image.

[Results by snapshot](results.json) include the ranking-order digest, the first family under each strategy, all families with observed outcomes, and forecast versus accepted sizes. The recent wall times run from claim creation to the local verdict commit. They include waiting and exclude pre-claim work and the full checkpoint. They describe the historically chosen family only. Use `backtest.py --write` to regenerate the report after deliberately changing the sample or ranking.

## Dependency-aware selection (roadmap 10, 20, 24 and 15)

Use the dependency view on the existing selector's shortlist, or try its experimental order. All three commands read archived evidence. An explicit storage address in this view filters the **eligible** list at the requested cutoff. The detailed JSON lists every body's known and open address pairs, candidate names, and decoded storage accesses.

```powershell
python decomp/experiments/precompile-ranking-20261118/dependency_rank.py --order selector --limit 3
python decomp/experiments/precompile-ranking-20261118/dependency_rank.py --snapshot setdown --storage 0x008F39F0 --json
python decomp/experiments/precompile-ranking-20261118/backtest.py --dependencies
```

Each eligible body contributes its size once. A binding is a pair of compiled and native target addresses in the same carrier. Repeated uses of a pair share an identity obligation. A recorded pair still requires width, ABI, ownership and replay checks. For storage, the xref decoder checks the relocation and operand at the archived site and retains the actual access width, read/write effect, index and scale where available. An indexed load identifies a place to investigate. Establishing its bounds and source identity requires further evidence.

1. Count bytes in bodies with all target pairs recorded. For every remaining pair, count the bodies and bytes for which it is the **only** open pair. The detailed report also includes bodies with several open pairs. An unmatched operand, conflicting mapping or competing archive observation excludes that body from the forecast.
2. Rank by the already covered bytes plus the greatest additional bytes available from **one** pair with an inspection lead. A lead can be a name, a known native boundary or a decoded storage access with a known effect. Bodies waiting on different pairs are separate opportunities. The value is a forecast of address-binding work only.
3. Break ties by the least obstructed body. Compare its number of open targets without a lead, then its total open pairs. Families without a consistent body follow equally scored families with one. The existing selector breaks remaining ties. No names, addresses, outcomes or time measurements specific to the evaluation cases enter the rule.

### Replay on the same 11 decisions

The production selector, byte order and dependency order see identical eligible bodies and claims. The new order is fixed before the scoring code opens the next receipt. The three-way report includes input hashes, the complete experimental order and the scoring quantities for its first family and every observed family. [Machine-readable replay](dependency-results.json)

| Decision | Eligible | Position of family in next proof, selector / bytes / dependencies |
| --- | ---: | --- |
| VCL121→124, 124→127, 127→130, 130→133 and 136→139 | 0 each | No eligible family |
| VCL133→136 | 2 | 64-byte family 1 / 1 / 2. 46-byte family 2 / 2 / 1. Both were accepted. |
| VCL139→142 | 1 | 1 / 1 / 1 |
| Click | 49 | Both accepted bodies outside selector scope |
| SetDown | 49 | 31 / 27 / **24** |
| Forms | 48 | **1** / 11 / 9 |
| Graphics | 47 | **1** / 14 / 9 |

Across all five snapshots with an observed eligible family, the first choice overlaps the next proof 4/5 times for the existing selector and 2/5 each for bytes and dependencies (639, 135 and 117 observed bytes respectively). On the original three recent comparable decisions the counts are 2/3, 0/3 and 0/3. The experimental first choice on all three was the 803-byte Controls family at 0x009000AC. One binding could cover the 85-byte DragMessage by the archive. DragTo still had 17 open pairs. No receipt in those three decisions establishes its yield. Both Forms and Graphics had at least two open pairs even in their closest body, but the imported API stores had put them first under the existing selector. Graphics was originally selected using that rule. These historical ranks do not measure time saved. Keep the existing selector as the default and use the dependency view to plan partial work.

### Why SetDown moved from 31 to 24

The 94-byte method had five distinct target pairs at the decision boundary. Two pairs were already recorded. GetIndex and UpdateButtonStates had known native targets and open compiled bindings. At the third open pair the decoder observed a relocated four-byte read at 0x0045A629 from `[eax*4 + 0x008F39F0]`. At selection time it had neither a proved Boolean index range nor the complete identity of DownMessage. The later proof confirms both and accepts all 94 bytes. Its table identity and fresh MAP were kept out of the ranking inputs.

Each of the three open pairs had a lead, so the method moved ahead of some families with unknown targets or longer paths. Eight of the 23 families above it had bytes behind at most one supported binding, nine more had fewer open pairs on their closest equally supported body, and six tied on those criteria and won on the previous order. Sorted by bytes alone it ranked 27th. This explains both the improvement and why predicting an easy first-pass acceptance would have exceeded the evidence.

Reproduce the focused tests with `python decomp/experiments/precompile-ranking-20261118/test_dependency_rank.py`. Use `backtest.py --dependencies --write` to regenerate only the three-way results.

## Archived VCL refusal lookup

Use `current` in place of the snapshot name to inspect the VCL142 archive with the evidence in the current local commit.

Run `python decomp/experiments/precompile-ranking-20261118/lookup_refusal.py setdown ComCtrls.TToolButton.SetDown` to inspect a decision before its solution. Other VCL142 snapshots are `click`, `forms` and `graphics`. The report joins the archived operands, known callees, lessons and exact carrier/reference files at the chosen commit. It includes the compiler distribution, ISO identity, file hashes, copyright and license path. Storage names are lexical candidates. Native identity, table bounds and the choice between homonymous declarations require separate evidence. For an observed symptom, `--symptom "address temporary"` also links the existing optimization-disabled Delphi control and its limitation.

The [six-case replay](lookup-results.json) compares one Git read per input with batched retrieval and the same analysis. Both routes inspect the same files. The later proofs enter scoring only after report generation. The measured time covers scripted retrieval and classification. Human time to decide or establish a binding remains unmeasured. Run `python decomp/experiments/precompile-ranking-20261118/test_lookup_refusal.py --save` to repeat.

### Choose the next binding check from an instruction

```powershell
python decomp/experiments/precompile-ranking-20261118/lookup_refusal.py forms Forms.HintGetMsgHook --instructions
```

The option joins a refused compiled/native target pair to archive operand offsets and decodes the matching HIGHLOW fields in the pinned EXE. The report includes the instruction bytes and VA, access width, direction, base, index and scale. It shows which existing lexical candidates can supply the addressed storage directly. For ordinary absolute operands it can exclude an automatic local or a field of the receiver. An indexed Pascal array can receive additional support from its element size and the machine stride. Unrecognized declaration scopes stay in the list. Missing or inconsistent operand evidence leaves the hypotheses open.

On the three decision snapshots SetDown retains the indexed table, Graphics retains the unit variable, and Forms retains both four-byte candidates. For Forms the immediately following push and imported call suggest checking the first Pascal argument to `CallNextHookEx`. This hint determines the next check without removing the other candidate. Verifying a MAP pair, object extent or reachable index range remains separate work. The option compiles nothing and grants zero source credit.

The [paired replay](instruction-trial-results.json) records five alternating paired samples per case. It times fresh Python processes through emission of the same next trial. The separate route retrieves the original lexical card, then supplies it to a second process that reads the archived operands and applies the same decision rules. The joined route reuses those inputs in one process. The lexical-only time and suggestion are recorded separately. SetDown already named the correct table in that cheaper mode. Later acceptance proofs are read only for scoring. Reproduce with `python decomp/experiments/precompile-ranking-20261118/test_instruction_trial.py --save`.

### Inspect several VCL142 refusals on one saved DLL and MAP

Run from the repository root with the recovery Python environment and the local carrier archive identified by the producer receipt in [the replay](vcl_trial_replay.py).

```powershell
$tool = 'decomp/experiments/precompile-ranking-20261118/vcl_trial_replay.py'
python $tool --carrier-only --symbol Graphics.TCanvas.Ellipse --symbol Controls.TWinControl.AlignControls
python $tool --verify-plan
python $tool --benchmark
```

Repeat `--symbol` for any qualified, unique, single-hit VCL142 refusal on a call or memory target. Without a symbol, `--carrier-only` checks the entire fixed cohort. This mode authenticates the producer receipt, DLL, detailed MAP, refusal archive and native image. It checks each body's compiled MAP entry and aligns the refused targets by encoded offset, operand width and instruction mnemonic in both images. A shared target lookup can serve several consumers. Each consumer retains its own site checks. Different named imports on the two ends flag a candidate for an ownership review. A matching compiled name alone is a lead for the native binding. These diagnostics grant zero source credit.

The [cohort](vcl-trial-cohort.json) uses six refusals each from Forms, Graphics and Controls, four with a newly accepted VA and two open at the observation cutoff. Selection used ledger membership to ensure there would be outcomes to grade. The [first checks](vcl-trial-plan.json) used only inputs available at the earlier cutoff. The [scoring and carrier readback](vcl-trial-results.json) keep the archived prediction, the subsequent accepted identity and the saved-carrier diagnostic separate. This selected sample estimates neither project-wide accuracy nor future acceptance rates.

| Unit | Later proof confirms the predicted name | Same body, no named prediction | Different accepted body | Open |
| --- | ---: | ---: | ---: | ---: |
| Forms | 4 | 0 | 0 | 2 |
| Graphics | 3 | 0 | 1 | 2 |
| Controls | 1 | 3 | 0 | 2 |

All five refusals missing aligned operand records yielded matching sites on the saved images. Three are the Controls alignment methods. On the Ellipse candidate, the compiled target imports GDI32 Ellipse and the native target imports GDI32 Rectangle. The later proof at this VA identifies TCanvas.Rectangle. The storage classifier eliminated four of 30 lexical candidate occurrences across the eight analyzed storage cases. In three open cases the actual compiled MAP name was missing even from the initial lexical list (FocusCount, SystemPalette16 and CreationControl). This is a reason to look up the compiled address before narrowing by Pascal declarations.

The [timings](vcl-trial-timings.json) cover three paired runs in one Python process. Each pair used the same data and verified equality of all 18 per-body outputs. Median combined readback and classification took 18.0718 seconds for 18 independent loads and 0.9649 seconds with one load. The grouped run made 15 distinct target queries for 18 consumers. Timing excludes Python startup, generating the locked predictions and grading later proofs.

The available historical records establish zero avoidable Delphi launches for this cohort. The Forms proof records success on its first fresh build with the established bindings. The saved shared-carrier receipt records one compilation across its scenarios. The two tracked attempt journals describe the Actions experiments, and the five local attempt manifests cover 3DS import or workflow pilots. Those records cannot translate the three reused lookups or the four excluded declarations into a count of historical compiler invocations.

### Batch review through the recovery CLI

```powershell
python tools/recovery.py review-refusals --list names.txt --replay
python tools/recovery.py review-refusals --symbol Forms.HintGetMsgHook --symbol Forms.HookHintHooks --from-scenario missing --replay
python tools/recovery.py review-refusals --list names.txt --replay --resume PREVIOUS_STATE_SHA256
python decomp/experiments/precompile-ranking-20261118/dependency_rank.py --order carrier --limit 5
```

Use one qualified symbol per line. The default evidence snapshot is the local commit and cached remote refs. Use `--snapshot click` for the historical decision. Explicitly named bodies can already be installed. The family selector retains its existing ownership and claim filters for choosing new work.

The batch command checks the saved MAP first, decodes both callers, reports conflicting imports, and looks for reusable direct-call proofs and recorded storage pairs. Each consumer keeps its own operand offsets. A named target can guide investigation even when its native identity is open. The count `single_remaining_named` shows consumers whose archived dependency list leaves just that pair open. Incomplete observations have an unknown count. For an explicit refusal list the primary sort favors witnessed targets, then the number and size of consumers with a name to check. The optional carrier order in the storage-family selector preserves the existing estimate of bytes behind at most one binding, then uses saved-carrier evidence to break ties. The existing default order remains available without a carrier archive.

The default producer receipt covers six Forms and Graphics bodies. A strict replay verifies the current compiler context and sources, both artifacts, independently derived family bindings, full CFG/link/replay, frozen equivalence and installed ownership. Other units receive diagnostics. Click and SetDown have historical fresh-build verifiers requiring additional unit DCUs outside this receipt. A missing verifier or name leaves a specific follow-up on the row. A changed build context identifies the mismatched field. The strict worker uses the producer's pinned Python and blocks external processes.

Each command saves its report in `.local/refusal-review/reports/<report_sha256>.json`. The strict worker stores proofs and state in the adjacent `strict` directory. Passing a state digest reuses matching successful rows after checking the active inputs, the proof and current ownership. Failed or newly requested rows run their verifier. A subset resume retains the other saved rows. A producer scenario provides an independently authenticated starting point for selectively repairing a failure.

**Evaluation.** The [locked 40 cases](refusal-holdout.json) exclude all addresses of the earlier 18. The design used only later ledger membership to seek gradeable cases. Four eligible addresses acquired proofs in the observation window. The other 36 have unknown outcomes. The four positives include cases discussed in earlier experiments, so these results are retrospective. Nine cases had an existing storage-family rank. The other 31 used the documented byte-order fallback in that comparator. Byte order and rank order alone emit no binding name. The first-check comparison uses the previous diagnostic and the new MAP-first diagnostic.

| Order for the same 40 cases | Subsequently proved bodies in first 10 | Subsequently proved bytes in first 10 |
| --- | ---: | ---: |
| Body size | 0 | 0 |
| Previous dependency ranking with fallback | 2 | 189 |
| Saved-carrier refusal review | 2 | 12 |

The previous diagnostic named the independently proved target in three of four gradeable cases. The batch review named all four and reproduced the complete 95-byte Graphics.InitDefFontData proof. Three other calls on the list had reusable callee proofs. Those witnesses close individual bindings. Acceptance of their callers remains open. The tracked attempt journals provide no matching historical Delphi invocation to count as avoided. See the [per-case outcomes, actual family ranks and end-to-end timings](refusal-review-results.json).

The [compatibility checks](refusal-review-controls.json) compare all 18 older rows, isolate a missing symbol and detect the Ellipse/Rectangle conflict. In the five requested bodies with a compatible verifier, the archived partial scenario required one strict repair. Four producer results were reused. A subsequent subset resume rechecked ownership and retained all five results. A changed compiler environment and a wrong receipt both caused refusals.

A separate control supplied the wrong candidate VA for Graphics.TFont.Create alongside a valid Forms.HintGetMsgHook. The worker persisted the partial result. Correcting the VA and resuming ran only the Graphics verifier.

Reproduce with `score_refusal_review.py` and `test_refusal_review.py` in this directory. Run `refusal_holdout.py` to regenerate the locked cohort and historical comparators. All three use the recovery Python environment and local Git objects.
