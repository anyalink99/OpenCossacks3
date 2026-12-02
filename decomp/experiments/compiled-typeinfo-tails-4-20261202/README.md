# Compiled TypeInfo, batch 4: the anonymous records of the XTopology revision (owner decision 2026-12-01, elType witness v2)

Batch 4 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md) (installed in
7c678b3d6); the files are batch 3's (compiled-typeinfo-tails-3-20261202, ANONU) with the chunk prefix
`compiled_typeinfo_tails_4_31/` and the module/scratch names changed (discover.py, physical.py, routes.py, tests.py,
verify.py docstring). Same models, encoding, element witness, whole-record rule and emitter; version 1's plan.py and
describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling (`prior_manifest`).

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| XTopology `.6` (0x7D9E68, TXTopology.FZoneMap: array of `.5`) | patch of TXTopology.Destroy | 34 |
| XTopology `.5` (0x7D9E44, array of Integer) | element of `.6` | 34 |
| XTopology `.8` (0x7D9EB0, TXTopology.FPathMap: array of `.7`) | patch | 34 |
| XTopology `.7` (0x7D9E8C, array of Integer) | element of `.8` | 34 |
| XTopology `.9` (0x7D9ED4, TXTopology.FZones: array of TXTopZone) | patch | 34 |
| XTopology `.11` (0x7D9F1C, TXTopology.FCells: array of `.01`) | patch | 35 |
| XTopology `.01` (0x7D9EF8, array of an 8-byte cell record) | element of `.11` | 35 |
| TXNeighbour (0x7D9D30): size, managed field count, field type (TXTopTrackPoints), field offset | name (version 1 rule; declared in the layer) | 16 |
| **total** | layer game-template-bodies-XTopology-20261202, 8 records | **256** |

Scratch `C:/Temp/anonu/s`: HEAD 87fa9ce6b plus deliverable 1 (XStateMachine revision, batch 3) plus the source revision
[game-template-bodies-XTopology-20261202](../game-template-bodies-XTopology-20261202/README.md). Discovery read the
guarded inventory v4 of 87fa9ce6b with batch 3's 38 B marked owned (`.local/wave10/ANONU/tools/invmask.py`; the
revisions own no byte): 263 targets, 231 layers compiled, 8 records paired, 60 fields, 256 B, no mismatch.

## Not covered

XTopology `.2`/`.3` (TXTopZone's neighbour and hop arrays, 0x7D9D54/0x7D9D78): only TXTopZone.Create (0x7D9FC4, a C3
storage view) reads them; a later revision of that body into this unit would add them. TXTopZone's InitTable and the
other class data stay with the class-metadata families. Everything else as in batch 2.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
