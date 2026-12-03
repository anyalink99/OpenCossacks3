# Initialized DATA globals, batch 10: AnsiString typed constants (DATA cells)

Owner decision DATA7 Q2, 2026-12-03 (relayed by the wave-12 coordinator): **YES** - AnsiString typed constants (DATA
cell + CODE literal from one declaring-layer compile), including literals with native duplicates (wdays, 'txt')
bound by the cell's own pointer. This batch owns the DATA cells; the literal bytes in CODE are owned by
[compiled-literal-pools-4-20261203](../compiled-literal-pools-4-20261203/README.md), anchored by this batch's
placements (install this batch first).

Code: initialized-globals-9-20261203's (cell-mode.json `"off"`: no indirection-cell binding) with one more pointer
binding `literal` (plan.py docstring): a relocated dword at offset k of a paired object (an installed body reads the
object through a pinned patch; the object is a public DATA symbol of the layer's detailed MAP) whose compiled value v
lies outside compiled DATA, with an AnsiString literal at v - 8 (refcount -1, length L > 0, text without NUL, NUL).
The native object's own relocated dword at nt + k gives T; the native bytes [T - 8, T + L + 1) must equal the
compiled literal (compared only). The pointer cell is then emitted as `dd T` (placement `lit:<Ident>+k@T`,
via [literal, layer, compiled cell, v, L]).

## What this batch owns (proof base 01cf06bab, guarded inventory inv0)

**52 B**, 13 pointer cells of 7 objects, 4 chunk rows, 3 layers:

| Object | Cells | Bytes | Literal(s) |
| --- | --- | ---: | --- |
| RegExpr.RegExprSpaceChars / WordChars / LineSeparators / LinePairedSeparator (pascal-regex) | 0x8F4C4C..0x8F4C5B | 16 | 0x4AAC30, 0x4AAC40, 0x4AAC88, 0x4AAC94 (owned by compiled-literal-pools-4) |
| Indy `wdays` (pascal-network-indy-20261115) | 0x8F785C..0x8F7877 | 28 | 'Sun'..'Sat' (native duplicates; already owned) |
| `RTFConversionFormat.Extension`, `TextConversionFormat.Extension` (pascal-vcl-window-graphics) | 0x8F388C, 0x8F3898 | 8 | 'rtf' 0x450CC4, 'txt' 0x450CD0 |

The `ConversionClass` fields (offset 0, class references) stay native (unbound pointer, no rule).

Not covered: typed constants whose literal differs or that other families own. Source-edit and runtime stages are
pending; full-EXE checkpoint pending (integrator).
