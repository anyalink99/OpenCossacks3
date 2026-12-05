# Initialized DATA globals, batch 19 (IG15 code, versioned copy): typed constants of the DATA11 source revisions

Code: initialized-globals-15-20261204 unchanged except names (prefix `initialized_globals_19_01/`, cell-mode "both";
IG15 = IG13 route + IG14's re-cover search + the Q-DATA10-1 BSS-pointee cell rule). `excluded-reservations.json` lists the
three System import cells 0x8FBB3C/0x8FBDF0/0x8FBFF4 that initialized-globals-17-20261205 (PROP-3) owns in main, so that
the clone proposal (whose tree predates that batch) selects exactly what main's discover selects.
Run on main f3ab90c7e + the seven DATA11 source revisions (owner decision Q-DATA9-1; GLScene names under COORDINATOR
question Q-DATA11-1) frozen in clone C:/Temp/w13-DATA11, guarded stacked inventory C:/Temp/integ12/inv-C-D1:
`{"targets": 716, "layers_compiled": 233, "pointer_bytes_by_rule": {}, "objects": 9, "fields": 9, "bytes": 96, "pointers": 0, "layers": 4, "mismatch_bytes": 0}`.

| Object | VA | Bytes | Layer |
| --- | --- | ---: | --- |
| GB004F2DAC.cBigValue / cSmallValue (GLScene, +Inf/-Inf Singles) | 0x8F5BDC, 0x8F5BE0 | 8 | pascal-game-template-bodies-GLExtentsBounds-20261205 |
| GB00509758.cBigValue / cSmallValue | 0x8F5CB4, 0x8F5CB8 | 8 | same |
| XDScriptEditor.ExtendedKeys (set of Byte) | 0x8FA298 | 32 | pascal-game-template-bodies-ExtendedKeys-20261205 |
| GB007D06A4.TrackPointRoot / CollisionInterface (nil) | 0x8FA5D8, 0x8FA5DC | 8 | pascal-game-template-bodies-XGameObjectSingletons-20261205 |
| GB008EC7A8_OUT5.cColorDepthToColorBits / cDepthPrecisionToDepthBits (GLScene) | 0x8FB9C4, 0x8FB9DC | 40 | pascal-game-template-bodies-GLContextBits-20261205 |

The fill bytes 0x8FA295..0x8FA297 (`8D4000` before ExtendedKeys) stay for the DATA fill rule (next DAF copy).
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

Integration note (INTEG12, wave 13): main moved after the proposal;
`discover.py` was rerun on the guarded inventory
inv-pack-D of main dfc70e673, its result replaced the selection and the pins were renamed again
with pins_rename.py. Same scripts, no rule change.
