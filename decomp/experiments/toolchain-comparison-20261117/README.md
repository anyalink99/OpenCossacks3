# Old/current recovery-tool reporting comparison

17 November 2026. The three reporting changes improve measurement integrity and
evidence availability. They do **not yet demonstrate faster end-to-end recovery**.
The ordinary catalog is unchanged on the tested cases; the optional richer
reports take more processing time and produce substantially more output.

Baseline: `0156ba19f8e55f2a05dbb1aed288a2df50e561fb`, before measurement corrections,
candidate packets and saved-proof diagnostics. Candidate:
`2a2678ed0da91742ccf68ec38b81b5a3e6fd206c`. This comparison isolates those three
increments, rather than treating every earlier infrastructure change as new.

[Raw results](results.json) contain every timed trial, code/input hashes, local
remote-ref snapshot identities, case outcomes and focused-test results.
[The harness](compare.py) loads the old modules directly from their pinned Git
revision and checks that current tool files match the candidate revision.

## Measured processing cost

Eight paired trials per comparison, alternating old/new and new/old order after
one warm-up of each route. Both sides use the same process, host and saved inputs.
Times include reading, checking, parsing and formatting into memory. Imports,
interpreter startup, console/disk output, coordination, compilation, proof execution
and investigation time are excluded. These are warm-cache measurements without
an isolated-host guarantee; ranges are descriptive, not confidence intervals.

| Workload | Old median (range) | Current median (range) | Interpretation |
| --- | ---: | ---: | --- |
| Ordinary catalog, six separate queries | 2.065 s (1.861–2.177) | 2.003 s (1.911–2.371) | Identical output; overlapping ranges, no meaningful speed change established |
| Catalog versus evidence packets, six separate queries | 2.060 s (1.985–2.196) | 6.974 s (6.692–7.101) | Expanded functionality costs about 4.91 s more per six-query set |
| Compact summary versus diagnostic text, three cases | 1.074 ms (0.848–1.194) | 4.377 ms (3.424–4.642) | More detail costs about 3.30 ms per three-case set |
| Synthetic measurement report, one report | 0.0479 ms (0.0393–0.0907) | 0.1580 ms (0.1326–0.1785) | Additional reporting/checking costs about 0.11 ms on this small fixture |

The latter three rows are **different feature sets**, not equal-work speedup
benchmarks. New packets read additional evidence, remote-tracking Git snapshots
and source candidates. Each query constructs its own packet, matching the current
single-query entry point; no shared packet object is assumed. The earlier
candidate pilot reused one packet across six queries and excluded serialization,
so its timing is not interchangeable with this row.

For the short workloads, each timing sample averages ten diagnostic sets or 100
measurement reports to reduce timer noise. Measurement lifecycle correctness is
tested separately; the report timing does not measure journal writes, final
snapshot capture, or performance against a full production ledger. Diagnostic
timing includes an explicit harness adapter for the old summary: select the target
record and wrap the historical bare failure array. That adapter prevents an
unsupported old input shape from being counted as a diagnosis defect.

## Output burden

These counts are UTF-8 bytes formatted in memory, not model tokens, disk file
sizes or reading times.

| Workload | Old output bytes | Current output bytes |
| --- | ---: | ---: |
| Ordinary catalog, six queries | 23,564 | 23,564 |
| Catalog versus full evidence packets, six queries | 23,564 | 151,226 |
| Three failure/control summaries versus diagnostic text | 484 | 3,999 |
| Synthetic measurement report | 1,252 | 2,025 |

The shared-metadata case has 33 candidate units and contributes roughly 117 KB
in the saved packet set. That ambiguity is relevant, but presenting all details
on every investigation can increase reading and context costs. The accepted
diagnostic control alone produces roughly 145 KB of full JSON; the text route
keeps initial inspection much smaller. Do not routinely send the full JSON to an
analyst/model when the text and a selected evidence record answer the question.

## Correctness and evidence

### Measurement regressions reproduced against old code

One synthetic minute contains ten newly accepted installed selected bytes, five
selected accepted but uninstalled bytes, and 100 unselected accepted bytes.
Another 50 bytes are accepted after the journal finishes.

| Question | Old result | Current result |
| --- | --- | --- |
| Does later ledger growth alter the finished report? | Accepted delta changes from 115 to 165 bytes | Remains 115 bytes |
| Can global growth be separated from selected installed output? | Only the global rate, 6,900 bytes/hour | Retains global rate and reports selected installed rate, 600 bytes/hour |
| Is the same report counted twice? | Accepted as two batches | Rejected |
| Are different compiler profiles pooled? | Accepted in one variant | Rejected |

The old global rate is a valid *global* observation; using it as the selected
batch's installed throughput is the attribution error. These fixtures establish
reporting behavior, not real recovery yield. Context labels and candidate
membership remain declared observations rather than proof of exclusive authorship.

### Six saved candidate cases

| Case | Verified result |
| --- | --- |
| Accepted related body, `0x54EFD8` | Existing acceptance and installation are retained |
| Archived deferral, `0x54EFE4` | Prior deferral is visible alongside its later accepted/installed state |
| Accepted uninstalled body, `0x41848C` | Acceptance does not become installation |
| Outside-old-index candidate, `0x401229` | Candidate remains unaccepted, without established ranges |
| Shared metadata, `0x403490` | All 33 candidate units remain ambiguous rather than selecting one owner |
| Form handler, `0x8C11E4` | One saved candidate event binding is exposed without a runtime claim |

All six ordinary catalog outputs are byte-for-byte identical between revisions.
Every packet's native row equals its ordinary catalog row (or remains absent if
the catalog has none). Added facts are useful consolidation, not newly proved
identities. Installation status here comes from ledger proof sources, not an
independent current-manifest audit. Cached remote observations are not reservations.

### Two failures and an accepted control

Both `DsDebugger.DebugPoint` (`0x51D010`) and `DebugEnter` (`0x51D0C4`) retain
their saved `body_size_differs` failure. Their archives lack compiler bytes, so
the new consumer correctly reports partial evidence and no decoded differences.
It cannot establish a more specific root cause or a time saving for these cases.

The accepted `RecordSymbol` control (`0x52E3E4`) retains `full_pascal_exact` despite
eight displayed raw instruction differences with saved binding annotations.
Displaying relocation differences does not turn an accepted proof into a failure.
The report remains partial because the archive does not satisfy every diagnostic
artifact/context field. That status describes the diagnostic archive, not the
validity of the original proof.

All **48 focused tests passed**: 12 measurement, 14 candidate-evidence, 18
diagnostic and four catalog tests. They cover wrong/stale inputs, ambiguous
identity, constants versus addresses, multiple chunks, post-return code, missing
artifacts and verdict preservation. The old compact summary did not implement a
decoder; passing new decoder tests is capability validation, not evidence that
the old decoder was incorrect.

Saved inputs and remote-tracking refs stayed unchanged throughout the run. The
protected native/toolchain/reference/recovered paths and accepted ledger have no
tracked changes from the baseline. No strict proof, native compiler, full EXE or
runtime suite was executed for this comparison; original verdicts were replayed
as saved evidence, not independently recertified. Source credit is zero.

## Decisions and next measurement

1. **Keep the measurement corrections.** They close demonstrated historical
   reporting and comparison errors at negligible measured report-rendering cost.
2. **Keep candidate packets optional.** Their additional evidence passed the
   bounded checks, but a full packet is about 6.4 times the old catalog's output
   for this set. The next presentation experiment should test a compact decision
   summary with explicit gaps and links to full evidence. A batch interface that
   reuses one validated packet is also worth comparing with separate invocations;
   preserve snapshot identity and recheck before scheduling work.
3. **Keep diagnostics on demand, using text first.** The added rendering cost is
   small. Before adding another viewer, archive the exact failed compiler output,
   MAP, draft/configuration and complete relevant chunks at failure time, with
   their association recorded. Later successful builds cannot fill that gap.
4. **Measure investigation effort before claiming recovery acceleration.** Use
   held-out cases and predeclared questions: reuse/defer/probe decision, supporting
   evidence and next missing fact. Counterbalance tool order and record reviewer
   familiarity. Include wrong decisions, unresolved cases, elapsed inspection
   time, actual tool calls and available model-usage receipts. Repeating these
   now-familiar cases alone would bias that result.
5. **Measure actual recovery during the next authorized connected batch.** Record
   selection through integration/checkpoint, failed attempts, waiting, unique
   newly accepted installed bytes and module readiness. Compare several matched
   batches while keeping compiler, worker count, observation and proof rules
   fixed. Code throughput does not capture source-data or installation of old
   accepted bodies; retain those outcomes separately.

This evidence supports retaining the three bounded tools. It does not validate
every roadmap item or justify expanding all tracks at once. Module inventory is
still pending; a new small pilot should have its own concrete question and keep/
change/defer decision.

## Earlier infrastructure results, separately

The existing [Process123 benchmark](../validation-process-123/benchmark.json)
already recorded four unchanged verifier jobs with two workers: fresh checkouts
425.314 s, cold pool 381.140 s, exact-input certificate reuse 107.817 s. Those are
session times; including measured bootstrap they are 450.733, 416.692 and 134.045 s.
There was one trial per mode, and the reuse trial executed zero fresh producers.
The [baseline review](../recovery-measurement-20261117/BASELINE_REVIEW.md) records
its identity and limits. Those historical validation savings are separate from
the three newly compared reporting tools and from recovering new source.

## Reproduction

Use the repository's configured core interpreter and normal sync/maintenance-claim
workflow, then run:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/toolchain-comparison-20261117/compare.py --output .local/toolchain-comparison-repeat --pairs 8
```

The harness writes full case reports and `results.json` under the supplied local
directory. It refuses candidate tool-source drift, input mutation, remote-ref
changes during execution and failed correctness checks. Later evidence or remote
snapshots may legitimately change results; their identities are recorded. A
changed workload requires a new reported comparison rather than overwriting this
saved result.
