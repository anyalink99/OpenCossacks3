# Initialized DATA globals, batch 22 (IG15 code + array-low-bound pairing): tables read below their start

Code: initialized-globals-15-20261204 with its own prefix `initialized_globals_22_01/` (cell-mode "both") and one change in
plan.py (COORDINATOR question Q-DATA12-1, extension of d7-array-low-bound-v1 and Q-DATA11-2): `low_bound_pairs` reads
the layer's own source-revision experiment (proof.json of the module, targets.json) and `derive` pairs an array with a
non-zero low bound: a pinned patch ct -> nt that the frozen proof records as a d7-array-low-bound-v1 binding with the
same native target, the first compiled DATA public above ct is a non-`dep_` object `Ident` at cs with
0 < d = cs - ct <= its extent, and exactly one targets.json name is `Ident`, bound to ns = nt + d -> cs <-> ns. Such a
ct is not paired by the start rule. Values are the compiled ones; every field is compared with the native bytes. Lab
negative checks (C:/Temp/w13-DATA12-lab/neg22.py on the cached compiles): no pairing when targets.json is off by 4,
without the binder record, or with a record for another native target.

Run on main 7abb24daa + the DATA12 revisions GLTextureFormats, OneOverN, ColorMaterialModes, ColorMaterialModesSm
(and initialized-globals-21-20261205 scratch-installed) in clone C:/Temp/w13-DATA12, guarded inventory
C:/Temp/integ12/inv-pack-D (5,612,374):
`{"targets": 701, "layers_compiled": 230, "pointer_bytes_by_rule": {}, "objects": 4, "fields": 4, "bytes": 156, "pointers": 0, "layers": 4, "mismatch_bytes": 0}`.

| Object | VA (read as) | Bytes | Layer |
| --- | --- | ---: | --- |
| GB005422C0sm.ColorMaterialModes: array[1..4] of Integer (GL_EMISSION, GL_AMBIENT, GL_DIFFUSE, GL_AMBIENT_AND_DIFFUSE) | 0x8F6148 (`[i*4+8F6144h]`) | 16 | pascal-game-template-bodies-ColorMaterialModesSm-20261205 |
| GB007FF020.OneOverN: array[2..20] of Single = (1/2, .., 1/20) | 0x8FA62C (`[N*4+8FA624h]`) | 76 | pascal-game-template-bodies-OneOverN-20261205 |
| GB00813AC8.ColorMaterialModes: array[1..4] of Integer (last element 0x8FA690 owned by G008FA690) | 0x8FA684 (`[i*4+8FA680h]`) | 12 | pascal-game-template-bodies-ColorMaterialModes-20261205 |
| GB0088E474.cTextureFormatToOpenGL (GLScene): array[1..14] of Integer (last element 0x8FB09C owned by G008FB09C) | 0x8FB068 (`[B9*4+8FB064h]`) | 52 | pascal-game-template-bodies-GLTextureFormats-20261205 |

Pending: COORDINATOR answer Q-DATA12-1; source-edit/runtime stages; full-EXE checkpoint (integrator).
