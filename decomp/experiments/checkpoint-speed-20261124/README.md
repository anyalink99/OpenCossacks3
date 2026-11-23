# Faster checkpoints

The published checkpoint of 2026-11-23 (template rounds 30–38) took 15 minutes. Five refused
attempts came before it. Its `timings.json` showed where the time went:

| Stage | Seconds | Cause |
| --- | ---: | --- |
| canonical whole EXE | 420 | 423 compile and 250 assembly cache misses for 9 new layers |
| new proofs | 199 | nine round verifiers, one library compile each |
| coverage map | 165 | physical inventory of all 5,768,048 bytes rebuilt |
| tooling tests | ~190 | reviewed tool files changed in the same batch |

## What changes

**Prepared HEAD (`tools/checkpoint_prepare.py`).** Before a checkpoint it runs the gates that
refused earlier attempts:
- reviewed-inventory rows and unreviewed changed files, refreshed with `--refresh-inventory`;
- new files under `tools/`;
- layers that mix switch or exception receipt profiles with other rows;
- worker markers without a worktree;
- free disk space.

Then it prepares a worktree at the exact HEAD, laid out like the validator's: an ordinary checkout,
with `derived/cossacks_idr.map` as its exact blob. An all-LF checkout breaks a SynEdit MAP binding,
and a CRLF map changes the inventory's input hash. In that worktree it runs the route's canonical baseline and builds the physical
inventory. Nothing it does counts as a check.

**Runner (`runner.py`).** The run-20261123b route. The map stage gets `--physical` only when the
prepared inventory's recorded input hashes all match the checkpoint worktree. `build.py` checks the
hashes again and refuses a stale inventory. Every gate, proof and comparison of the route is
unchanged.

## The cache misses are not an invalidation

The first version also left the derived catalog overlay out of the cache context, on the guess
that its change in every batch invalidated the cache. Measurement disproved it. A warm-up build of
the exact HEAD, followed by the checkpoint, gave the same 423 compile and 250 assembly misses in
both runs. Only tasks in the pinned admitted cohort get the portable leaf key
(`recovery-iteration-126/admitted-tasks.json` and the `admitted-compiler-recipes.json` extension).
Every other task keys on the full context, including the process environment, which by design is
never trimmed to manufacture a hit. Every layer added after that cohort, such as all template rounds,
is compiled on every checkpoint. The context change was removed. The real fix is a reviewed
extension of the admitted cohort for tasks whose artifacts two independent checkpoints reproduced
identically. That is a migration of its own.

## Process

- **One round per checkpoint where possible.** `tools/d7_lifter/pack.py` and `finalize.sh` take
  several winner files (`a.json,b.json`). Rows with a proof profile (`try`/`except`) still need a
  round of their own. `pack` refuses to mix them.
- **Tool changes apart from recovery batches.** Reviewed tool files trigger the tooling test suites.
  Publish a tool change once, then recover against it.

## Order

    python tools/checkpoint_prepare.py --runner decomp/experiments/BATCH/runner.py --refresh-inventory --gates-only
    git commit ...                     # the refreshed reviewed-inputs.json, if any
    python tools/checkpoint_prepare.py --runner decomp/experiments/BATCH/runner.py
    python tools/recovery.py claim --actor NAME --task "checkpoint" --resource main-publication-window
    python decomp/experiments/BATCH/runner.py validate --claim UUID --cache .local/cache310 --workers 4
    python tools/recovery.py publish --claim UUID

## Measured

The baseline is the 2026-11-23 publication: 15m20s, including 199 s of nine round verifiers.

The first run through this runner (`df119fc8`) took 11m06s:
- EXE 487 s, still with 423 + 250 misses, as explained above;
- no new round proofs;
- map 84 s, without the prepared inventory: the CRLF checkout of the prepare worktree changed the
  hash of `derived/cossacks_idr.map`, now fixed.

Results of later runs are added here.
