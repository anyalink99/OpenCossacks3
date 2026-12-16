# Measuring Recovery Speed

This optional utility supports choosing process improvements. It does not alter
the recovery guard, proof checkers, game sources, ledger, or acceptance criteria.
Keep the journal, baseline ledger snapshot, and reports inside your checkout's
gitignored `.local/`. It does not require historical pilot-build/behavior phases
for a byte-exact batch.

Review and current comparison contract: [measurement baseline review](BASELINE_REVIEW.md).
The review changes only this optional measurement utility; source acceptance and
validation remain owned by the recovery workflow.

The [follow-up workflow](../attempt-workflow-20261117/README.md) exposes these
commands as `python tools/recovery.py measure ...`. Its `run --capture-spec SPEC`
measures and archives the same guarded producer invocation without repeating it.
`recovery.py investigate` separately records bounded evidence-inspection cases,
their decisions and later review; it does not substitute for actual batch timing.

## What Is Measured

The unit of comparison is **one coherent batch** from selection start to shared checkpoint.
Time includes failed probes, integration, and waiting. Start a separate journal
per batch rather than resetting the timer after the first match.

| Level | Data | Source |
| --- | --- | --- |
| Candidate | VA, family, Pascal source, boundary/ABI status, outcomes, and refusal reasons | `candidate`, `attempt` |
| Stage | Selection, ownership, ABI, source, probes, proof, integration, checkpoint, analysis | `mark`; gaps over five minutes without a command/mark are reported separately |
| Command | Kind, duration, exit code, cache hit/miss/none | `run` via existing `recovery.py run --claim` |
| Batch | Wall time, new unique full and indexed bytes, bodies | Snapshot and current `recovery/accepted.json` |
| Independence | Closed/open native dependencies, source-edit and runtime levels | `dependency`, `readiness` with evidence hash |
| Resources | Tokens, CPU, peak memory, and API cost when measured | `usage` with source report file; missing value means "not measured" |

`match` is only a probe outcome. A new VA enters the numerator only once it appears
in the accepted ledger. The tool also reports how many new bodies are wired into
`recovered/project.json`; an experimental proof and an installed body are distinct.
`finish --checkpoint` records the **hash of the supplied report**, but does not
authenticate its success: reading the guarded receipt itself remains mandatory.

## Usage

After standard `sync` and shared claim, before selecting candidates:

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl start --name batch01 --variant baseline --family camera --machine workstation-A --compiler-profile delphi7-pinned --workload camera-connected-family --workers 1 --execution-mode fresh --observation basic
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl mark --stage ownership
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl candidate --va 007A6430 --family camera --source inspected-pascal --boundary proved --abi inspected
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl mark --stage probe
```

For expensive commands use `run`, which forwards through the standard claim guard.
`--kind` labels describe the measurement and do not replace result verification.

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl run --kind compile --claim CLAIM_UUID -- python PATH/build.py
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl attempt --va 007A6430 --outcome refused --reason "Observed ABI mismatch; caller evidence needed"
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl mark --stage proof
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl report > .local/measure-batch01-report.json
```

When working longer than five minutes without a command, repeat `mark` for the current stage.
`mark --stage ownership --va VA` additionally attributes the next time interval
to a single candidate; without `--va`, time stays shared at the family level. Do not
split group time across VAs retroactively.
Record pauses with `mark --stage pause`. An interrupted command remains in the report as
`interrupted_runs`; never present a partial output file as a completed run.
Set `--cache hit|miss` only from the actual canonical cache outcome; otherwise
leave `none`. These labels are operator-declared, not cache-authenticated.

For a closed dependency or achieved readiness stage, pass an existing evidence file:

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl dependency --name camera-EPSILON2 --status closed --evidence decomp/recovered/SOURCE_DATA.md
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl readiness --stage source-edit --status passed --evidence PATH/edit-report.json
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl readiness --stage engine-runtime --status pending
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl usage --metric input-tokens --value 12000 --evidence .local/actual-agent-usage.json
```

After actual guarded validation of the final HEAD and inspection of its receipt:

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl finish --checkpoint PATH/guarded-receipt.json
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl report > .local/measure-batch01-report.json
```

`PATH/guarded-receipt.json` above is an example: supply a real file from the
current validation route. `finish` rejects incomplete commands, altered historical
ledger intervals, or changed native image/index. Entries are append-only; to correct
an operator label, append a new entry of the same kind.
`12000` above is syntax-only; use the real counter from the cited evidence rather
than estimating tokens from text length. The report takes maximum peak memory across
observations and sums all other resources.

## Comparison and Decision

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py compare --report .local/measure-batch01-report.json --report .local/measure-batch02-report.json
```

Compare batches within the same category: family, candidate size, source availability,
ABI maturity, machine, compiler/profile, and proof rules. Record the process version
in `--variant` and change one improvement at a time. For caching, a direct test on
identical pinned inputs in a separate owned snapshot is valid. For selection strategies,
candidates differ, so batch comparisons remain descriptive.

The primary comparison metric is new unique full bytes of selected candidates
installed by batch completion per hour of wall time
(`selected_installed_full_bytes_per_hour`). Total code-ledger growth is reported
separately so changes outside selected VAs are not credited to the batch.
Alongside it, inspect the share of selected VAs reaching the ledger, attempts and
deferrals, per-stage and per-operation time, unobserved time, installed bodies,
closed dependencies, and actually passed edit/runtime stages. Zero byte gain while
closing an important dependency can still be valuable; byte growth without module
readiness does not prove practical improvement. A single batch does not prove speedup.

## Stable reports and compatible comparisons

New journals use schema 2. `start` captures the exact baseline ledger bytes;
`finish` captures a sibling `.final.json` and records its hash. A finished report
reads that snapshot even if the current ledger has advanced. Missing or changed
snapshots fail explicitly. Keep journal, baseline and final snapshot together.
The checkpoint hash is still only a reference: the tool does not authenticate a
guarded receipt or grant acceptance.

`batch_scope` separates newly accepted selected code, its installed subset and
unselected ledger growth. Selection is declared by the operator, not an exclusive
authorship proof. Register all intended candidates before attempts; unregistered
additions remain visible but excluded from the selected throughput. This metric
does not count source-data or the later installation of previously accepted code.
Continue reporting dependency closures and readiness alongside code throughput.

`compare` requires finished schema-2 reports, frozen final ledgers, positive elapsed
time and no interrupted runs. It refuses duplicate runs and mismatches in family,
workload label, binary/index, machine, compiler profile, platform/Python, worker
count, execution mode and observation level. `unspecified` context is refused.
Labels must describe the actual run; they do not prove equal candidate difficulty.
Use stable machine labels so repeated measurements can be compared.

Variants express the one process change being studied. Results retain individual
wall times and identities plus median/min/max rates, unselected additions and
unobserved time. Fresh and reused runs cannot silently share a comparison. For a
deliberate worker-count/cache-mode experiment, use Process123's separate benchmark
reporting route and explicitly describe that changed dimension.

Schema-1 journals remain readable, but their live final-ledger reports are not
eligible for the new comparison. Do not fabricate missing historical metadata or
rewrite old observations. Existing archived reports remain historical evidence.

Make adoption decisions only after several comparable batches and confirming that
mandatory Pascal/MAP/CFG/ABI/relocation/replay, ownership, ledger, and full EXE
checks pass with unchanged strictness. A measurement report accepts nothing by itself
and does not replace [CONTRIBUTING.md](../../../CONTRIBUTING.md) or [VALIDATION.md](../../../docs/VALIDATION.md).

Focused unit tests without native compiler or network:

```powershell
python -m unittest decomp/experiments/recovery-measurement-20261117/test_recovery_measure.py -v
```
