# Compiled body heads, batch 2

Method, discover.py, physical.py and verify.py of [compiled-body-heads-20261201](../compiled-body-heads-20261201/README.md), unchanged except for the
chunk prefix `compiled_body_heads_2_31/` and the module name (spec-name prefix), applied to the bodies installed after batch 1 ran (rounds 330-348).

**4 pieces, 4 B, 3 layers** (scratch base local main 9c7b5c499 + the LITS families
installed before it, see INTEGRATION.md). Every value is the reader/owner layer's fresh DCC32 compile; the native
bytes are only compared.

| VA | bytes | body | layer | value |
| --- | ---: | --- | --- | --- |
| 004C36D7 | 1 | GetFileList | pascal-game-template-bodies-341-20261123 | `00` |
| 00607D07 | 1 | GetProcessDpiAwareness | pascal-game-template-bodies-344-20261123 | `00` |
| 0070444B | 1 | sub_0070444C | pascal-game-template-bodies-XDScriptSteamAPP-20261202 | `90` |
| 00705023 | 1 | sub_00705024 | pascal-game-template-bodies-XDScriptSteamAPP-20261202 | `90` |

Discover on the proof base: `{"layers_compiled": 112, "pieces": 4, "bytes": 4, "layers": 3, "mismatch_pieces": 222, "mismatch_bytes": 4701}`.
excluded-reservations.json: 7 spans (the spans of compiled-body-trailers-3-20261202).
Source-edit and runtime stages are pending; full-EXE checkpoint pending.
