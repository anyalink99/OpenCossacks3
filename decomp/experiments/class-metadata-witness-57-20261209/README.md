# Class metadata from compiled class witnesses, fifty-seventh route (space partition)

Versioned follow-up of CLS21's [class-metadata-witness-54-20261209](../class-metadata-witness-54-20261209/README.md):
the same witness compile, gates, rules (including route 54's bound accessor rule Q-CLS21-1), bindings, emitter and
replay; chunk prefix `class_metadata_witness_57a/`, measurement variables `CW57_*`. Generators
(`.local/wave13/CLS22/tools/`): `mkw57.py` (skeleton, copy of route 54), `mklayers57.py` (L1 accepted layers, pins
resolved from the bundle index), `pins57.py`, `runall57.sh` (all of these); `d57.sh` runs discover (HEAVY), pins,
`--check` and tests (LIGHT lane). No new rule and no new declaration.

## Accepted layer

The fifty-seventh route adds to L1 (Q-META17-2) the role-name source revision v2
[game-template-bodies-XSpacePartition2-20261209](../game-template-bodies-XSpacePartition2-20261209/README.md) (CLS22):
the complete layouts of TXSpaceSector (parent TPersistentObjectList, 0x60) and TXSpacePartition (parent
TOSWBaseSceneObject, 0x1E0) in their real unit XSpacePartition. Its v1 layer declared them with placeholder-shaped
names (FValueA0, FAxis148, FPool1A0, ...) that the witness routes refuse (natural()); v2 names the fields by role.

## Selection

SELECTION

## Audit items (after 100%)

* The role names of the XSpacePartition2 revision ("identifier not evidenced; role from code"), the three
  FUnknownEvent<OFF> method pointers (no call site) and the two object references declared Integer by v1
  (FProjector, FOrder300Group).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
