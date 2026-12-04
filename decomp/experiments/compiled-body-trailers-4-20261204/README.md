# Compiled body trailers, batch 4

Method, discover.py, physical.py and verify.py of [compiled-body-trailers-3-20261202](../compiled-body-trailers-3-20261202/README.md), unchanged except for the
chunk prefix `compiled_body_trailers_4_31/` and the module name (spec-name prefix), applied to the bodies installed after batch 3 ran
(among them round 356, InternalRender 0x86CC80).

**3 pieces, 9 B, 3 layers** (proof base main 3b78b3e4e, guarded inventory v6 5,605,731). Every value is the owner layer's
fresh DCC32 compile; the native bytes are only compared.

| VA | bytes | body | layer | value |
| --- | ---: | --- | --- | --- |
| 00404D7B | 1 | _RaiseExcept | pascal-game-template-bodies-279-20261123 | `c3` |
| 004BEE81 | 3 | xglMapTexCoordToArbitrary | pascal-opengl | `8d4000` |
| 0086CF13 | 5 | InternalRender | pascal-game-template-bodies-356-20261123 | `000000803f` (zero fill + Single 1.0 pool constant) |

Discover on the proof base: `{"layers_compiled": 33, "pieces": 3, "bytes": 9, "layers": 3, "mismatch_pieces": 42, "mismatch_bytes": 1518}`.
excluded-reservations.json: 0 spans. The Single at 0x86CF14 is also selectable by a compiled-literal-operands rerun; this
batch takes the whole 5-byte trailer instead (no literal-operands batch is proposed for it).
Source-edit and runtime stages are pending; full-EXE checkpoint pending (integrator).

Integration note (INTEG11, wave 13): main moved after the proposal; 0x4BEE81..0x4BEE84 is owned by
linker-alignment-fill-typed-7-20261204 since then. `discover.py` was rerun without --check on the guarded inventory
inv-itw4 of main fe63a741d and the result (recovery-targets.json, outputs) replaced the proposal's selection;
inputs-sha256.json re-pinned with pins_rename.py (CBT-3's pin set renamed). Same scripts, no rule change.
