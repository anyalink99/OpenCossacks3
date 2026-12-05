# Initialized DATA globals, batch 26 (IG25 code): objects of six DATA13 cell-reader revisions and their imported-data cells

Code: initialized-globals-25-20261205 unchanged except names (own prefix `initialized_globals_26_01/`, cell-mode "both",
DATA7 Q1 (a)/(b) and every IG9-IG25 rule, gate and pin kept). No new rule.

Inputs: six source revisions (no credit) whose bodies read their globals from a companion unit GC<key> through the
imported-data cell ({$G+}, round 30's companion-unit route, as the GLColorVectors revision does for clrYellow), so the
installed reader layer's pinned patch binds the compiled cell to the native cell and the compiled cell value is the
start of a public non-`dep_` DATA object (DATA7 Q1 (b): an unowned cell is owned with the object). Identifiers are not
evidenced in the game (owner decision Q-DATA9-1; clrLime is GLScene GLColor's name of the value).

| Revision (round, body) | Object | Bytes | Cell |
| --- | --- | ---: | --- |
| TerrainCellDefault (r82, 0x59B808) | DefaultTerrainCell 0x8F6164 | 24 | 0x8FC33C |
| TerrainSampleHeight (r78, 0x59BAF8) | TerrainSampleHeight 0x8F617C | 4 | 0x8FCCD0 |
| ClrLime (r91, 0x742C94) | clrLime 0x8F596C | 16 | 0x8FCD30 |
| BooleanFlag (r9, 0x611250) | BooleanFlag 0x8FA2E8 (+ fill) | 4 | 0x8FCD0C |
| GPUVendors (r120, 0x8D2FCC) | KnownAdapterVendors 0x8F4C94, AdapterQueried 0x8F4CD4, AdapterVendorKnown 0x8F4CD8 | 40 | 0x8FC998, 0x8FC34C, 0x8FC368 |
| ZAxisVector (r110, 0x55F5B0) | ZAxisVector 0x8F4B14 | 12 | 0x8FCA04 |

Selection and the measured discover output: see `.local/wave13/DATA13/INTEGRATION.md` (discover reruns on the
integrator's inventory after the record build). Not covered: source-edit and runtime stages (pending); full-EXE
checkpoint (integrator).
