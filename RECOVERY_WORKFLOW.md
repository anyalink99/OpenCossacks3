# Recovery workflow with bounded discovery

Use the recovery skill, current user scope and shared sync/claim/run protocol.
This guide adds operational limits; it never grants source credit or permission
to change the installed game. Machine-specific launchers, environment/locale
profiles, paths, diagnostics and journals belong only in Git-ignored `.local`.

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

## Validation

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

Cold or corrupt history refuses execution by default before baseline/archive
work. It cannot silently start the long historical archive. A deliberately
requested original cold run requires explicit `--allow-cold-history` under the
existing claim guard. The sealed local launcher should also check its profile
before invoking this runner. Per-snapshot setup restores the supported local
`validation_cache` setting so unchanged demos use the shared authenticated cache.
