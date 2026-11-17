# Candidate investigation comparison

The six-case exploratory pilot did **not demonstrate faster recovery**. Both
workflows reached the same supported decisions, but the current compact summary
required a detail expansion in all six cases. The clearest next improvement is
to put the few decision-critical facts into the summary, then measure fresh cases.
Actual compilation, integration and recovery throughput remain unmeasured.

## Scope and method

Executed on 17 November 2026 against local HEAD
`9c61c3c6950ad51f3216bf19d46dafad8b1482d5`. The old catalog implementation came from
`0156ba19f8e55f2a05dbb1aed288a2df50e561fb`; both workflows read identical pinned
index, ledger, metadata, library and source inputs. Remote ledger/claim inputs
were saved observations, not a live reservation or a current installation audit.

The frozen [plan](plan.json) selected six of 25 eligible named `TJPEGImage` methods
by a deterministic SHA-256 ordering, before inspecting detailed case outcomes.
Three names exposed during family feasibility inspection were excluded. Selection
did not filter by ownership or acceptance. Three cases used old then new, and
three used new then old. Each pass answered the same three questions: justified
next action, established versus unestablished ownership, and the next missing fact.

Old means the old ordinary catalog plus raw ledger, metadata, library and source
lookups. A study helper batched these raw lookups; its preparation time is excluded.
This is a reconstructed baseline workflow, not a recording of historical manual
practice. New means the current compact evidence summary with a saved full packet,
selected detail expansion, and targeted source inspection where needed. This
comparison includes the current packet's extra checking/snapshot work.

One assistant performed all passes with persistent context. The first pass was
initially unfamiliar, but an overly broad source read exposed neighboring methods.
Subsequent passes conservatively recorded familiarity as `seen`. Case-specific
facts were first deliberately inspected in each case's first pass, but this is
not a blinded or independent unfamiliar-case experiment. Order balancing cannot
remove learning or differences between methods. The same assistant reviewed the
frozen decisions afterward against raw index, ledger and Pascal source records.

Elapsed spans include command execution, reading, reasoning, decision recording,
tool round trips and pauses. They exclude preparation and post-hoc review. They
are not human active-work measurements. Command counts cover wrapped top-level
invocations, not individual file reads or model calls. Output bytes are captured
command output, not tokens or the size of all saved packets. No model-cost claim
is possible from these receipts.

## Recorded observations

| Case | Method | Order | Old seconds | New seconds | Old/new commands | Old/new output bytes |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| 01 | LoadFromStream | old/new | 58.68 | 69.87 | 4 / 3 | 69,882 / 2,743 |
| 02 | Changed | new/old | 17.61 | 39.98 | 1 / 2 | 2,539 / 2,818 |
| 03 | ReadData | old/new | 27.59* | 28.12 | 2 / 3 | 1,749 / 2,250 |
| 04 | SetPalette | new/old | 17.07 | 29.71 | 2 / 3 | 2,314 / 2,929 |
| 05 | GetPalette | old/new | 27.24 | 22.64 | 2 / 3 | 2,601 / 3,009 |
| 06 | GetWidth | new/old | 149.81† | 26.89 | 2 / 3 | 1,767 / 2,386 |

*Case 03 old differs between UTC and monotonic clocks by 1.00996 seconds, exceeding
the existing one-second tolerance. The entire pair is excluded from timing
comparisons. The recorded values and decisions are retained without a replacement
run or a relaxed tolerance. The cause of the clock discrepancy was not established.

†Case 06 old includes an administrative context interruption after command
execution. Its real elapsed time is retained; the sensitivity comparison excludes
both passes of that case. Case 01 includes protocol overhead and an accidental
whole-unit source read (model-visible output was truncated; the complete raw log
was retained). Its pair is also excluded from the sensitivity comparison.

| Comparison | Old | New | Interpretation |
| --- | ---: | ---: | --- |
| Median seconds, five clock-valid pairs | 27.24 | 29.71 | Includes two materially disrupted pairs |
| Total seconds, same five pairs | 270.41 | 189.09 | Dominated by the case 06 old interruption; not evidence of acceleration |
| Median seconds, sensitivity cases 02/04/05 | 17.61 | 29.71 | Three familiar pairs; two new-first, one old-first |
| Total seconds, same sensitivity cases | 61.92 | 92.33 | Current workflow took longer in this subset; not a causal estimate |
| Wrapped commands, all six cases | 13 | 17 | Detail expansion costs counted |
| Output bytes, all six cases | 80,852 | 16,135 | Old total dominated by the accidental whole-unit read |
| Output bytes, excluding case 01 | 10,970 | 13,392 | Current workflow emits more across the five targeted comparisons |
| Commands, excluding case 01 | 9 | 14 | Baseline helper can batch raw lookups |

In the sensitivity subset, new-first cases 02/04 took longer with the new workflow;
old-first case 05 took longer with the old workflow. That pattern is consistent
with a familiarity effect, but three cases cannot establish its magnitude. There
is no defensible general speedup or slowdown multiplier. Subprocess time over all
six cases was 4.34 seconds old and 9.48 seconds new; most elapsed time occurred
outside those subprocesses, and their work is not identical.

## Decision review and useful source findings

The same-reviewer review rated all 36 answers supported: three questions, six cases,
two workflows. No incorrect or unresolved answer was identified under this narrow
rubric. This does not establish native equivalence, independent accuracy, or
completeness of the evidence. Identifying an unresolved ABI/boundary obligation is
a supported answer, not a claim that the underlying obligation is resolved.
The raw selected rows, ledger entries and per-question rationale are in
[reference-review.json](reference-review.json).

| Method / VA | Established observation | Justified next action |
| --- | --- | --- |
| LoadFromStream / `0x004D406C` | Deferred, no owned/proposed interval; `graph_segment_or_seh_reference` blocker | Inspect CFG/SEH boundary, then Stream Size/Position and ReadStream bindings |
| Changed / `0x004D3614` | Accepted six-byte interval; local and saved remote ledgers identify set200 | Reuse; inspect current binding/accepted contract for an intended edit, no new credit |
| ReadData / `0x004D40D8` | Frozen 39-byte native interval, not accepted Pascal | Inspect Longint Size and Stream.Read/ReadStream ABI/bindings |
| SetPalette / `0x004D42E0` | Conditional 86-byte proposal, not established ownership | Resolve returning-call/incoming-reference conditions; inspect replacement/free/notification lifetime |
| GetPalette / `0x004D3F7C` | Conditional 102-byte proposal, not established ownership | Resolve conditions; source may allocate/cache a palette handle, so inspect lifetime and imports |
| GetWidth / `0x004D4010` | Frozen 43-byte native interval, not accepted Pascal | Inspect bitmap/full-size/scaled branches and CalcOutputDimensions binding/layout |

The existing [JPEG unit](../../recovered/pascal-fast-script-98aa/jpeg.pas) is a useful
source lead. Its filename and readable methods do not establish compatibility
with these native entries. In particular, GetPalette is not merely a field getter,
and GetWidth can invoke dimension calculation. The apparent palette lifecycle and
accepted Changed entry are useful leads for a later module inventory; their native
cross-method bindings have not been proved here.

## Decision and next increment

Keep optional rich evidence and the strict ownership/acceptance distinctions.
Improve compact presentation before expanding the reporting surface:

1. Show a meaningful method name ahead of VMT aliases, the exact boundary blocker
   or conditions, and established/proposed byte extents with distinct labels.
2. Show the concrete source path and accepted proof/set locator when available.
   Preserve alternatives and unknowns instead of silently choosing an owner.
3. Distinguish missing evidence inputs from unresolved proof obligations. A zero
   evidence-gap count must not imply that a deferred or conditional body is ready.

These facts were already present in detailed records. Exposing them would address
the observed reason for six of six detail expansions. It is a hypothesis to test,
not a measured gain or an implementation completed by this study. Validate the
presentation against these fixed cases for factual preservation, then use fresh
cases to measure investigation time; replaying learned cases cannot remove the
familiarity confound. Include a genuine independent review when available.

After that bounded increment, measure a separately authorized connected recovery
batch: elapsed investigation/compile/proof/integration spans, attempts and reasons
for rejection, artifact completeness, accepted unique bytes, and module readiness.
Preserve all strict proofs. This study performed no compiler probes, native builds,
source recovery or runtime checks and grants zero source credit.

## Artifacts and verification

- [plan.json](plan.json): frozen selection, questions, context and input paths.
- [study.py](study.py): preparation and raw/detail lookup helper used in the study.
  Its `begin` helper was used for the initial case; later starts used the existing
  investigation CLI with explicit `seen` familiarity after source exposure.
- [review.py](review.py): explicitly authored post-hoc assessments and export;
  refuses to overwrite existing reviews. It is not a correctness oracle.
- [results.json](results.json): all twelve reports, event receipts, input hashes,
  remote commit identities, comparisons and sensitivity aggregates.
- [audit.py](audit.py): reconstructs reports from exported receipts and frozen
  snapshots, checks aggregates and rejects the clock-inconsistent timing pool.

Run `python decomp/experiments/investigation-study-20261117/audit.py` to check the
portable export. Original local journals, command logs and complete remote
snapshots remain under `.local/investigation-study-20261117/`; raw output hashes
and lengths were checked at export. The portable audit verifies receipt consistency,
not the unavailable raw logs or reviewer judgments. Recreating the actual
investigation requires those snapshots and cannot recreate reviewer unfamiliarity.

All predeclared input hashes and local remote-tracking identities were unchanged
at export. The audit replays 12 reports and checks output hash receipts, aggregate
calculations and clock exclusion. Production toolchain code, accepted ledger,
historical proofs and the installed source tree were unchanged by this experiment.
