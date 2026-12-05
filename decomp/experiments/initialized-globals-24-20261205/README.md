# Initialized DATA globals, batch 24 (IG22 code, versioned copy): GLScene extent seeds and a signed step table

Code: initialized-globals-22-20261205 unchanged except names (prefix `initialized_globals_24_01/`, cell-mode "both").
`excluded-reservations.json` is empty. Run on main 7abb24daa + the DATA12 source revisions (IG21-IG23 scratch-installed)
in clone C:/Temp/w13-DATA12, guarded inventory C:/Temp/integ12/inv-pack-D (5,612,374):
`{"targets": 696, "layers_compiled": 233, "pointer_bytes_by_rule": {}, "objects": 3, "fields": 3, "bytes": 13, "pointers": 0, "layers": 2, "mismatch_bytes": 0}`.

| Object | VA | Bytes | Layer |
| --- | --- | ---: | --- |
| GB00505D98.cBigValue / cSmallValue (GLScene, +Inf/-Inf Singles) | 0x8F5C98, 0x8F5C9C | 8 | pascal-game-template-bodies-GLExtentsBounds2-20261205 |
| GB00831E10.SignedSteps: array[0..4] of ShortInt = (-2, -1, 0, 1, 2) | 0x8FA718 | 5 | pascal-game-template-bodies-SignedSteps-20261205 |

The `8D4000` fill 0x8FA71D..0x8FA71F after SignedSteps stays for the DATA fill rule.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
