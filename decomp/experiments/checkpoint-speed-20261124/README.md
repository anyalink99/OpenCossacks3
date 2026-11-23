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

## Why the first warm-ups missed

The first warm-up builds missed the cache in the checkpoint: 423 compiles and 250 assemblies were
rebuilt both times. The cause was the warm-up worktree, which did not match the validator's. Two
earlier guesses were wrong: a derived catalog overlay invalidating the context, and keys limited to
the pinned admitted cohort. Once the prepare worktree was laid out like the validator's, every
lookup in the checkpoint hit: 933 compiles and 250 assemblies.

## Build accelerator (`build_speed.py`): measured, not enabled

The accelerator wraps the unchanged `profile_baseline.py` and adds three things:
- a per-process content memo for the input readers, keyed by file identity;
- a MAP index persisted under its `map_identity` key;
- prefetching of layer compiles whose source roots are disjoint, on a thread pool.

On a warm cache it took the build from 244.9 s to 238.7 s:
- memo: 146,979 hits and 18,499 misses;
- prefetch: 139 layers, no failures;
- MAP index: 519 entries stored, to be hit by later runs.

The hypothesis behind it was wrong. The readers spend their time walking directories (listing,
`stat`, path resolution for the symlink checks), about 165,000 file visits per build, not hashing
contents. Python threads do not overlap this work. The runner does not use the accelerator.

Further gains would need fewer inventory walks, not cheaper ones: about 4,000 per build for about
1,000 layers. Directory listings with cached attributes (`os.scandir`) and one inventory per layer
per build would address that. The tooling tests (215 s) run in parallel with the build and end at
about the same time, so a faster build saves wall time only after the tests run in parallel lanes
too.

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

The first run through this runner (`df119fc8`) took 11m06s, before the worktree layout was fixed:
- EXE 487 s, still with 423 + 250 misses, as explained above;
- no new round proofs;
- map 84 s, without the prepared inventory: the CRLF checkout of the prepare worktree changed the
  hash of `derived/cossacks_idr.map`, now fixed.

With a prepared HEAD laid out like the validator's (`e0103c33`), the checkpoint took 7m55s:
- preflight 34 s, then the EXE 247 s (all cache hits) in parallel with the tooling tests 215 s;
- ledger 10 s, map 80 s (with the prepared inventory), final audit 23 s;
- about 75 s of worktree, setup and receipt outside the timed phases.
