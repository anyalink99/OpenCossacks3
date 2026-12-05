# Initialized DATA globals, batch 21 (IG15 code, versioned copy): globals of the DATA12 source revisions

Code: initialized-globals-15-20261204 unchanged except names (prefix `initialized_globals_21_01/`, cell-mode "both";
IG15 = IG13 route + IG14's re-cover search + the Q-DATA10-1 BSS-pointee cell rule). `excluded-reservations.json` is
empty. Run on main 7abb24daa + the DATA12 source revisions FrameRecord, CubeMapFaceAttribs and BytePairs (owner
decision Q-DATA9-1, descriptive identifiers; their builders use the declared-global spans of COORDINATOR Q-DATA11-2 for
the interior fields) frozen in clone C:/Temp/w13-DATA12, guarded inventory C:/Temp/integ12/inv-pack-D (5,612,374):
`{"targets": 709, "layers_compiled": 231, "pointer_bytes_by_rule": {}, "objects": 4, "fields": 4, "bytes": 50, "pointers": 0, "layers": 3, "mismatch_bytes": 0}`.

| Object | VA | Bytes | Layer |
| --- | --- | ---: | --- |
| GB008520A8.FrameRecord (TG32 = (0, 0, 0.0, 0.0, 1.0)) | 0x8FAB90 | 32 | pascal-game-template-bodies-FrameRecord-20261205 |
| GB00578C44_P4a.CubeMapFaceAttribs (array[0..2] of Integer = (WGL_CUBE_MAP_FACE_ARB, 0, 0)) | 0x8F7010 | 12 | pascal-game-template-bodies-CubeMapFaceAttribs-20261205 |
| GB00541840.BytePairA (array[0..1] of Byte = (0, 0); its extent up to BytePairB includes DCC32's `8BC0` fill) | 0x8F6140 | 4 | pascal-game-template-bodies-BytePairs-20261205 |
| GB00541840.BytePairB | 0x8F6144 | 2 | same |

The fill 0x8F6146..0x8F6147 (`8BC0` after BytePairB, the last DATA public of its compile) stays for the DATA fill rule.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
