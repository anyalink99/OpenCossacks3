# Literal pools from a fresh compile, batch 4: AnsiString literals of typed constants

Owner decision DATA7 Q2, 2026-12-03 (relayed by the wave-12 coordinator): **YES** - an AnsiString typed constant is a
DATA cell plus a CODE literal from one declaring-layer compile; the batch owns both. The cells are
[initialized-globals-10-20261203](../initialized-globals-10-20261203/README.md) (install it first); this batch owns
the literal bytes.

Method, physical.py and the producer/adapter/verifier route of
[compiled-literal-pools-3-20261202](../compiled-literal-pools-3-20261202/README.md) (editor-type-declarations
emitter, chunk prefix `compiled_literal_pools_4_31/`), with a different read: no code reads these literals, so the
anchor is a `literal` placement of initialized-globals-10 (cell T, via [literal, layer, compiled cell C, compiled
literal v, length L]; its placements.json is pinned here). Piece = [T - 8, T + L + 1) plus the dword fill behind it,
inside one unowned run of an opaque read; value = the compiled bytes at v - 8 of a fresh compile of the layer
(pinned layout), whose compiled cell C must hold v and whose bytes at v - 8 must be an AnsiString literal of length L
(verify.py step 2). Native bytes are only compared.

## What this batch owns (proof base 01cf06bab + initialized-globals-10 installed, inventory inv0)

**112 B**, 4 pieces, 1 layer (pascal-regex), 0x004AAC28..0x004AAC98:

| Piece | Bytes | Typed constant |
| --- | ---: | --- |
| 0x4AAC28 | 16 | RegExprSpaceChars = ' '#9#10#13#12 (+ 2 B fill) |
| 0x4AAC38 | 72 | RegExprWordChars = '0123456789abc...XYZ_' |
| 0x4AAC80 | 12 | RegExprLineSeparators = #13#10 (+ 1 B fill) |
| 0x4AAC8C | 12 | RegExprLinePairedSeparator = #13#10 (+ 1 B fill) |

The other literals of initialized-globals-10 ('rtf', 'txt', wdays) are already owned by other families.
Source-edit and runtime stages are pending; full-EXE checkpoint pending (integrator).
