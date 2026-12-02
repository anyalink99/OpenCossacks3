# Compiled TypeInfo, batch 3: the anonymous record of the XStateMachine revision (owner decision 2026-12-01, elType witness v2)

Batch 3 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md) (installed in
7c678b3d6). The files are that family's, unchanged except for the chunk prefix `compiled_typeinfo_tails_3_31/`
(discover.py, physical.py, verify.py docstring), the module names of physical.py/routes.py and the scratch-directory
prefixes (discover.py, tests.py). Same models, encoding, element witness, whole-record rule and emitter; version 1's
plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling
(`prior_manifest`) like batch 2.

## What it owns

| Record | Layer | Bytes |
| --- | --- | ---: |
| XStateMachine `.2` (0x8622EC: TXStateMachineStack's array of TXStateMachineStackItem; self, kind, name, element size/type, varType, element type 2, unit) | game-template-bodies-XStateMachine-20261202 (patch of TXStateMachineStack.sub_00865458) | 38 |

Scratch `C:/Temp/anonu/s`: HEAD 87fa9ce6b plus the source revision
[game-template-bodies-XStateMachine-20261202](../game-template-bodies-XStateMachine-20261202/README.md) (ANONU), which
gives the template body 0x865458 its real unit. Discovery read the guarded inventory v4 of 87fa9ce6b (numerator
5,582,297; the revision owns no byte): 264 targets, 232 layers compiled, 1 record paired, 8 fields, 38 B, no
mismatch. Every template reader of `.2` (rounds 131, 133, 136, 142) compiles the right ordinal under a `GB<VA>` unit,
so DynUnitName differs and the whole-record rule refused it until the revision.

## Not covered

The other template-unit records with the right ordinal (XTopology, XDecal, OSWWin32Context, XAIRegion, XPatternMask,
XStretchBrush, OSWAtmosphere, OSWSpaceText, XPerformanceView, OSWOctree, OSWMeshUtils, OSWScreen) need their own
revisions (`.local/wave8/ANON3/blockers.json`, `.local/wave10/ANONU/`); everything else as in batch 2.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
