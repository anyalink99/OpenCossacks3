# Compiled body trailers, batch 5

Method, discover.py, physical.py and verify.py of [compiled-body-trailers-4-20261204](../compiled-body-trailers-4-20261204/README.md),
unchanged except for the chunk prefix `compiled_body_trailers_5_31/` and the scratch path, applied to the bodies
installed since batch 4 (among them the SetResultConstants revision, whose compile now emits the set-constant pool).
excluded-reservations.json: 0x554383 and 0x7059D7 (1 B each, DATA14W's linker-alignment-fill-44) and the fills in front
of three anonymous TypeInfo records, 0x4204FA (2 B), 0x6A930D (3 B), 0x6AFEC9 (3 B) (typed-fill family of DATA14W).

Discover (clone C:/Temp/w14-LIT14 with initialized-globals-27 and compiled-literal-pools-11 installed, inventory
inv-main-ctt75): `{"layers_compiled": 13, "pieces": 4, "bytes": 21, "layers": 4, "mismatch_pieces": 10, "mismatch_bytes": 327}`.
The two one-to-three-byte code fills in front of the typed-constant literals of compiled-literal-pools-11 are the
trailers of the routines before them (the compiled bytes equal native).

| VA | bytes | body | layer | value |
| --- | ---: | --- | --- | --- |
| 00577D95 | 3 | UnTrackWindow (before 'OSWUtilWindow') | pascal-game-template-bodies-OSWWin32Track-20261202 | `8d4000` |
| 006ED1C5 | 3 | GB006ED18C | pascal-game-template-bodies-154-20261123 | `8d4000` |
| 0070EF6B | 1 | GB0070EF3C_P4 (before '0.0') | pascal-game-template-bodies-220-20261123 | `90` |
| 00864A2E | 14 | sub_008649F8 | pascal-game-template-bodies-SetResultConstants-20261207 | `0000` + [6], [7], [16] |

Every value is the owner layer's fresh DCC32 compile; the native bytes are only compared. Source-edit and runtime
stages pending; full-EXE checkpoint pending.
