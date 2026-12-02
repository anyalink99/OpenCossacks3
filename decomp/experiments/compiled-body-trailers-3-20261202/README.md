# Compiled body trailers, batch 3

Method, discover.py, physical.py and verify.py of [compiled-body-trailers-2-20261201](../compiled-body-trailers-2-20261201/README.md), unchanged except for the
chunk prefix `compiled_body_trailers_3_31/` and the module name (spec-name prefix), applied to the bodies installed after batch 2 ran (rounds 339-348; linker-alignment-fill-24 already owns the 2-3 B fills it reaches).

**7 pieces, 44 B, 7 layers** (scratch base local main 9c7b5c499 + the LITS families
installed before it, see INTEGRATION.md). Every value is the reader/owner layer's fresh DCC32 compile; the native
bytes are only compared.

| VA | bytes | body | layer | value |
| --- | ---: | --- | --- | --- |
| 00448F6E | 2 | DestroyLocals | pascal-vcl-142 | `8bc0` |
| 0051A9B6 | 22 | AddFunction | pascal-game-template-bodies-348-20261123 | `00000000000000000000000000008001000020000000` |
| 0070441F | 1 | sub_0070440C | pascal-game-template-bodies-2-20261123 | `90` |
| 00704FF7 | 1 | sub_00704E80 | pascal-game-template-bodies-315-20261123 | `90` |
| 008921EB | 1 | sub_008921B4 | pascal-game-template-bodies-89-20261123 | `90` |
| 008C74EA | 14 | ReplaceDialogReplaceAllStates | pascal-game-template-bodies-341-20261123 | `0000400000000200000001000000` |
| 008DFD41 | 3 | Finalization | pascal-game-template-bodies-87-20261123 | `8d4000` |

Discover on the proof base: `{"layers_compiled": 41, "pieces": 7, "bytes": 44, "layers": 7, "mismatch_pieces": 57, "mismatch_bytes": 2926}`.
excluded-reservations.json: 0 spans (none).
Source-edit and runtime stages are pending; full-EXE checkpoint pending.
