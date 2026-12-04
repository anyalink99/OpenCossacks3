# Literal pools from a fresh compile, batch 7: AnsiString literals of the DATA10 typed constants

Owner decision DATA7 Q2 (an AnsiString typed constant is a DATA cell plus a CODE literal from one declaring-layer
compile; the batch owns both) and Q-DATA9-1. Code: compiled-literal-pools-4-20261203 unchanged except names (chunk
prefix `compiled_literal_pools_7_31/`, anchor batch initialized-globals-14-20261204 instead of initialized-globals-10:
its `literal` placements, SHA-pinned). Install [initialized-globals-14-20261204](../initialized-globals-14-20261204/README.md) first.
Piece = [T - 8, T + L + 1) plus the dword fill behind it; value = the compiled bytes of a fresh compile of the
declaring layer; native bytes only compared.

Discover on guarded inventory v6 5,605,731 + the DATA9/DATA10 revisions + initialized-globals-13/14 installed (clone
work/data10-chain): `{"layers_compiled": 7, "pieces": 20, "bytes": 364, "layers": 7, "mismatch_pieces": 0, "mismatch_bytes": 0}`.

| Literals | Range | Bytes |
| --- | --- | ---: |
| 'MAPI32.DLL' (Mapi.MAPIDLL) | 0x44A6CC..0x44A6E0 | 20 |
| 'mods', 'mods.ini', 'dlcs', 'dlcs.ini' (OSWApplicationFileIO) | 0x4C30E0..0x4C3128 | 72 |
| '\customs\' (pascal-save-replay CustomDirectory) | 0x73723C..0x737250 | 20 |
| '.\data\pattern\', '.pattern' (XPattern) | 0x7541E4..0x754210 | 44 |
| 'Tangent', 'Binormal' (OSWObjects) | 0x875004..0x875028 | 36 |
| 'NORMAL' .. 'TIM' (debug message styles, 9) | 0x8CE1C4..0x8CE248 | 132 |
| '.\data\images\helloscreen.bmp' (frmHelloScreen) | 0x8D3494..0x8D34BC | 40 |

Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

Integration note (INTEG11, wave 13): the OSWFileIODirs revision was deferred (Q-INTEG11-1), so IG14 holds no
Mods/Dlcs cells; `discover.py` was rerun on the guarded inventory inv-pack-B of main 65409d153, its
result replaced the selection and the pins were mapped again with pins_map.py. Same scripts, no rule change.
