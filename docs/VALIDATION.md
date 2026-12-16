# Recovery Validation

[Home](../README.md) · [Progress](../archive/act1-history/PROGRESS.md) · [Workflow](../archive/act1-history/RECOVERY_WORKFLOW.md)

We distinguish four separate outcomes: a complete Pascal body proof, an exact
whole-EXE rebuild, verification of selected functions on owned test inputs, and
natural behavior inside the running game. One outcome does not substitute for the
others.

For contribution and publication rules, follow [CONTRIBUTING.md](../CONTRIBUTING.md).
Exploration limits, the phased log, and isolated verification runs are described
in [RECOVERY_WORKFLOW.md](../archive/act1-history/RECOVERY_WORKFLOW.md).

Before running an expensive `fast119` checkpoint, run
`tools/recovery_fast_validate.py`: its early preflight checks the accumulated
manifest/ledger and checks for overlapping installed intervals. Across multiple
local branches, `tools/recovery_window.py` builds one shared integration
snapshot; the final whole-EXE check runs once against that snapshot. After a
documentation-only advance of `main`, `recovery.py rebind` verifies Git blobs
between the old and new base/`HEAD` and preserves the original whole-EXE
certificate. Rebinding is forbidden for any change to executable inputs; a new
checkpoint is required.

## Standard Fast Exact-Recovery Mode — 15 November 2026

Under the active mandate,
[fast119](../decomp/experiments/validation-fast-119/README.md) is used. It
separates growth in byte-exact source coverage from changes to game behavior. The
primary route and commands live in `CONTRIBUTING.md`; the sections below document
preserved historical routes rather than a requirement to replay all history on
every batch.

| When | Required Scope |
| --- | --- |
| Candidate exploration | One initial probe, plus one adjustment if new diagnostic facts emerge; defer failures |
| Accepting a new connected batch | Fresh Pascal/MAP, full CFG, ABI/relocation/replay, source-only audit, and independent native intervals; unchanged prior checkers |
| Aggregate push to `main` | Preservation of accepted inputs and assignments, new proof obligations, one cached whole EXE, exact full-image comparison, and ledger |
| Documentation only | Verify document edits and consistency; do not run historical full certification |
| Changes to behavior, data, ABI, or ownership | Relevant contracts and specific edit/runtime checks; broader suite when shared checker/toolchain code changes |

Skipping a re-run of an older check is acceptable when its prerequisites remain
unchanged and reuse of the previously accepted result is explicitly stated.
Omitting a proof for a newly added function is unacceptable. Structural
similarity, raw ASM, stubs, identity notes, or an old report do not replace a
source proof. Any hash/ABI/compiler change, interval conflict, or EXE mismatch
halts acceptance of the affected scope; caches are never trusted by `mtime`.

`fast119` does not present previously accepted historical proofs as fresh
executions of old suites. Plain logs from prior agent runs are never imported as
an execution cache. The current mode validates new obligations relative to the
pinned remote `main`, rather than re-running every obligation since an
ever-aging historical cutoff. After a successful checkpoint, its unchanged
accepted inputs become the baseline for the next batch. If upstream advances,
integrate it, recompute the affected scope, and refresh the checkpoint instead of
automatically invalidating all prior results.

Measured sources of redundant work at this checkpoint: a ~82.6 MB manifest, 196
Pascal layers prior to the last two batches, and repeated parse/copy/compiler
invocations for small individual layers. These figures diagnose overhead rather
than claiming a measured speedup factor for a new route. New families should be
combined into a shared carrier and proof, pass one immutable parsed snapshot
within a run, and avoid double freeze/default compilation. Existing frozen layers
remain intact; a separate portable compiler/proof cache is not yet declared ready.

For new proof-producing scripts, stabilize report serialization and metadata line
endings first, then pin hashes. Verify that working-tree bytes match Git blobs
before the final run; enforce explicit LF for text IDR excerpts, and preserve
original upstream sources byte-for-byte. Read JSON evidence for a dependency file
once per pass rather than re-reading it per symbol. These guidelines apply to new
scripts; legacy frozen verifiers are not rewritten for this purpose.

## Reusing Prior Validations

The historical route is
[baseline95](../decomp/experiments/validation-baseline-95/README.md), CLI
`decomp/experiments/validation-baseline-95/runner.py`. It preserves
[validation-policy-80](../decomp/experiments/validation-policy-80/README.md), the
guard, and `checkpoint87`. It permits edits to specific documentation files while
preserving code and proofs relative to `source78` in full mode and relative to
the current accepted `origin/main` in maintenance mode (with the SHA pinned for
the duration of the check). In `--maintenance` mode, the installed project, prior
sources, and accepted-function accounting must remain unchanged. Previous results
are preserved as previously accepted: **old behavioral tests are not
re-executed**, and no execution certificate is minted. The current whole EXE,
ledger, and all new verifiers remain mandatory and execute freshly. Changes to
installed code/layers or coverage growth are rejected in this mode.

Full mode without `--maintenance` executes prior obligations inside an unchanged
`source78` snapshot or consumes an authenticated certificate of such a run. The
first full run must be invoked explicitly with `--certify`; a partial or failed
run never becomes a certificate. This is an expensive audit, not a mandatory full
history replay for documentation edits. All earlier runners are preserved.

The previous cutoff was `source76`; its opt-in runner, certification flow,
commands, and preservation boundaries are documented in
[validation-cutoff-77](../decomp/experiments/validation-cutoff-77/README.md). New
and modified obligations after the cutoff are validated freshly. In that
historical runner, reusing a prior validation requires an authenticated
certificate and unchanged protected inputs; it is not a fresh run of legacy
tests.

In a single-`HEAD` measurement, the certification execution stage took
**2,976.714 s** while reuse took **349.682 s** — an **8.513×** speedup. Both runs
used a warm compiler/artifact cache and exact whole-baseline EXE verification.
External setup, guarded checks, and worktree creation time were excluded. These
numbers do not measure new-code recovery throughput or cold-cache performance.

Historical runners and frozen proofs are preserved. Do not modify them to speed
up a new task; local certificates, environments, and caches stay outside Git.

## Historical Runtime Cache (85)

The `history85` producer keys the actual immutable checkout runtime rather than
current-only frontend modules. Complete legacy certificates are promoted only
through the original authenticated Store; plain logs are never imported. Missing
certificates require explicit certification, not automatic cold replay. See
[history85](../decomp/experiments/validation-history-85/README.md).

## Source86 Checkpoint (87)

The historical checkpoint CLI uses
[checkpoint87](../decomp/experiments/validation-checkpoint-87/README.md). The
former `source78` cutoff caused all 13 later verifiers to repeat on each task;
these were accumulated obligations, not dependencies of each new function. An
explicit one-time original `source86` execution certifies all of them together
with its authenticated parent, whole EXE, and ledger. Later tasks preserve every
old input, layer, interval, and assignment and reuse this authenticated evidence.
Current whole EXE, ledger, checkpoint verifier, and all later obligations remain
fresh. Corrupt or missing certificates fail closed. No historical analyzer or
frozen proof is changed. Old behavior evidence is reported as reuse, not as fresh
behavior coverage of newly added code. Do not routinely pass `--certify`.

## Current Baseline Build via Cache (95)

The older CLI invoked a legacy builder that repeatedly walked and compiled Pascal
layers. Caching the historical checkpoint did not speed up that step. The newer
route replaces only that single exact current-baseline command: the same whole
EXE is built by the existing authenticated `cache54` backend in its protected
canonical workspace. Inputs of the current snapshot and copy are verified before
and after, and the complete output is verified by size and SHA-256. The result is
written into the current validation build directory. A nonce distinguishes
confirmation of the current invocation from a stale output file.

All ledger, history, and fresh-verifier commands stay unchanged. The obligation
list is not shortened, and the historical cutoff is not bumped. Unsupported
inputs retain fresh fallback compilation. Caches are never accepted based on
`mtime` or a plain JSON log. Legacy frontends, checkers, and frozen inputs remain
untouched.

The real rebuild and single-carrier invalidation benchmark is factored out into
`benchmark.py --cache CACHE` and is not re-run inside every verifier. Ongoing
fresh verification of the new route consists of fast regressions and preservation
checks over the prior source volume. The current whole EXE and verifiers for
modified or new modules remain mandatory.
