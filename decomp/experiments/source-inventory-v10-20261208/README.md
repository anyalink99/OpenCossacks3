# Guarded physical inventory v10: revisions and absorptions undone in their recorded order (PERF15, wave 14)

    python decomp/experiments/source-inventory-v10-20261208/inventory.py --output DIR [--raw-ledger]

## Why

Some storage adapters were frozen before both a source absorption and later source revisions. Inventory v6 composes
the two kinds of view by undoing every absorption first and every revision after that. That is the reverse of the
history only while no revision newer than an undone absorption touches an absorbed layer.

Pack 5 broke this (INTEG15, 2026-12-08, the reverted picks 892a9b767..b64fa70f7):

* The frmDWSDebugger revision (record entry 127, wave 14 THUNK16) was recorded after round 355's absorption
  (cc9d41903).
* It retires rows of round 151, a layer round 355 absorbed from. Its recorded row positions therefore refer to the
  post-absorption layer.
* Undoing the absorption first rebuilt round 151's file as d04e9dc4.
* initialized-globals-2-20261130 pins the original, 1aa7d547, so the inventory stopped with "Changed input".

## What

v10 runs inventory v9 unchanged (SHA-256 pinned; v9 runs v8, v7 and v6 the same way). It subclasses the one Views
class that v6's composition installs.

`ChronologicalViews.view` undoes the adapter's revisions and absorptions newest first, using `chronology.json`:

* For each absorbing layer, the file gives how many recorded revisions precede its absorption commit.
* A revision step uses the record's own `pre_revision_manifest` / `pre_revision_files` on the record cut to the
  revisions not yet undone.
* An absorption step uses v5-absorption's `pre_absorption_files`.
* Each step reads the previous step's files.
* For initialized-globals-2 on the pack-5 tree the plan is: revisions 35..127, then round 355's absorption, then
  revisions 7..34. Round 151 is rebuilt at exactly 1aa7d547.

When every undone absorption is newer than every undone revision, `view` is v6's (`AbsorptionViews.view`) itself.

No acceptance rule is added or relaxed. Every adapter still checks its own pins, so a view is used only if the rebuilt
files hash to what the adapter froze.

`check_chronology.py` verifies `chronology.json` against Git. For each entry it checks that:

* the commit is the oldest one whose layer file declares `source_absorption`;
* exactly the first N recorded revisions are its ancestors.

It passes on main c6d717321 (127 revisions) and on b64fa70f7 (128). The inventory itself reads no Git history.

## Tests

`test_inventory.py` passes 19/19. It covers:

* `plan` order cases, including several absorptions between revisions.
* Refusals: absorptions out of order, a chronology beyond the record, an invalid `chronology.json`.
* A synthetic history packed with tools/project_manifest.py, in which revision first, then absorption, rebuilds the
  original layer file exactly.
* Negatives:
  * the wrong order (v6's) fails the pin;
  * a record row position mismatch fails the pin;
  * a revision without an absorption takes the plain revision view;
  * an absorption step without an absorbing layer is refused.
* A cached view serves each call its own chunks.

## Proof

Run in the clone C:/Temp/w14-PERF15-run on 2026-12-08, one single-process inventory at a time in a HEAVY slot. Each
peaked at about 19.7 GB.

* **Pack-5 tree b64fa70f7** (INTEG15's reverted picks 892a9b767..b64fa70f7: the frmDWSDebugger revision, record and
  views commits, then vmti-2): inventory v10 passed.
  * Numerator 5,618,276 = base 5,618,150 (d76cbab92) + 126.
  * 236 adapters got the chronological view; record check 128 revisions.
  * 645 s.
  * Inventories v7/v9 refuse this tree (initialized-globals-2: "Changed input ... 151-20261123.json").
* **Main c6d717321**: inventories v9 and v10 (423 / 427 s).
  * Byte-identical: physical-ranges.csv, owners.json, index-split-views.json, source-absorption-views.json,
    source-revision-views-2.json, source-revision-record-v3.json, and the v6, v7 and v9 reports.
  * summary.json differs only by the two added input_sha256 pins (this file and chronology.json).
  * source-inventory-v8.json differs only in the encoder memo's hit/miss counts.
  * Numerator 5,618,150 in both. On this tree 236 adapters take the chronological path with results identical to
    v6's order.
