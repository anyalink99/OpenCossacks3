# Placement rule v1: VMT sub-tables placed by the native header pointer (rule module, optional)

Separate, versioned rule module proposed by DATA7 (wave 7) for question (1) of
[compiled-typeinfo-tails-20261130](../compiled-typeinfo-tails-20261130/README.md): sub-tables of a paired class whose
compiled distance from the VMT differs from the native one. It is **not part of the main family**
([class-metadata-witness-3-20261130](../class-metadata-witness-3-20261130/README.md)); the lead can install the main
family without it.

## Rule

The accepted family models a class field only at the same distance from the VMT in both images. A Delphi 7 compile
of the same declaration may lay the class data blocks out in another order, so a sub-table can sit at another
distance although its content is identical. [placement.py](placement.py) places three position-independent
sub-tables by the VMT header pointer that names them:

| Sub-table | Header slot | Roles |
| --- | --- | --- |
| ClassName | vmtClassName (VMT-44) | `class_name` |
| InitTable | vmtInitTable (VMT-64) | `init_kind`, `init_name`, `init_size`, `init_count`, `init_N_type`, `init_N_offset` |
| DynamicTable | vmtDynamicTable (VMT-48) | `dynamic_count`, `dynamic_N_index` |

Conditions (all checked by discover.py and again by verify.py on a fresh compile):

* the record is paired exactly as in the accepted family (`plan.derive`: same name, patch or name placement, the
  compiled declaration under the same name);
* both images have the header pointer; the sub-table holds the same roles with the same widths at the same offsets
  from the sub-table start (compiled header pointer / native header pointer);
* values are compiled values (`u1/u2/i2/u4/ss`), an InitTable type reference is resolved by the accepted placement
  keys; FieldTable, IntfTable, IMT and thunks (VMT-relative pointers) are out of scope of v1;
* rows that the accepted family places (same distance) are never returned, so the two families are disjoint;
* discover.py selects a row only when its bytes are unowned and the native header pointer cell is **owned** in the
  inventory (source-vmt-header-fields-20261124 and its successors describe it as the address of this sub-table).

**Soundness.** The only native fact used for placement is the header pointer cell, whose bytes are already
source-owned. Given that address, the content is fixed by the compiled declaration: none of the three sub-tables
holds a pointer relative to the VMT or to code, so its bytes do not depend on where it lies. The verifier recompiles
every layer, re-derives every row with the rule, and the accepted editor-type-declarations verifier replays every
affected chunk byte-exactly.

## Code and tests

discover.py, verify.py and physical.py are versioned copies of the accepted family's files; plan.py and describe.py
are imported from `compiled-typeinfo-tails-20261130/` and pinned. The only behavioural changes: `describe.model` is
replaced by `placement.model`, targets are the VMTs with unowned ClassName/InitTable/DynamicTable bytes, and the
owned-header condition in discover.py.
[tests.py](tests.py) (no compile, copies of the game image): identity yields no row; a moved ClassName is placed at
the native ClassName with the compiled value; the native header pointer decides the place; a moved InitTable with
another field count is refused (`sub-table shape`); a moved FieldTable yields no row.

Result on the scratch proof: see [INTEGRATION.md](INTEGRATION.md).
