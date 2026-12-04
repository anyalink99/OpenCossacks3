# Guarded physical inventory v5-absorption: absorption views for frozen storage adapters

Owner decision Q-XGLENUM-3 = A (2026-12-04). Source absorption v1 (`tools/recovery_source_absorption.py`, Q-EXECC-1)
drops absorbed fragment rows from earlier template-round layers. A storage adapter frozen before that may pin such a
layer file: `initialized-globals-2-20261130` pins round 151's
(`layers/1250-pascal-game-template-bodies-151-20261123.json`), so inventory v4 stops with `Changed input` once round 355
absorbs 0x51844B/0x518457/0x518463. This is the absorption counterpart of the source revision views
(`source-revision-views-20261130`, `-20261201`).

Run: `python decomp/experiments/source-absorption-views-20261204/inventory.py --output DIR` (instead of inventory v4).

What it does (`inventory.py`): inventory v4 (`source-revision-views-20261201/inventory.py`, SHA-256 `170facca...6950ed`)
is executed from its verified bytes, unchanged, with one object replaced: the Views class inventory v3's run()
instantiates is v4's Views with `view()` extended. An adapter listed in `absorption-views.json` receives the manifest
with every absorbing layer from its group's `first_layer` onwards undone - `pre_absorption_manifest` of the absorption
tool, restricted to those layers - as its manifest argument and, through its reader, as the stored manifest
(project.json, the sharded index and the changed layer files, rebuilt with `tools/project_manifest.py`'s encoding as
the revision views rebuild them). The absorption view comes first (absorptions are newer than the recorded revisions);
v4's revision view then works on it unchanged. No check is changed or skipped: a pinned layer file passes only if the
rebuilt view reproduces its frozen SHA-256 (measured for round 151's layer: byte-exact). An adapter outside every
group sees the current manifest, and only while the manifest holds exactly `absorbing_layers` absorbing layers; every
listed adapter must run. This file, `absorption-views.json` and the absorption tool are pinned in the inventory's
input_sha256; `DIR/source-absorption-views.json` reports them with the adapters that saw the view.

`absorption-views.json`: groups `{first_layer, basis, adapters}` like views.json's. Maintained with `views.py`:
`views.py list` (the chain's adapters and the absorbing layers), `views.py add --first-layer MODULE --basis TEXT
[--exclude NAME ...]` when an absorbing round is installed (before new adapters are registered): the group lists every
chain adapter no earlier group lists. Here: one group, round 355's layer, all 233 adapters of the chain at 720ac7c20.
On main the group must be regenerated for the then-current chain and the round's real number (`views.py add`).

Tests (`test_inventory.py`, synthetic bundles packed by project_manifest.py, 17): the view reproduces the frozen layer
file, sharded index and project.json byte for byte; the start index undoes only later absorbing layers (earlier ones
keep their declaration); no absorbing layer = identity; negatives: wrong position (other bytes), position out of range
(refused), altered absorbed row (other bytes), bundle not matching the manifest (refused), unlisted adapter after an
absorption (refused: version the absorption views), group not at an absorbing layer, adapter listed twice, views file
changed during the run (refused); a frozen-style pin check fails on the current files and passes only through the
view; unrelated duplicate layer modules tolerated (the real manifest has module-less and repeated 'camera' layers),
an ambiguous absorbed module refused; v4's pin.

Measured (worktree of main 720ac7c20 + ABSORB's tools + template round 355, 2026-12-04): inventory v4 stops on
initialized-globals-2's pin of round 151's layer; inventory v5-absorption passes with numerator 5,601,721 / 5,768,048
(base 5,601,653 + 68 = round 355's new bytes), record check 32 revisions, 233 adapters with the pre-absorption view
(230 of them also with their pre-revision view). Pending: the publication route / data checks (check_data v4)
counterparts of these views (as for source absorption v1 itself, see its notes).

Version name: "v5-absorption". ANONG's inventory v5 (`source-revision-record-v3-20261204`, record v3 for C3-layer
revisions) is a sibling on the same pinned v4, not yet on main. A tree that needs both needs a later version that
applies these views (`install(base)` takes the module whose Views to extend) on top of that v5. ABSORB's rounds 353/354
(round 168's layer, pinned by no adapter) pass v4 as they are; with this inventory they can stay unlisted as long as
`absorbing_layers` counts them, or be listed in a group of their own.
