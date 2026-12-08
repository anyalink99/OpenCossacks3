# Guarded physical inventory v11: inventory v10 with in-process read and parse sharing (PERF15, wave 14)

    python decomp/experiments/source-inventory-v11-20261208/inventory.py --output DIR [--raw-ledger]

v11 runs inventory v10 unchanged, executed from its verified bytes. v10, v9, v8 and record v8 are SHA-256 pinned.
Before v10 runs, `shared_reads.install` binds two sharing functions:

* **`Path.read_bytes`**: a repeated read of an unchanged repository file returns the bytes of its first read.
  * The output directory and `.local` are never shared.
  * `verify()` re-reads every shared file after the run and compares its SHA-256; a file that changed during the run
    fails the inventory.
* **`json.loads`**: for inputs of 1 MiB or more, a repeated parse of identical input returns a marshal copy of the
  first parse.
  * Each copy is an independent tree with the same values, types and key order.
  * The copies are kept in an LRU cache of at most 3 GiB.

Nothing is kept between processes, and no output file of v10 is changed. v11's pins and sharing statistics are written
to DIR/source-inventory-v11.json.

Profile basis (v7 on 1775a20ba, timed without cProfile):

* 226,377 `read_bytes` calls for 16,754 distinct files took 117 s.
* `json.loads` of inputs of 1 MiB or more took 86 s.
* The 433 MB `project.json` was parsed 35 times.

## Tests

`test_inventory.py` passes 15/15:

* shared parses equal `json.loads`, including float bits, NaN and inf;
* a caller's mutations stay isolated;
* a changed input is parsed afresh;
* keyword calls bypass the sharing;
* the output directory is never shared;
* `verify()` passes on an unchanged tree and refuses a changed file or a tampered digest (negative);
* v10, v9, v8 and record v8 are pinned, and an unpinned v10 is refused before it runs (negative).

## Proof

Run in the clone C:/Temp/w14-PERF15-run on 2026-12-08, one single-process inventory at a time through bigjob.sh. The
v11 outputs are compared with the stored v10 outputs of the same trees. All 12 v10 files are byte-identical,
summary.json included, on both trees:

| tree | v10 | v11 | peak working set (v10 / v11) | reads shared | parses shared |
|---|---|---|---|---|---|
| b64fa70f7 (pack 5) | 645 s | 467 s | 19.8 / 25.9 GB | 221,302 of 238,570 | 1,870 of 2,047 |
| c6d717321 (main) | 427 s | 396 s | 19.7 / 25.5 GB | 220,455 of 237,710 | 1,869 of 2,046 |

Every shared file was re-verified by SHA-256 after the run (17,268 and 17,255 files).

Cost: about 6 GB more peak memory (the shared file bytes and up to 3 GiB of parse copies). Under the 2026-12-08 rule
(one job above 10 GB machine-wide, at least 24 GB free before starting), use v11 only when at least about 32 GB is
free; otherwise use v10, which gives the same outputs.
