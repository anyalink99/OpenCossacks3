# Validation cache54 (opt-in)

This maintenance stage adds no recovered functions or source coverage. The
original CLI, checker files and frozen reports remain unchanged. The local cache
is an accelerator for a trusted workspace, not a portable proof service.

The cache has three levels: NASM/Delphi artifacts; a complete exact baseline;
and a successful complete historical execution at epoch
`38eb420a56bf2555be8aa3248ff3c2bdaea6ccca`. Artifact hashes, authenticated receipts,
input hashes, actual toolchain/runtime contents and successful exit status are
required. Missing, incomplete or corrupt entries cannot produce success. Failed
computations are not cached. Concurrent requests for one entry have one producer.
An interrupted process can leave a lock; a busy/stale lock refuses reuse after
30 seconds. The original CLI remains available for a fresh execution.

Every historical reuse freshly checks the immutable Git snapshot, protected
current inputs, installed layer prefix, accepted intervals, verifier assignments,
binary and index. Changed historical inputs refuse reuse. A cold cache executes
all 12 original epoch commands. New obligations remain mandatory and run fresh;
independent verifier processes get independent full Git snapshots and at most two
workers. There is no heuristic omission of unknown scripts. `execute` produces
an explicit plan and distinguishes historical reuse from fresh execution.

The cached builder uses the exact original `build_project` and `apply_pascal`
code objects with explicitly substituted compile/assemble services. It checks
both on-disk source hashes and live code objects. Original modules are not
patched. Fresh edited builds retain all original byte/CFG/SEH/relocation checks.
Only an unchanged, completely fingerprinted exact baseline can skip those checks
by reusing its previously successful result. Changed compiler/checker/runtime or
project inputs invalidate the appropriate entry. Physical source paths are part
of compiler keys, since older assertion-enabled carriers can depend on them.

One marker-owned canonical edit workspace keeps paths stable and permits baseline
reuse across edit demonstrations. Edit adapters retain the exact original run
code, actual `__file__` and frozen proof. Only the explicit builder service and
temporary project factory differ. The four adapters50–53 are pinned by reviewed
script hashes. This adapter registry is sealed with the maintenance evidence.
Unknown scripts execute normally in isolated snapshots; changed audited scripts
are refused. New demonstrations can use the cached builder API and an owned
stable project path directly. Extending sealed adapters requires a separately
versioned audit, preserving the old frozen evidence.

Pascal search directories, sources, includes, library DCUs, compiler support,
flags/profile and NASM inputs are inventoried by content, including same-size,
same-mtime edits. Only DCUs paired with actual Pascal units and DRCs paired with actual DPRs
are classified as additional generated outputs of the pinned `-B` compiler.
Declared inputs overlapping these outputs refuse compiler caching. Unpaired DCUs
remain inputs. Unmodelled includes, configuration/response files or external
dependencies use original compilation and disable baseline-result caching.

The semantic environment key excludes only the per-call transport correlation
`CODEX_TOOL_CALL_ID`. Its value remains intact in the process and all children;
tracing is unchanged. Every other environment variable remains an input. NASM
environment preprocessing refuses caching, so it cannot consume that excluded
trace value into an artifact. Regression tests cover trace-ID stability and
ordinary-variable invalidation separately.

Use a short owned cache path to respect Delphi7 path limits:

```powershell
python tools/recovery.py run --claim <claim> -- python tools/recovery_fast.py build --cache C:\cossacks-deep\.local\v54
python tools/recovery_fast.py validate --claim <claim> --cache C:\cossacks-deep\.local\v54 --storage C:\cossacks-deep\w
```

The second command requires the existing marker-owned short validation storage,
a committed clean proposal, current shared claim and upstream ancestry. It uses
the unchanged repository guarded-validation protocol. Its receipt covers the
optimized execution command, whose complete obligation plan is separately
recorded in ignored `.local/cache54-execution.json`. It must not be described as
fresh execution of cached historical commands.
Legacy build-report fields such as `pascal_recompiled_bodies` retain the certified
source census. They do not count fresh compiler processes during a cache hit;
the execution receipt's cache counters distinguish hits, misses and fresh work.

For direct source-edit tooling, import `fixed_image_cached`, call `configure` with
the owned cache root, then its `build_project`/`compile_pascal` API. Baseline and
edited project paths must be stable for artifact reuse. `--allow-changes` is
available for the CLI build action; existing source-edit restrictions still apply.
To compare from scratch, use a new empty owned cache namespace with `benchmark`
after running `reference.py`. The independent reference receipt is a comparison
only; it is never promoted to an environment-authenticated cache certificate.

`verify.py` freshly runs cache corruption/key/concurrency tests, actual Delphi
compilations and owned native fixtures, and protected-input mutation controls.
The compiler comparison test ignores only typed resource-directory timestamps
that vary between two fresh Delphi invocations. Warm artifact equality is over
every byte. Game/native-body/full-EXE comparisons have no timestamp relaxation.
No game process, installed assets, mods or profile are used. Binaries, logs,
absolute runtime paths, secrets and mutable receipts stay outside Git.

See `benchmark.json` for measured results and `proof.json` for regression evidence.
Cold runs pay the original historical cost; warm reuse reduces repeated work.
Later source batches can reuse unaffected compiler artifacts, while new bodies,
source edits and changed shared checkers still require their applicable proofs.

Measured history: cold 8271.6s, warm 26.4s; complete baseline: cold 310.8s, warm 44.1s. The independent original12-command comparison took 9605.4s. These are stage timings, excluding additional fresh module checks; see the benchmark measurement note.
