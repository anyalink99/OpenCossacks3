# Class metadata from compiled class witnesses, fifty-fourth route (lens flare, cube map image, render point)

Versioned follow-up of FREE20's [class-metadata-witness-80-20261208](../class-metadata-witness-80-20261208/README.md):
the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_54a/`,
measurement variables `CW54_*`. Generators (`.local/wave13/CLS21/tools/`): `mkw54.py` (skeleton, copy of route 80),
`rule54.py` (the rule below and its tests, `tests54.py.txt`), `pins54.py`; `mklayers54.py` (L1 accepted layers, pins resolved from the bundle index), `runall54.sh` (all of these), `d54.sh` runs discover (HEAVY), pins,
`--check` and tests (LIGHT lane). No new declaration: the rows come from accepted revision layers.

## Rule (COORDINATOR answer Q-CLS21-1, 2026-12-09, extension of the fifth route's bound accessor rule)

The fifth route accepts a method accessor of a witness only as a `dep_<VA>` boundary bound to an installed body. A
layer whose own installed body is the accessor (TOSWLensFlare.Resolution is written by SetResolution 0x582090, the
OSWLensFlare2 layer's accepted function) would need a `dep_` placeholder beside the real body, which is not natural.
The fifty-fourth route adds `evidence.bound54`: for an accepted-layer witness only, a method accessor is also bound
when the image symbol EXACTLY equals the map_symbol of an accepted manifest function of the SAME layer
(`evidence.layer_symbols`: source_directory -> {(VA, map_symbol)}) compiled to the target VA, and the ledger holds an
entry at exactly that VA. discover passes the group's set to `evidence.properties`, verify does the same. Everything
else is the eightieth route's. Tests ("54:", thirteen): the OSWLensFlare2 layer's pair is present; the module qualification (and its refusals); positive bind; the
dep_<VA> form unchanged; negatives: wrong VA, another class with the same method name, another layer's / no accepted
manifest set, no ledger entry at the target, case mismatch (unit and method), prefix / suffix / qualified-prefix
match, unknown or empty symbol, a declared (non-layer) witness.

## Selection

Rows from the accepted revision layers (installed first): CLS21's OSWLensFlare2-20261209 and OSWTexture2-20261209
(published sections of TOSWLensFlare / TOSWCubeMapImage) and FREE20's OSWSceneRenderPoint2-20261209 (TOSWRenderPoint,
TOSWImmaterialSceneObject's published section):
TOSWRenderPoint InstanceSize 0x4C7AC0 + InitTable 0x4C7BA2..0x4C7BB1, TOSWLensFlare 0x57F294 + 0x57F376..0x57F395,
TOSWCubeMapImage 0x4E7668 + 0x4E76DE..0x4E76E5.

## Audit items (after 100%)

* The type stub TOSWRenderPoint in the OSWLensFlare2 layer's OSWScene (property type of PreRenderPoint).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
