# Recovery and Rebuild Timing

`tools/recovery.py validate` uses this route for a project with a sharded manifest. After creating a clean snapshot, it first runs catalog and serialization checks, then checks metadata and hashes, executes assigned new proofs and remaining tooling tests. Full image build, ledger check, and input re-verification finish the checkpoint.

The audit reads historical pinned-input lists via a single `git cat-file --batch` call and verifies each Git object's hash. Final verification re-reads working-tree files. Workers take turns reading full snapshots while other workers can run compilation and Git operations. Within a session, expanded-manifest verification results are reused when Git IDs and SHA256s of all shards and the physical `project.json` SHA256 match. Mutations to the shared Git worktree registry remain under lock. Coordination tests receive separate copies of the initial local remote and clones for each scenario.

## Before the Delphi Probe

Work on a new batch under your active claim. The planner accepts a JSON with a `functions` array whose entries have integer `va` and `size`. For the retrospective check below, only the range list of the old proof is used. The planner reads instructions from the pinned EXE.

```powershell
$iteration = 'decomp/experiments/recovery-iteration-126'
$family = 'decomp/experiments/action-family-20261118'
python "$iteration/batch.py" plan --targets "$family/proof.json" --helpers decomp/experiments/fast-classes-103/historical-boundaries.json
```

With `--map first.map --image first.dll`, the report also lists missing and ambiguous symbols. `proof_waves` orders targets by direct dependencies; `blocked_by_cycles` holds cyclic remainders and bodies depending on them. Indirect jumps/calls are listed separately. Only requested direct targets with an unambiguous symbol and address pair enter `binding_candidates`. Body identity, ABI, ownership, and relocation legality are established by the regular verifier.

For a family with a previously installed carrier, `retain --draft DRAFT.dpr --seed INSTALLED.dpr --output .local/NEW.dpr` preserves existing references and adds missing classes. It checks the template SHA256 in the installed manifest and writes the new file. A sequential `Refs[0..N]` array with individual assignments is supported. Reconcile imports and classes with the current family before compiling.

For a compatible preparation recipe, real acceptance can be checked before the shared checkpoint. The command runs pin validation followed by the regular verifier without freeze or install flags. Pass it through `recovery.py run` or timed `measure run` with a claim. Output includes exit codes and durations of both steps. This is useful for local verification of an already-prepared verifier when its standard mode has not yet been run elsewhere.

```powershell
python tools/recovery.py run --claim CLAIM -- python "$iteration/batch.py" accept --recipe "$family/preparation.json"
```

## Measurements

`recovery.py measure` adds stages `carrier-setup`, `map-bindings`, `failure-analysis`, and `acceptance-preflight`. Standard `report` displays stage percentages, wall-clock time inside and outside commands, delay to first recorded failure, retry reasons, and coverage of selected addresses. Out-of-command time includes waiting and tool-free work. Older journals remain readable in their original format.

On a partial match, a producer may exit with code 0. After a timed command with `--kind probe`, record the actual yield from its output. The run ID is in the journal's `run-end` event.

```powershell
python tools/recovery.py measure --journal .local/batch.jsonl probe-result --run-id RUN_ID --selected 15 --matched 11 --reason missing-callee --evidence .local/probe.log
python tools/recovery.py measure --journal .local/batch.jsonl report
```

The report preserves the sequence number of the first recorded full match and the match rate on the first probe. Without a probe result, the rate remains unknown. The summary separately counts initial candidate entries that may have been logged after successful acceptance.

In a checkpoint, `process-state/logs-NONCE/timings.json` stores start time, duration, outcome, and command for measured stages. Overlapping intervals are counted once for wall-clock totals. A companion build report aligns observations with the receipt of the same run.

```powershell
python "$iteration/build_report.py" SNAPSHOT/.local/baseline95
```

The summary lists real tool invocations, cache hits, misses, uncached compilations, the ten longest calls, and remaining time outside measured calls. Raw entries with job names are in `artifact-timings.json`.

## Cache Scope

For 278 unchanged Delphi recipes and 83 NASM jobs, the key covers the full recipe, actual compiler and libraries, sources and includes, Python, verifier code, reference image, and tool environment. Two Codex session identifiers are stripped from the environment directly passed to DCC32 and NASM. The derived catalog index is excluded from the key of these jobs. Full tree, catalog, source, and image validation keeps all its inputs. Any new or edited recipe falls back to the previous full key. The unsupported JPEG project is always recompiled.

`admit.py` reproduces the list across three historical full builds. It checks each artifact's HMAC, executable section bytes, MAP, and NASM output. For MAP comparison, the temporary DCC name and temporary junction path are normalized. Real full DLL and MAP files are stored in the cache. Before accepting the EXE, the validator checks the length and SHA256 of the entire built image against the pinned original.
