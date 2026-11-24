# Faster checkpoints, round 2

The [first round](../checkpoint-speed-20261124/README.md) brought the checkpoint from 15m20s to
5m40s. A cProfile of the cache-hit canonical build then showed where its time goes:
- about 2.4 million `Path.resolve` calls under the profiler, 705,000 of them from
  `fixed_image.inside` and 277,000 from the cache's `inputs.resolve`, each a Windows final-path query;
- 409 full PE parses with relocations in `address_link.load_pe`.

`build_speed.py` v3 adds two memos within one build process:
- **`Path.resolve`**: non-strict calls only, keyed by the path text (and the working directory for
  a relative path), kept only when the resolved path exists. Windows returns the on-disk letter
  case, which can differ for a path not yet created.
- **`load_pe`**: immutable `bytes` only, keyed by their SHA-256.

The whole-image comparison still decides the result. The standalone cache-hit build went from
255 s to 184 s: 639,988 resolve hits and 28 PE hits. `runner.py` is the published runner with this
build wrapper.

`tools/checkpoint_prepare.py` also gained:
- **Conditional warm-up.** A fingerprint of everything the build cache keys depend on, as Git ids at
  HEAD. When it equals the last warmed one, the build is skipped and only the map snapshot and the
  physical inventory are refreshed.
- **`--warm-only`**, used by `tools/d7_lifter/finalize.sh` with `WARM=1`, to warm the cache in the
  background right after a round is committed.
- The runner's own directory is no longer reviewed against itself.
