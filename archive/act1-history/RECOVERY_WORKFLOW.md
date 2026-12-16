> **Historical Act 1 Archive:** This document is preserved for historical reference; current repository layout and documentation live in the root [README.md](../../README.md) and [docs/](../../docs/).

> [!NOTE]
> **Act 1 Historical Archive — Retired Operational Workflow**
>
> **Act 1 is complete (`100.000%` DRM-free `cossacks.exe`, `5,621,248 / 5,621,248` bytes).** The multi-agent `recovery-coordination` protocol, shared `claims.json` reservations, and guarded `main` publication windows documented below are **retired** and preserved strictly as historical record.
>
> For current **Act 2** engine development, build instructions, and Act 1 reference verification, see:
> - [`README.md`](README.md) — project overview & quickstart
> - [`PROGRESS.md`](PROGRESS.md) — live Act 2 milestones & metrics
> - [`docs/BUILDING.md`](docs/BUILDING.md) — Win32 (`DCC32.EXE`) & Win64 (`FPC 3.2.2 + LCL`) build and testing guide
> - [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md) — frozen Act 1 proof archive & `< 1 s` verifiers
> - [`AGENTS.md`](AGENTS.md) — current Act 2 contributor & agent rules

# Recovery workflow with bounded discovery

Use the recovery skill, current user scope and shared sync/claim/run protocol.
This guide adds operational limits; it never grants source credit or permission
to change the installed game. Machine-specific launchers, environment/locale
profiles, paths, diagnostics and journals belong only in Git-ignored `.local`.

## Default for exact source recovery (15 November 2026)

For new byte-preserving Pascal coverage, follow the fast mode in AGENTS.md and
CONTRIBUTING.md. This section overrides older mandatory per-batch pilot/phase and
full-history gates below. Keep all frozen tools and their original contracts;
do not fabricate successful pilot events to satisfy an old wrapper.

Use a connected family, one initial source probe and one fact-based correction.
Keep full fresh new-body Pascal/MAP/CFG/ABI/replay and native ownership evidence.
Do not repeat unchanged historical suites, negative matrices, full EXE builds or
behavior demonstrations per function. Group compatible accepted candidates into
one carrier/proof/claim when practical; preserve prior frozen modules unchanged.

When inspecting several known addresses, pass them together to
`python decomp/experiments/recovery-throughput-20261118/catalog_batch.py 0x42ee54 0x42ee60`.
It reads the catalog, ledgers and last-fetched claims once and returns one
evidence report per address in input order. Use `--format json` for full records.
Use the ordinary sync and claim procedure before selecting work.
[Measured preparation and guarded-run times](decomp/experiments/recovery-throughput-20261118/README.md).

Avoid double compilation merely to run both freeze and default. Retain one real
fresh proof-producing execution; a candidate-only freeze is not a passed proof.
For an aggregate checkpoint, the supported route checks only newly introduced
obligations relative to captured remote main, protects old inputs/assignments,
and performs one cached whole-image equality check plus ledger. Raw old logs
are not authenticated execution receipts. A missing receipt never silently skips
a new obligation or triggers every historical suite.

Run edit/runtime tests for actual behavior/data/ownership changes or a concrete
concern that static exact proof cannot settle. A shared checker/toolchain/index
change invalidates the affected evidence and needs correspondingly wider checks.
Document untested edit/runtime stages as pending. The exact-source coverage
milestone does not establish a standalone or fully editable subsystem.

Current command (one shell line):
`python decomp/experiments/validation-fast-119/runner.py validate --claim CLAIM --cache OWNED_CACHE --workers 4`,
then `python tools/recovery.py publish --claim CLAIM`.

## Historical phase instrumentation

For optional throughput measurement without selecting the historical pilot gates,
use [the separate measurement journal](decomp/experiments/recovery-measurement-20261117/README.md). It records
candidate attempts, guarded command durations and accepted-ledger deltas, and
does not change the current fast acceptance route.

The existing wrapper below is optional for fast exact recovery. Use its full
phase contract only when that operational workflow is explicitly selected.

For new recovery batches, use the [candidate/session workflow](#candidate-session-workflow)
below around the existing phase wrapper. It adds per-VA attempt limits and time
accounting; the phase wrapper alone cannot stop successful commands that merely
produce more nonmatching drafts.

Before a new batch, start the overall task timer and a phase journal:

    python tools/recovery_task.py start --kind recovery --name BATCH

Run phase commands through this wrapper, which invokes the original claim guard:

    python tools/recovery_task.py run --claim CLAIM --phase discovery --label CANDIDATE -- python PATH/cheap_probe.py

Discovery commands have a hard20-minute limit; timeout stops only their owned
process tree. Use15-20 minutes for the initial feasibility decision. Two failed
or timed-out discovery commands block further discovery until a recorded
`decision --family PRODUCTIVE_FAMILY --reason REASON`. An apparently successful
command that yielded no viable candidate must be recorded with
`abandon --label CANDIDATE --reason REASON`; it counts toward the same limit.
The one-hour no-growth gate blocks further discovery/recovery until a recorded
continuation/change-of-approach decision.
An apparently successful
probe is only feasibility evidence; source credit still requires the full ledger
and independent proofs. Do not spend hours on a direction without complete MATCH
or a concrete, recorded path to it. A recorded decision is the agent's routine
implementation choice and does not require another user confirmation.

Before scaling, execute successful `pilot-proof`, `pilot-build` and
`pilot-behavior` phases on a small connected sample. These are the actual strict
proof, full EXE build and owned behavior commands. The wrapper blocks `recover`
until all three commands succeed. The phase gate is an operational aid, not a
replacement proof or a security certificate. Preserve all usual negative tests.

Use `recover`, `proof`, `integrate`, `validate`, `cleanup` for the remaining
commands. `progress --indexed-bytes N --evidence PATH` records an evidence hash;
the number is journal data, never accepted-ledger credit. Run `status` and read
the phase journal when reporting progress. If an hour passes without accepted
growth, change approach or explicitly record why ongoing connected proof work
justifies continuing. Do not quietly continue unproductive discovery. Use
`--kind maintenance` for tooling tasks with zero expected source growth.

The ignored JSONL journal records phase starts, elapsed time, actual exit status,
timeouts, decisions and command fingerprints. It does not store environment
values. Keep the overall `.local/task-times.tsv` row too; close it only after a
successful guarded validation of the exact clean final HEAD. Report useful work,
failed attempts and validation separately. `report` sums durations by phase,
shows failed attempts/current work and explicitly exposes unattributed wall time.
`finish` closes the phase journal. State writes are atomic; existing foreign
journals/profiles and mismatched state files are refused before writing.


## Candidate session workflow

First sync the accepted ledger and claims, then filter the existing local catalog
against that state. Do not repeat a global scan merely to choose the next batch.
Choose one connected class/API family and inspect its methods in order. Inspect
callers, VMT slots or exports before generating source: argument widths/types,
register/stack passing, record-result convention, managed lifetimes and ownership
must be understood. For example, a stream parameter must not be guessed to be a
filename, and a record return must not be guessed to be an explicit output pointer.
The local ABI note records these facts; it is not an ABI proof.

Try two or three representative bodies before generating hundreds of drafts.
Reuse a proven source/checker pattern across compatible methods. Keep functions
requiring a new analyzer, unresolved ABI or prolonged register-allocation research
in a deferred list with a concrete reason; continue with another connected group
within the authorized scope. A small byte difference does not imply a cheap fix.
Do not repeat full context reads when a candidate note already captures the facts.

Use explicit ignored paths (one session per task, commands from its worktree):

```powershell
python tools/recovery_task.py --journal .local/phases.jsonl start --kind recovery --name BATCH
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl start --name BATCH --phase-journal .local/phases.jsonl
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl focus --stage select --family FAMILY
```

Create `.local/abi.json` with the actual unaccepted candidate VAs and inspected
evidence. This example is a template, not evidence for address `00401000`:

```json
{
  "schema": 1,
  "vas": ["00401000"],
  "basis": "caller",
  "references": "Concrete caller VA and instructions establishing this contract",
  "parameters": "Actual types, widths, registers/stack and managed lifetimes",
  "result": "Actual result type and return convention, or void",
  "ownership": "Actual ownership of arguments, results and Self",
  "unknowns": []
}
```

`basis` may be `caller`, `vmt` or `export`. Keep unresolved questions in
`unknowns`; such candidates are not ready for compilation. Repeated `--va` selects
a compatible group for one compilation; individual compilation is not required.

```powershell
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl candidate --va 00401000 --abi .local/abi.json
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl focus --stage edit --family FAMILY
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl run --phase discovery --claim CLAIM --hypothesis "Concrete typed-source hypothesis" --label SAMPLE -- python PATH/cheap_probe.py
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl outcome --report .local/candidate-results.json
```

The supervisor delegates to the unchanged `recovery_task.py` and original claim
guard. All existing discovery/pilot/no-growth gates still apply. Scaling uses
`--phase recover` after the existing pilot-proof/build/behavior phases succeed.
`outcome` reads a complete unique partition of selected VAs from `results` or
`functions`: status `MATCH`/`full_pascal_exact`, or `REFUSED` with a reason.
Unrelated historical rows are ignored. Exit zero alone never means a match.
Reported matches still require normal strict Pascal/MAP/CFG/SEH/relocation proof,
negative tests, integration, full EXE and ledger acceptance; this tool grants zero
source credit and no additional authority. Candidate bytes, reported matches and
accepted indexed bytes are three different quantities.

For each VA and ABI contract, stop after three source variants or 20 minutes of
analysis/edit/discovery/recover wall time, including time between commands:

```powershell
python decomp/experiments/recovery-productivity-89/session.py --journal .local/work.jsonl defer --reason "Specific blocker and evidence needed to return"
```

Reselecting the same VA, renaming a family or formatting the ABI JSON does not
reset the count or reopen a deferred candidate. Only changed ABI facts plus
`candidate ... --new-facts "What the new caller/VMT/export evidence establishes"`
start another budget epoch. Do not alter notes merely to bypass a limit. These
are operational defaults, subordinate to explicit user scope; they are not proof
rules. A routine decision to defer and continue requires no user confirmation.

Change `focus --stage analyze|edit|docs|coordination|pause --family FAMILY` when
the work changes; refresh the same focus while work continues, about every five
minutes, alongside the progress update. Never write another session command while
`run` owns its journal. Record pauses honestly. `report` shows stage/family wall
time, attempts, pending outcomes and deferred reasons. Noncommand gaps over five
minutes are explicitly unobserved, not retrospectively labelled analysis; this
is declared wall time, not CPU time or measured human effort. The overall task
timer still starts before setup and ends after final validation; it may include
time before session instrumentation began.

The append-only journal is the state; no mutable state snapshot can overwrite
newer events. A kernel lock rejects concurrent writers and is released on process
death; leave its persistent `.lock` file in place. An interrupted probe consumes
an attempt and has no successful outcome. Before resuming, establish that its
owned command tree has ended, then explicitly defer incomplete work. Never infer
success from an existing output file or terminate unrelated processes.

Accumulate connected proven code toward the agreed 50-100 KB batch, extending to
100-200 KB only while the same productive family continues. These are planning
targets, not credit guarantees: close a coherent smaller batch if it avoids
hours of speculative matching. Check changed bodies while editing, preserve
successful proof artifacts locally, and perform one common validation of the
exact final HEAD per logical batch. Do not rerun unchanged historical subsystems
or rebuild the full EXE per tiny method. The authenticated validator decides
safe historical reuse; never bypass obligations or automatically run `--certify`.

Finish with `report`, then `finish` after the successful guarded final validation;
also close the original phase journal and task-times row. Report elapsed time
before coverage percentages, accepted bytes per hour, deferred work and genuinely
unobserved time. Measure throughput on the next recovery batch before claiming a
speedup. Tooling-only work uses `--kind maintenance`, unchanged source coverage
and the existing maintenance validation route. Regression evidence for the
supervisor is in `decomp/experiments/recovery-productivity-89/`.

## Validation

Historical baseline95 route: `python decomp/experiments/validation-baseline-95/runner.py validate
--claim CLAIM --storage OWNED_STORAGE --cache OWNED_CACHE` (write on one shell
line). This preserves checkpoint87/policy80 and every mandatory verifier while
routing only the current complete baseline through the authenticated canonical
cache. Use --maintenance only for unchanged installed source/accounting accepted
in remote main. The old tools/recovery_validate.py route remains for historical
compatibility; do not edit its frozen implementation to enable caching.

The versioned opt-in runner is `tools/recovery_flow.py`. Configure and invoke it
through the existing local sealed environment launcher; do not recapture locale
or environment casually. The original `tools/recovery_fast.py` and every old
checker/frozen report remain available and unchanged.

    python tools/recovery_flow.py check --cache LOCAL_CACHE
    python tools/recovery_flow.py pilot --cache LOCAL_CACHE --storage OWNED_STORAGE --script decomp/experiments/audio-loader-62/edit_demo.py --script decomp/experiments/environment-colours-62/edit_demo.py
    python tools/recovery_flow.py validate --claim CLAIM --cache LOCAL_CACHE --storage OWNED_STORAGE --workers 2

Use guarded `run` for check/pilot commands. `validate` uses the original guarded
protocol, exact clean HEAD, current upstream/claim, four commands and complete
obligation accounting. Pilot results explicitly have `complete=false` and cannot
serve as validation receipts. The frozen maintenance proof is checked fresh too.

One archive of the exact current Git HEAD feeds independent full snapshots.
Mutable inputs and generated outputs are never shared between verifiers. Archive
integrity, member bounds and links are checked; every snapshot is removed in
`finally`, on success or failure. Logs, output hashes and progress remain in
ignored `.local/flow63-*`. Only snapshots owned by this run can be removed;
unknown/linked directories are refused. The archive is removed at run completion.

Disk requirements are computed before history/build work and checked again
before extraction: a30-GiB floor, archive size, concurrent snapshot count,
compiler/build allowance and reserve. At most two snapshots are live. Disk space
can still be consumed by external programs; low-space failure must never produce
a successful receipt. Interrupted cleanup does not authorize arbitrary deletion.

Six pinned62 edit demos receive separate stable workspace namespaces through an
explicit builder-service adapter. Their actual `__file__`, original `run` code,
complete full-EXE/CPU logic and frozen comparisons are retained. Only workspace
roots/locks differ; authenticated compile/assembly/baseline artifacts remain
shared through the unchanged cache54 store. Original checker and legacy builder
code objects are audited. Changed audited scripts/proofs are refused against
immutable Git blobs, not merely a mutable hash registry.

Resource conflicts are scheduled before process launch. Independently pinned
obligations can run concurrently; unknown or dynamically unmodelled resources
run exclusively through their original CLI. Every required obligation executes;
new verifier results are not cached. Historical epoch53 remains unchanged, with
the original authentication, preservation and environment checks. A new epoch or
additional adapter requires a separate versioned audit. Never silently promote a
partial/failed result, waive a negative test or weaken Pascal/MAP/CFG/SEH/HIGHLOW.

## Separately audited epoch62

`tools/recovery_epoch.py` is an additional opt-in route; it preserves the original
53 certificate and every old script. Its immutable base is recovery62 commit
`fab1b2ddee30237da6d6b3e9df327244bba51c12`. An immutable Git snapshot is checked
against every actual blob before loading its output-role contract. Current old
source/checker/frozen evidence, project layer prefix, accepted intervals, binary,
index, denominator and verifier assignments must be preserved. Old compiler and
checker directories cannot gain shadow inputs. Typed generated outputs remain
separate from immutable inputs. Runtime/tool/reference inventories and the sealed
environment are still exact cache inputs. Machine-local values never enter Git.

    python tools/recovery_epoch.py audit --cache LOCAL_CACHE --storage OWNED_STORAGE
    python tools/recovery_epoch.py validate --claim CLAIM --cache LOCAL_CACHE --storage OWNED_STORAGE --workers 2 --certify
    python tools/recovery_epoch.py validate --claim CLAIM --cache LOCAL_CACHE --storage OWNED_STORAGE --workers 2

The first certification explicitly executes the complete current graph, including
all28 post53 obligations fresh, original authenticated53 history, the new audit
verifier, exact full baseline and ledger check. Only a complete successful
in-process execution with identical before/after source/runtime contexts can
create the original store's authenticated `history62` certificate. An existing
plain JSON receipt, benchmark or partial pilot cannot create it.

Warm reuse freshly validates source/runtime preservation and the complete
authenticated certificate. All current obligations outside the immutable37-script
base remain fresh, including this maintenance verifier and new recovery code.
New proof reports cannot be assigned to historical verifiers to hide new work.
Corrupt/missing certificates do not pass; without explicit `--certify`, a cache
miss executes the full fresh graph without promoting an epoch. Changed historical
inputs refuse this route; the original full flow remains available for separately
reviewed changes. This opt-in certificate is not a portable proof service.

Cold or corrupt history refuses execution by default before baseline/archive
work. It cannot silently start the long historical archive. A deliberately
requested original cold run requires explicit `--allow-cold-history` under the
existing claim guard. The sealed local launcher should also check its profile
before invoking this runner. Per-snapshot setup restores the supported local
`validation_cache` setting so unchanged demos use the shared authenticated cache.

## Candidate Search

Use `python tools/recovery.py catalog` to search by `--va`, `--name`, and
`--status`; `--limit` restricts the output, and `--limit 0` removes the limit.
Unresolved candidates are shown by default; `--all` also includes proved owners.
Absence from the frozen index does not exclude a candidate. Proposed and tentative
boundaries do not establish ownership: an outside-index range requires an independent
proof and a shared claim with `--range` and `--ownership`. The frozen index
remains an immutable input to proofs.
