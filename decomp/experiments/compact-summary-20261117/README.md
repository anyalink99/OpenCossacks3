# Compact decision summaries and a measured recovery pilot

The summary refinement removed the extra detail lookup on four fresh addresses:
**four inspection commands versus eight** with the previous summary. Both views
supported the same decisions in same-reviewer review. A subsequent two-function
JPEG recovery batch accepted **zero bytes**: strict proof stopped on missing
callee identities. This is a demonstrated reduction in lookups on the selected
navigation task, not demonstrated end-to-end recovery acceleration.

## Implemented change

`catalog --evidence` now displays meaningful names before VMT aliases, established
and proposed extents with distinct labels and byte counts, the saved boundary
reason, concrete source candidates, and accepted proof/installation references.
Identical local/remote proof observations share a line; conflicting or overlapping
owners stay distinct. Interval byte counts use the union to avoid inflation.
Source candidates remain candidates; installation remains ledger-derived.

Lists remain bounded with explicit omissions and a full-detail route. No source
candidate is silently selected. “Evidence input gaps” is explicitly not a count
of unresolved proof obligations. Full packet data and strict proof rules are
unchanged; the formatter does not mutate its input.

Validation: **21 candidate-evidence tests passed**, including candidate-versus-owned
extents, accepted-versus-overlapping owners, missing state, bounded lists and proof
locators. All **six saved JPEG cases** exposed the previously missing facts with
no packet mutation; [regression.json](regression.json) retains their outputs/hashes.

## Fresh investigation comparison

The [plan](plan.json) deterministically selected four of ten named
`Classes.TCollectionItem` methods before examining their detailed outcomes, with
two old/new and two new/old sequences. Old is the compact formatter at `5fe7aa85`,
not the ordinary raw-catalog baseline of the preceding study. New is the formatter
hash pinned in the plan. Both consumed the same saved packet per address.

Questions asked for the next justified action, established/proposed ownership and
a concrete source/proof locator. This is narrower than the previous pilot's
source-body investigation: it does not measure reading source, ABI recovery or
integration. Shared packet generation was excluded from both timed spans. Old
detail expansions printed selected full record groups; targeted raw projections
could reduce their output further. Both old and new paths had that same detail
route available.

One assistant performed and reviewed all passes. All runs conservatively record
`seen` familiarity; the second pass shares the first pass's facts, and Delphi
family knowledge carries over. The addresses were fresh to this study, not a
claim of blind or independent review. Tool round trips, reading, reasoning and
recording decisions are included. Preparation, review and synthesis are excluded.

| Method | Order | Old seconds | New seconds | Old/new commands |
| --- | --- | ---: | ---: | ---: |
| SetCollection | old/new | 17.30 | 10.11 | 2 / 1 |
| SetIndex | new/old | 12.05 | 9.44 | 2 / 1 |
| Changed | old/new | 11.19 | 9.24 | 2 / 1 |
| GetIndex | new/old | 8.92 | 10.04 | 2 / 1 |

Totals: **49.46 versus 38.83 seconds**; medians **11.62 versus 9.74 seconds**.
Observed elapsed time was about 21% lower in this small navigation exercise, with
the new workflow slower on GetIndex. Familiarity and sample size prevent a causal
or general recovery-speed estimate. No timing pair failed the existing clock check.
Captured output was **33,480 versus 5,161 bytes**; large alias/source lists in the
old detail expansions drive much of this difference. Command counts cover wrapped
top-level invocations, not model calls, tokens or individual file reads.

All 24 answers were supported under the stated rubric in post-hoc self-review.
SetCollection remained deferred on its recorded CFG gap/overlap; the other three
methods were correctly identified as already accepted in set170. Unknown ABI,
current manifest and runtime facts were not promoted to known facts. Source
locators could differ while both remained valid inspection leads. Decisions,
review rationale, hashes and receipts are in
[investigation-results.json](investigation-results.json).

## Connected recovery batch

The batch selected two unaccepted, unclaimed frozen-index entries in the existing
JPEG source family: ReadData (`0x004D40D8`, 39 bytes) and GetWidth (`0x004D4010`,
43 bytes). A shared VA claim guarded the work. The unchanged official unit and
pinned compiler/profile were copied into isolated local output directories.
Historical verifiers, sources and proofs were preserved.

The first fresh compilation succeeded, but the new probe driver omitted the
existing JPEG verifier's indexed-body fallback after its specialized SEH bound
resolver rejected plain bodies. This was a probe setup error, not a source
mismatch. Both initial refusals and their artifacts are retained. One corrected
attempt used exactly the established fallback, then the unchanged complete CFG
and strict relocation checks. No register guessing or source rewrite was performed.

The corrected attempt retained both compiled/native bodies and CFGs, and stopped on:

| Body | Unresolved compiled → native callee | Compiled MAP label |
| --- | --- | --- |
| ReadData | `0x0041CA9C → 0x004D4100` | `TJPEGImage.ReadStream` |
| GetWidth | `0x0041BF24 → 0x004D3588` | `TJPEGImage.CalcOutputDimensions` |

The body bytes happen to be identical in both address spaces. Identical relative
displacements do not establish the identities of the resulting call targets.
Strict proof correctly refused acceptance; the compiled MAP names are inspection
leads, not proof of native callee identity. Further proof obligations may appear
after those bindings are established. Diagnostics preserved the original verdicts.

Batch observation: **272.00 seconds**, including preparation, coordination, probe
setup correction, waits and review. Two guarded producer invocations took
**31.75 seconds** in total, inclusive of guard/capture work. Compiler spans were
**0.140 and 0.104 seconds**. These nested times must not be added to elapsed time.
Stage labels are coarse: the initial `select` span also includes driver preparation;
the measurement starts after earlier investigation/triage, not at the start of
this entire task. There is no comparable old-process batch control.

Outcome: two selected bodies, four per-body attempt observations, two final
deferrals, **zero accepted or installed bytes**, unchanged ledger. No integration,
whole-image checkpoint, source-edit or runtime stage was performed or claimed.
The measurement's finish-evidence hash identifies the terminal probe report, not
an acceptance/checkpoint certificate. Compiler speed was not the limiting issue
in this batch; unresolved identity evidence and investigation/setup dominated.

Both archives captured all five declared outputs: DLL, MAP, compiler log, failure
report and probe result. Required inputs and captured-object hashes were verified.
The first attempt has no per-body CFG because it stopped before producing one;
the corrected attempt retains both sides for both bodies. No missing artifacts
were invented. Capture covers declared inputs, not certified dependency closure;
compiler-context interpretation remains explicitly partial.

Each archive copied about 94.5 MB of declared transitive inputs/outputs, about
189.1 MB total. This preserves auditability but is a real storage cost; capture
currently deduplicates within an attempt, not across attempts. Do not confuse
smaller displayed summaries with smaller archives.

## Decision and next recovery work

Keep this summary refinement: it removes a specific observed navigation obstacle
while retaining uncertainty. Do not add more reporting features on the basis of
this sample. For this JPEG family, the next useful recovery step is independent
evidence for the two callee identities and their ABI contracts. Reopen the bodies
only with that evidence; then preserve full proofs and measure accepted output
through integration. The current pilot establishes a baseline with zero yield,
not an improvement in recovery throughput.

## Reproduction and evidence

- [study.py](study.py) prepares frozen regression/fresh cases and supports the
  existing investigation journal. Preparation is exclusive; completed runs are
  not overwritten.
- [probe.py](probe.py) contains the final corrected driver and declared capture
  preparation. Run only under a current claim in a fresh local output directory.
  The initial driver remains preserved by hash/content in its local attempt archive.
- [finalize.py](finalize.py) records explicitly authored self-review and exports
  checked receipts; it is not a correctness oracle.
- [batch-results.json](batch-results.json) retains timings, failures, input/output
  identities and journal receipts. Full compiler artifacts remain in the two
  referenced `.local/recovery-attempts/` archives.
- `python decomp/experiments/compact-summary-20261117/audit.py` checks portable
  report reconstruction, aggregate calculations, zero ledger growth and captured
  failure records. Add `--local` to hash-check the retained archives and rerender
  the six saved packets. Portable receipt checks do not prove reviewer correctness.

Neither the existing installed source tree nor accepted ledger changed. Tests of
unaffected historical proofs and a full game build were not rerun for this
presentation change and rejected probe batch.
