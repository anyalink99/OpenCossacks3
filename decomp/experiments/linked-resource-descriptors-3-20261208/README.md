# Resource descriptor names for version-1 descriptors (version 3; names only, no bytes)

Version 3 of the resource descriptor family (wave 14 POOL17, COORDINATOR 2026-12-08). It owns no byte, installs no
chunk and changes no owner. [names.py](names.py) runs
[linked-resource-descriptors-2-20261204](../linked-resource-descriptors-2-20261204/README.md)'s pinned `bind`
(unique alignment of each native descriptor block with its unit's resourcestring declarations) unchanged and keeps
the descriptors that [version 1](../linked-resource-descriptors-20261128/README.md) owns as `Resource N module`
(unique texts, owned without unit or name). For each block holding such a descriptor a compiled-order witness must
pass:

* **names probe** (version 2's, pinned, unchanged): the pinned DCC32 compiles a program referencing the block's aligned
  names; one compiled descriptor run equals the native block's texts in address order;
* **unit probe** (new, used only when the names probe does not compile: the names are declared in the unit's
  implementation section): a program `uses <Unit>;` compiled with the unit's pinned source; one compiled run must
  equal the native block exactly (the same test).

A block passing neither is left out whole. names.json (373 descriptors in 13 units; 325 by the names probe, 48 by
the unit probe; 5 blocks left out: HelpIntfs, C3Const3DS, PersistentClasses, SynEditTextBuffer, TntSystem) is used
by [compiled-pool-pointers-4-20261208](../compiled-pool-pointers-4-20261208/README.md) to name repeated-text
descriptors of version 1 for the Q-MAP-2 rank pairing. Example: 0x445D58 (identifier 65259, 'Default') =
ExtCtrls.clNameDefault, in the 47-descriptor clName block 0x445C70..0x445DE8 (unit probe; the names are
implementation-section resourcestrings of ExtCtrls).

Check: `python names.py --check` (pins, re-derived binding, every probe; about 15 small compiles) and
`python tests.py` (12 cases, 8 refusals: rows not owned by version 1, other order, partial run, longer or split unit
run, a names probe that compiles but differs never falls back, neither probe compiles).
