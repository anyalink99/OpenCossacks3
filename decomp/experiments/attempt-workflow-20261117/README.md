# Attempt capture, compact evidence and investigation observations

This increment follows the [old/current comparison](../toolchain-comparison-20261117/README.md).
It adds producer-attempt capture, compact candidate output and an optional
investigation journal, and exposes existing batch measurement through the main
entry point. Strict verifiers, frozen proofs and source-credit rules are unchanged.

## Capture every new probe in a declared workload

Adapt [capture.example.json](capture.example.json) once for the workload. Enumerate
the actual draft/includes, compiler configuration, compiler/profile/library
evidence and relevant producer/checker dependencies. The example is incomplete;
the wrapper does not certify dependency closure. Inputs are repository-relative
files; outputs must be under `.local`. Declare one `report` output for automatic
per-body diagnostics. Use the resulting spec on every probe:

```powershell
python tools/recovery.py run --claim CLAIM_UUID --capture-spec .local/new-batch/capture.json -- python PATH/producer.py
```

The unchanged claim guard runs first. Capture then locks declared output paths,
snapshots inputs, records previous output identities, executes the producer once,
saves stdout/stderr and available outputs, and returns the producer exit code.
There is no extra compilation, retry or proof. Missing required inputs prevent
launch but still produce a manifest. Optional inputs may set `"required": false`;
their absence remains a gap. Missing outputs and changed inputs are explicit.

Each invocation creates `.local/recovery-attempts/ID/manifest.json`, content-hashed
copies, its spec and log. The manifest includes wrapper/executor hashes, timing,
copied-object byte count and before/after observations. Later build-file changes
do not alter the saved copies. Consumers verify their hashes. This is write-once
tool behavior with tamper detection, not signed or filesystem-enforced immutable
storage. A crash leaving only `started.json` is an incomplete capture. Artifacts
are deduplicated within an attempt, not across attempts; copying has a storage cost.

Unchanged outputs are preserved but excluded from association with the new
attempt. Created/changed means observed during the invocation, not independently
proved production or body ownership. Locks coordinate cooperating wrappers only.
External writers and undeclared dependencies remain outside the capture contract.

On Windows an owned [Job Object](https://learn.microsoft.com/en-us/windows/win32/procthread/job-objects)
contains the waiting helper before it can start the producer. Its descendants are
stopped on timeout/interruption and after the synchronous producer exits; this
route does not support background services. Snapshot reads exclude concurrent
writers using [CreateFile sharing rules](https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-createfilew)
and briefly wait for terminating processes' file handles to close. No process is
selected by a global name search. The lower-level wrapper accepts `--timeout`
when explicitly invoked through guarded `run`; ordinary capture adds no deadline.

### Preserve available bytes and CFG in new producers

Capture cannot recover local variables discarded by an exception. New producers
should start a fresh per-attempt failure report and call
`recovery_attempt.record_failure` before re-raising the original exception:

```python
try:
    patches = prove_body(...)  # Existing strict call, unchanged.
except (ValueError, AssertionError) as error:
    record_failure(failure_path, va=native_va, symbol=symbol, error=error,
                   pins=pins, compiled_va=compiled_va, code=compiled_bytes,
                   native=native_bytes, graph=compiled_graph,
                   native_graph=native_graph)
    raise
```

Supply only evidence already available at failure; omitted fields stay absent.
The hook does not establish bounds, build CFGs, infer bindings or prove code.
Do not append a new attempt to an old report merely because its native hash
matches. Frozen producers remain unchanged: their output image, MAP and log can
still be captured even when they emit no body report.

```powershell
python tools/recovery.py diagnose --attempt .local/recovery-attempts/ID/manifest.json --va 0xADDRESS
python tools/recovery.py catalog --evidence --va 0xADDRESS --attempt-archive .local/recovery-attempts/ID/manifest.json
```

Diagnostics use a fresh structured record when available and preserve its verdict.
Otherwise they show the process result, log and missing evidence; a process exit
does not become an invented per-body failure. A DLL alone supplies neither body
bounds nor a complete CFG. Declared compiler context is not independently resolved.
Old lost failure inputs remain unavailable.

## Compact first view, detail on demand

Ordinary catalog output is unchanged. `catalog --evidence` now defaults to compact
text. Machine consumers must explicitly request `--format json`; `Packet.query()`
still returns the same full JSON structure.

```powershell
python tools/recovery.py catalog --evidence --va 0x54EFE4 --attempt-report decomp/experiments/3ds-import-49/proof.json --save-evidence .local/selected-candidate.json
python tools/recovery.py catalog --evidence --va 0x54EFE4 --format json
```

Summaries retain exact versus overlapping acceptance, ledger-derived installation,
candidate versus established ranges, unavailable remote state, claims, ambiguity,
previous attempts and next missing facts. Bounded lists show total counts and
omitted-detail notices. `--save-evidence` saves every joined record, adds section
pointers to that exact snapshot and refuses to overwrite an existing file.

Use the ordinary catalog for screening, summaries for shortlisted candidates,
selected full sections for unresolved questions, and diagnostic text after a
rejection. Full JSON remains available. Summaries reduce display volume but still
construct the full packet; they are not a loading/cache optimization or a new
ownership/scheduling gate.

## Investigation timing and reviewed decisions

Prepare a fixed held-out case plan from
[investigation.example.json](investigation.example.json): actual context, concrete
input files and questions declared before starting, with assessment kept separate.
The already inspected comparison cases are not an unbiased new study.

```powershell
python tools/recovery.py investigate --journal .local/study/old-01.jsonl start --plan .local/study/plan.json --case held-out-01 --reviewer reviewer-A --variant old --sequence old-new --position 1 --familiarity unseen
python tools/recovery.py investigate --journal .local/study/old-01.jsonl tool -- python tools/recovery.py catalog --va 0xADDRESS
python tools/recovery.py investigate --journal .local/study/old-01.jsonl finish --decision .local/study/old-01-decision.json
python tools/recovery.py investigate --journal .local/study/old-01.jsonl review --assessment .local/study/old-01-assessment.json
python tools/recovery.py investigate --journal .local/study/old-01.jsonl report
```

Decision JSON has `answers` (a nonempty string for every question ID) and `evidence`
(repository-relative files). State unresolved answers explicitly. Assessment JSON
has `ratings` for those IDs, each `correct`, `incorrect` or `unresolved`, and its
supporting `evidence`. These are supplied judgments, not automatic semantic grading.
Plan, decisions and assessments are copied and hashed. Altered snapshots, changed
case inputs before finish and unfinished commands are refused.

Run the other variant with the same plan/case/reviewer and position 2, recording
actual familiarity. Reverse the sequence to `new-old` on other cases/reviewers.
Save JSON report outputs, then compare:

```powershell
python tools/recovery.py investigate compare --report .local/study/old-01-report.json --report .local/study/new-01-report.json
```

Comparison needs finished, reviewed pairs with matching inputs/plan and valid
actual order. It refuses duplicates, overlapping investigations and mixed plans.
Results retain wrong/unresolved judgments, familiarity, order, observed commands,
output bytes and elapsed time; presence of both orderings is reported separately.

Elapsed time uses a monotonic timer on the same host/boot and includes reading,
waiting and pauses. UTC audit duration is also retained. Clock resets are refused;
UTC/monotonic disagreement above one second excludes a comparison. This tolerance
detects gross clock changes, not subsecond accuracy. Command counts cover wrapped
top-level invocations, including failures and their output logs; other tool/API
calls are unmeasured. Model tokens/cost are not inferred from bytes. Costly producer
work belongs in the guarded batch route, not the investigation inspection wrapper.

## Measure the next actual recovery batch

`recovery.py measure` delegates to the existing [batch journal](../recovery-measurement-20261117/README.md).
Start before selection, register every intended candidate, retain failed attempts
and waiting, and finish against actual aggregate checkpoint evidence. Its hash is
a reference, not authentication of checkpoint success.

```powershell
python tools/recovery.py measure --journal .local/batch.jsonl start --name batch01 --variant current --family FAMILY --machine workstation-A --compiler-profile PINNED_PROFILE --workload CONNECTED_FAMILY --workers 1 --execution-mode fresh --observation basic
python tools/recovery.py measure --journal .local/batch.jsonl candidate --va ADDRESS --family FAMILY --source inspected --boundary proved --abi inspected
python tools/recovery.py measure --journal .local/batch.jsonl run --kind probe --claim CLAIM_UUID --capture-spec .local/new-batch/capture.json -- python PATH/producer.py
python tools/recovery.py measure --journal .local/batch.jsonl finish --checkpoint .local/checkpoint-receipt.json
python tools/recovery.py measure --journal .local/batch.jsonl report
```

Combined `run` measures one guarded invocation and captures that same attempt.
Batch timing includes guard/capture overhead; attempt timing separates producer
and capture duration. Existing `attempt`, `mark`, readiness/dependency and actual
usage receipts remain available. A producer exit does not infer each body's outcome.
Compare compatible batches under unchanged proof rules/settings and retain module
readiness and other useful work alongside installed unique source bytes.

## Validation

The [pilot](pilot.py) launches a synthetic producer, captures differing byte
fixtures and graphs with exit code 7, then diagnoses them after overwriting the
working output. It compiles or executes no native fixture. It also measures full
versus summary UTF-8 byte counts for six saved candidates and runs the affected
tests. See [saved results](results.json) for outcomes and hashes.

Recorded result: all **75 focused tests passed**. The same six candidate packets
produce 151,226 UTF-8 bytes in full JSON versus 5,586 bytes in compact text with
saved-detail links: **96.3% less displayed text**. This measures output volume,
not reading time, tokens or recovery speed. The synthetic rejection retains exit
code 7, both supplied graphs and two displayed differences after the working
output is overwritten; diagnostic status remains partial because its context is
explicitly synthetic/unresolved.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/attempt-workflow-20261117/pilot.py --output .local/attempt-workflow-repeat
```

Early tests exposed failed `taskkill` cleanup, an inherited log-handle closing
race and disagreement between wall-clock and high-resolution short timings. Owned
jobs, writer-excluding snapshots and consistent monotonic investigation timing
address those failures. Timeout tests include a descendant process. No frozen
verifier was rerun or modified. Actual investigation-study and recovery-throughput
results remain pending; the fixtures establish tool behavior, not acceleration.
