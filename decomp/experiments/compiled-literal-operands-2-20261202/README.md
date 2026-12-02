# Compiled literal operands, batch 2

Method, discover.py, physical.py and verify.py of [compiled-literal-operands-20261130](../compiled-literal-operands-20261130/README.md), unchanged except for the
chunk prefix `compiled_literal_operands_2_30/` and the module name (spec-name prefix), applied to the width reads of bodies installed after batch 1 ran.

**1 pieces, 4 B, 1 layers** (scratch base local main 9c7b5c499 + the LITS families
installed before it, see INTEGRATION.md). Every value is the reader/owner layer's fresh DCC32 compile; the native
bytes are only compared.

| VA | bytes | body | layer | value |
| --- | ---: | --- | --- | --- |
| 00535690 | 4 | Compile | pascal-game-template-bodies-345-20261123 | `00010000` |

Discover on the proof base: `{"layers_compiled": 6, "literals": 1, "bytes": 4, "by_width": {"4": 4}, "layers": 1, "mismatch_bytes": 6}`.
excluded-reservations.json: 11 spans (the spans of compiled-body-trailers-3-20261202, compiled-body-heads-2-20261202).
Source-edit and runtime stages are pending; full-EXE checkpoint pending.
