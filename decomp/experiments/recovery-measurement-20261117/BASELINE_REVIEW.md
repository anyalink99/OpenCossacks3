# Measurement baseline review

Step 1 of the toolchain implementation sequence, 17 November 2026. Review base:
`0156ba19f8e55f2a05dbb1aed288a2df50e561fb`. This is measurement maintenance; candidate
reporting, failure diagnostics and module inventory are subsequent steps.

## Evidence available

The inspected frozen [Process123 benchmark](../validation-process-123/benchmark.json)
has SHA256 `44ede032b573726e67a6079b44f750c901c456efa0cdbaf8dc517fa535624e43`.
It records four unchanged accepted verifier jobs, two workers, detailed profiling,
the same input/environment identities and one controlled trial per mode at
`eda304eafb8c281c43a974854dc5649c404858fc`.

| Mode | Session seconds | Bootstrap plus session seconds | Fresh / reused proofs |
| --- | ---: | ---: | ---: |
| Fresh checkouts | 425.314 | 450.733 | 4 / 0 |
| Pool, cold certificates | 381.140 | 416.692 | 4 / 0 |
| Pool, exact-input reuse | 107.817 | 134.045 | 0 / 4 |

The cold pooled sample is 10.4% shorter in session time. No mode adds source
credit. The reused run avoids four producer executions; it is not evidence for
faster reconstruction of new code. The cold pool enabled resumption but actually
reused zero certificates: observed outcomes matter more than the option name.

Setup, input scans and proof processes merit investigation. Their recorded worker
spans overlap; summing them would overstate wall time. One trial cannot establish
variance or a universal bottleneck. These saved results were inspected, not rerun.

The reviewed tracked evidence does not establish a comparable end-to-end baseline
for new candidate selection through source acceptance and aggregate checkpoint.
Diagnosis time, tool-call effort, model usage, CPU/RAM and observation overhead are
not established by this validation-only benchmark. Missing observations remain
unknown rather than becoming zero or estimates.

## Measurement defects corrected

| Previous behavior | Current behavior |
| --- | --- |
| Finished report used the current ledger, so later work changed historical throughput | Capture and hash final ledger bytes at finish; read only that snapshot for a completed new journal |
| Global accepted growth could look like one batch's output | Preserve global delta but separate selected, installed and unselected code; compare selected installed throughput |
| Comparison grouped by variant even with different environments | Require matching recorded workload/environment/execution context and reject missing context |
| Repeating a report could inflate the sample count | Reject repeated paths and repeated run identities |
| Comparison displayed a median without spread or individual identities | Include min/max, individual wall times, code/report identities and unobserved time |

The tool remains optional. It does not alter guards, proofs, caches, manifests,
ledgers or acceptance rules. Its selected output is code-ledger based, not complete
whole-image source accounting. Source-data and installation of old accepted code
must be tracked separately; a zero new-code rate need not mean useless work.

## Minimal protocol for the next steps

1. For the candidate-report pilot, choose a small saved case set before measuring:
   include success, failure, ambiguous/shared identity, off-index evidence and a
   stale/missing input. Save case/input hashes and the expected decision. Do not
   invent missing archives merely to fill a category.
2. Record elapsed evidence-inspection time and the resulting correct/incorrect or
   unresolved decision for the existing workflow and the new report. Record tool
   calls only where captured. Rendering time alone does not measure investigation.
   Counterbalance case order where possible; repeated exposure creates familiarity.
3. For deterministic infrastructure work, start with three paired trials on the
   same jobs and machine, with unchanged worker/profile/observation settings.
   Report all results and median/range; expand only if variation obscures a decision.
   Separate fresh execution and exact-input reuse.
4. For the next separately authorized recovery batch, start the journal before
   selection, register candidates and include failures, waiting and integration.
   Finish against the actual checkpoint evidence. Compare several similar families;
   candidate-strategy comparisons remain descriptive because jobs differ.
5. Prefer basic observation for normal work. Run detailed profiling only for a
   stated gap. When instrumentation changes, measure its own overhead on the same
   bounded task before attributing a difference to the optimization.

Do not rerun all historical verifiers or perform source recovery to populate this
review. Optional phase labels are not new admission gates. Existing Process123
records producer counts and expensive internal phases; reuse those records before
adding telemetry. Manual cache labels and evidence-file hashes are not authenticated
proof of reuse or checkpoint success.

## Validation and decision

Focused measurement tests exercise final-snapshot stability and tampering,
unselected ledger growth, accepted versus installed output, mismatched/unknown
comparison context, duplicate reports, interruption, elapsed-time validity and
existing guard forwarding. The suite needs no compiler, game process or network.
All 12 tests passed under the measurement maintenance claim using
`python -m unittest discover -s decomp/experiments/recovery-measurement-20261117 -p test_recovery_measure.py -v`.
Documentation links and whitespace checks also passed. No historical native suite
or full EXE build was needed for this optional reporting-only change.

Keep these changes because they correct demonstrable measurement errors, not
because they accelerate recovery directly. No new throughput or profiling-overhead
claim is made. The next implementation step is the bounded candidate report;
cache changes, concurrency tuning and broader diagnostics remain unimplemented.
