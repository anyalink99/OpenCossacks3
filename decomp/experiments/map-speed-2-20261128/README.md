# Coverage map build v2: daily history in the same process

`python decomp/experiments/map-speed-2-20261128/map_speed.py OUTPUT [build.py options]` — the same outputs as
[checkpoint-speed map v1](../checkpoint-speed-20261124/map_speed.py), byte for byte. v1 batches `git show` and caches
per-commit coverage snapshots in `.local/map-snapshots`, but `semantic-coverage-map/build.py` runs the daily history
collector `docs/recovery-progress-history/collect.py` as a child process without either, so every day missing from
the published `daily.csv` was recomputed with one `git show` per file. v2 answers that child process in-process
through v1's loader hook (snapshot cache) and batched `git show`.

Measured on 2026-11-28 (route 10, two new days): v1 about 35 min; v2 5 min 18 s cold (two snapshots computed and
stored), 1 min 32 s warm. HTML, SVG preview, daily CSV and progress SVG identical to v1's.
Used by publication route 10, `tools/d7_lifter/route_precheck.py` and `tools/checkpoint_prepare.py`.
