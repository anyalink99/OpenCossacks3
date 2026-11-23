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

**Cache context (`cache_context.py`).** The canonical cache keys every compile and assembly by a
context that hashes every file under `decomp/reference`. Each accepted batch regenerates the
derived catalog overlay `native_index_recovery_overlay_v2.json` there. Between the two published
heads it was the only changed file in that directory, and no builder reads it. Only the catalog
generator, `tools/native_catalog_overlay.py` and the route's catalog check do. So every
checkpoint missed the whole cache. The route already leaves `native_index_v2.json` out of its leaf
key for the same reason. The wrapper leaves the overlay out of the context, adds a context version
so old and new entries never mix, and runs the unchanged `profile_baseline.py`. The whole-image
byte and SHA-256 comparison with the pinned original still decides the result, and the cache store
stays authenticated.

**Prepared HEAD (`tools/checkpoint_prepare.py`).** Before a checkpoint it runs the gates that
refused earlier attempts:
- reviewed-inventory rows and unreviewed changed files, refreshed with `--refresh-inventory`;
- new files under `tools/`;
- layers that mix proof profiles;
- worker markers without a worktree;
- free disk space.

Then it builds the canonical EXE at the exact HEAD through the cache context, which fills the
cache, and builds the physical inventory. Nothing it does counts as a check.

**Runner (`runner.py`).** This is the run-20261123b route with two changes:
- the EXE stage runs `cache_context.py`;
- the map stage gets `--physical` only when the prepared inventory's recorded input hashes all match
  the checkpoint worktree. `build.py` checks the hashes again and refuses a stale inventory.

Every gate, proof and comparison of the route is unchanged.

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

The measured effect is recorded in [RESULTS.md](RESULTS.md) after the first checkpoint through this
runner.
