# Literal-pool pointer tables, batch 4: repeated-text descriptors named by linked-resource-descriptors-3

Batch 4 is [compiled-pool-pointers-3-20261207](../compiled-pool-pointers-3-20261207/README.md)'s code (copied and
versioned: chunk prefix `compiled_pool_pointers_4_34/`, own adapter, pins and tests; wave 14 POOL17, COORDINATOR
2026-12-08) with one addition to batch 2's repeated-text pairing (Q-MAP-2); no check of batches 1-3 is relaxed:

* **Naming (`discover.named`).** A native descriptor counts as named `Unit` when linked-resource-descriptors-2 owns it as
  `Resource N Unit.Name module` (batch 2), or when linked-resource-descriptors (version 1) owns it as
  `Resource N module` and the pinned names.json of
  [linked-resource-descriptors-3-20261208](../linked-resource-descriptors-3-20261208/README.md) names that site with
  identifier N in `Unit`. The other conditions of the pairing are batch 2's: the compiled descriptor lies in the
  compiled MAP module `Unit`, every native descriptor of the text is named, both images hold the same number of
  descriptors of the text in `Unit`, and the ranks are equal.

[tests.py](tests.py): 31 cases. Batch 3's join, re-forming and storage tests (the storage tests now use a fixture
row), plus 13 batch-4 cases, 9 of them refusals: no LRD3 name, LRD3 identifier or owner identifier differs, the
version-1 symbol with another proof, an owner not starting at the descriptor, an LRD2-shaped symbol with the version-1
proof, the compiled descriptor in another module, a count difference, and another unnamed native descriptor of the text.

## Selection (inventory C:/Temp/integ15/inv-pack-3 of main 844eef574): 1 cell, 4 B
0x445E78: a cell of the ExtCtrls `_InitResStrings` table at 0x445DE8 (count + pairs), batch 1's piece, read by the
ExtCtrls `Initialization` of layer `pascal-vcl-window-graphics`. The cell holds descriptor 0x445D58 ('Default',
identifier 65259), which version 1 owns as `Resource 65259 module` and LRD3 names ExtCtrls.clNameDefault (unit
probe). The compiled layer has more than one 'Default' descriptor, so batch 2/3 refused the cell ("not named by
linked-resource-descriptors-2"). Rule `resstring`, evidence linked-resource-descriptors-20261128/proof.json.
excluded-reservations.json holds batch 3's claimed row 0x441000..0x441054, so this batch does not reselect it before
batch 3 is installed. Install after batch 3.

Pending: full EXE checkpoint (integrator); source-edit and runtime stages (a pointer table has no behaviour of its own).
