# Initialized DATA globals, batch 23 (IG22 code, versioned copy): a window class and an anti-aliasing table

Code: initialized-globals-22-20261205 unchanged except names (prefix `initialized_globals_23_01/`, cell-mode "both";
IG22 = IG15 + the array-low-bound pairing of COORDINATOR Q-DATA12-1). `excluded-reservations.json` is empty.
Run on main 7abb24daa + the DATA12 source revisions (all nine frozen, IG21/IG22 scratch-installed) in clone
C:/Temp/w13-DATA12, guarded inventory C:/Temp/integ12/inv-pack-D (5,612,374):
`{"targets": 696, "layers_compiled": 232, "pointer_bytes_by_rule": {}, "objects": 2, "fields": 3, "bytes": 52, "pointers": 0, "layers": 2, "mismatch_bytes": 0}`.

| Object | VA | Bytes | Layer |
| --- | --- | ---: | --- |
| GB00577DA8_G5.UtilWindowClass: TWndClass (style, cbClsExtra .. lpszMenuName; the two pointer cells lpfnWndProc 0x8F6FD0 and lpszClassName 0x8F6FF0 are refused as unbound pointers and stay) | 0x8F6FCC | 32 | pascal-game-template-bodies-UtilWindowClass-20261205 |
| GB00578238.cAAToSamples: array[1..5] of Integer = (1, 2, 2, 4, 4) (read `[F1C*4+8F6FF0h]`, low-bound pairing) | 0x8F6FF4 | 20 | pascal-game-template-bodies-AAToSamples-20261205 |

Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
