# Process123: measured recovery workflow

This is tooling maintenance, **zero source credit**. Native image/index, source
admission, complete Pascal/MAP/CFG/ABI/relocation/replay checks and frozen reports
are unchanged. The current installed code/data and ledger are unchanged.

## Five implemented changes

1. Early preflight runs the unchanged historical-tree, expanded-manifest,
   ownership/ledger and pin audit before workers. It refuses source-adjacent JPEG
   outputs without deleting them, and compiles a real deep-path Delphi fixture
   with an explicit relative `uses ... in '../../units/...'`. Canonical build and
   benchmarks use clean owned snapshots and the same raw Git environment.
2. Successful strict verifier results can resume from authenticated Cache54
   certificates. They retain actual Pascal, full MAP, x86 image and frozen CFG
   proof artifacts, plus output logs. A log or matching shape alone is insufficient.
   Native/index, complete committed snapshot/HEAD/base, verifier pins, Python and
   environment, driver version, worker path and pipeline/profile mode are keyed.
   Changed inputs or corrupted artifacts cause a fresh execution. This first
   version is deliberately conservative: unrelated commits also invalidate the
   certificate. Reuse is reported separately from fresh execution. Current input,
   ownership/ledger and full-EXE checks still run at each aggregate checkpoint.
3. `pipeline.py` calls the actual producer once, then gives that fresh result to
   the unchanged full verifier in the same process. Inputs are checked around the
   handoff and after verification. A second producer request, stale inputs or
   unresolved candidate is refused. `--freeze` refuses an existing frozen report;
   `--install` delegates to the existing installer. Ledger registration and manifest
   packing remain separate protocol steps. Pipeline success itself grants no bytes.
4. `triage.py summary` emits only result counts and relevant failure fields.
   Append-only deferred notes record the missing fact and evidence hashes.
   `gate` refuses the same evidence, while changed bytes merely permit reconsideration:
   they do not establish ABI/ownership. Environment comparison prints changed
   variable names and never values; it does not relax the existing cache key.
5. A bounded pool of1..4 owned worker checkouts is available alongside fresh
   per-script checkouts. Each job gets fresh owned outputs and isolated Python
   bytecode; actual tracked input bytes and pins are checked before/after.
   Dirty/foreign workers are refused, never reset/stashed. No installed game is
   involved. Timings separate checkout/setup, hashing, proof execution, archive,
   preflight, canonical image and final audit. Optional detailed observation records
   PE/JSON parsing, reads, one-shot hash construction and DCC wall time without
   changing results. These are inclusive wall spans, not CPU/RAM/cost measurements.

The whole installed tree still needs an authenticated canonical full EXE with
whole-file byte equality and current ledger. Metadata preservation is never
represented as executing historical suites. Neither cached proof nor a fixture
establishes source-edit or engine behavior readiness.

## Commands

Use the configured interpreter, sync and a maintenance/resource claim. Do not
nest a second guard inside `recovery_measure.py run`: that command already guards.
The standard `tools/recovery_fast_validate.py` entry routes sharded manifests here.
`Repository.validate/publish` and its claim ownership are unchanged.

```powershell
python tools/recovery.py run --claim MAINTENANCE_UUID -- python decomp/experiments/validation-process-123/test_process.py
python tools/recovery.py run --claim VA_UUID -- python decomp/experiments/validation-process-123/pipeline.py --verify decomp/experiments/YOUR_BATCH/verify.py --record .local/pipeline-result.json
python decomp/experiments/validation-process-123/triage.py summary .local/YOUR_BATCH/draft-proof.json
python decomp/experiments/validation-process-123/triage.py defer --journal .local/deferred.jsonl --va 00520000 --reason "frame ABI mismatch" --needed "independent parameter-home evidence" --evidence decomp/experiments/YOUR_BATCH/ownership.json
python decomp/experiments/validation-process-123/triage.py gate --journal .local/deferred.jsonl --va 00520000 --evidence decomp/experiments/YOUR_BATCH/ownership.json
```

Benchmark inputs must first be committed. The benchmark creates a fresh owned
snapshot automatically; it preserves ignored outputs in the user's main checkout.
Use **short** storage roots: the existing D7 storage guard remains in force.
Use identical script sets, HEAD, workers, environment and profiling options.
Fresh/pool comparison uses `--no-resume`; a separate warm run tests certificate
reuse. Do not add their overlapping phase totals or attribute all session gaps to
idle time. Benchmark certificates have zero additional ledger credit.

```powershell
python tools/recovery.py run --claim MAINTENANCE_UUID -- python decomp/experiments/validation-process-123/runner.py benchmark --storage C:/cossacks-deep/.local/b1a --worker-mode fresh --no-resume --workers 2 --script decomp/experiments/tx64-widths-20261117/verify.py --script decomp/experiments/ds-class-program-construction-20261117/verify.py
python tools/recovery.py run --claim MAINTENANCE_UUID -- python decomp/experiments/validation-process-123/runner.py benchmark --storage C:/cossacks-deep/.local/b1b --worker-mode pool --workers 2 --script decomp/experiments/tx64-widths-20261117/verify.py --script decomp/experiments/ds-class-program-construction-20261117/verify.py
```

Repeat the pool command at exactly the same inputs to test resumption. For a
meaningful worker-reuse comparison supply more scripts than workers. `report.py`
compares captured JSON trial reports and refuses to imply a universal multiplier.

The previous Catalog122 inherited-addition exemption now expires when its files
appear in the accepted base: they become ordinary protected historical inputs.
The original Catalog122, Manifest121, Fast119 and all body checkers stay unchanged.

## Controlled result on17 November2026

[Frozen measurements](benchmark.json) use HEAD `eda304ea`, the same environment,
two workers, detailed observation and four unchanged accepted verifiers: widths,
class/program constructors, array constructor and prepared-state encoding.
Their complete strict checks pass; they add zero ledger bodies/bytes.

| Mode | Benchmark session | Serial measured bootstrap + session | Fresh / reused proofs |
| --- | ---: | ---: | ---: |
| Four fresh checkouts |425.3s|450.7s|4 /0|
| Two pooled checkouts, cold certificates |381.1s|416.7s|4 /0|
| Same pool, exact-input certificates |107.8s|134.0s|0 /4|

The cold pool reduced session wall by10.4% in this one sample. Resume avoided
all four verifier/producer executions; preflight including its small smoke compile
and complete parent-input audits still ran. This is not a claimed multiplier for
an entire recovery session or for different candidate families.

The initial trial found no cold-pool gain:432.2s fresh versus433.0s pooled.
Two duplicate same-HEAD scans consumed61.1 inclusive worker-seconds. The corrected
implementation executes setup from the already audited parent, then performs
the full worker input hash before the verifier and again after it. Old-HEAD
workers still get a full check before checkout. No dirty worker is reset, and
no source checker or input comparison is weakened.

Detailed evidence separates PE/JSON/read/hash and compiler spans. For example,
the initial width fixture's DCC transport/process was0.30s; PE parsing0.008s,
JSON parsing4.0s and one-shot SHA construction7.3s. These overlapping observations
show why replacing the compiler was not the first optimization. CPU/RAM/API-cost
were not measured. Full logs, binary/MAP/Pascal archives and authenticated entries
remain in owned ignored `.local/` state; benchmark.json preserves the summaries.
