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
