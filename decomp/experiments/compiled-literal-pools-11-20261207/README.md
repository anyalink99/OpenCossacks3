# Compiled literal pools, batch 11 (CLP-9 code + PChar pieces): the literals of initialized-globals-27

Code: compiled-literal-pools-9-20261205 unchanged except names (prefix `compiled_literal_pools_11_31/`, anchor batch
initialized-globals-27-20261207, which must be installed) and the `pchar` placements of that batch (COORDINATOR
Q-LIT14-1): for a PChar the piece is [T, T + L + 1) plus the compiler's dword fill behind it (no header; `HEADS` in
discover.py, checked again in verify.py: the compiled cell holds v, the compiled text is L non-NUL bytes and #0, and
the compiled piece equals the row value and the native bytes). AnsiString pieces are unchanged ([T - 8, T + L + 1) + fill).

Discover (clone, inv-main-ctt75, IG27 installed):
`{"layers_compiled": 2, "pieces": 2, "bytes": 28, "layers": 2, "mismatch_pieces": 0, "mismatch_bytes": 0, "code_piece_bytes": 0}`.

| Literal | VA | Bytes | Layer |
| --- | --- | ---: | --- |
| 'OSWUtilWindow'#0 + 2 zero bytes (PChar) | 0x577D98..0x577DA8 | 16 | UtilWindowClass revision |
| '0.0' AnsiString object | 0x70EF6C..0x70EF78 | 12 | XProjectBuildVersion revision |

Not covered: the code fill 0x577D95 (`8D4000`) and 0x70EF6B (`90`) in front of the literals. Pending: source-edit/runtime
stages; full-EXE checkpoint (integrator).
