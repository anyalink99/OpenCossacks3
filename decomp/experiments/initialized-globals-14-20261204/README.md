# Initialized DATA globals, batch 14 (IG10 route, versioned copy): AnsiString typed-constant cells of the DATA10 revisions

Owner decision DATA7 Q2 (AnsiString typed constants: DATA cell + CODE literal from one declaring-layer compile) and
Q-DATA9-1 (descriptive typed-constant names with honest comment). Code: initialized-globals-10-20261203 unchanged except
names (prefix `initialized_globals_14_01/`, cell-mode "off") and one change in the discover search (D-DATA10-1,
.local/wave13/DATA10/QUESTIONS.md): every target that the compiled layers leave without an object is covered again by
the remaining layers (IG10 retried only `dep_` stand-ins in DATA; the unit finalizations that declare these strings as
uninitialized BSS `dep_` variables hid the declaring revision layers). plan/verify/physical: names only. The literals
are owned by [compiled-literal-pools-7-20261204](../compiled-literal-pools-7-20261204/README.md) (install this first).

Run on the tree with the DATA9/DATA10 source revisions frozen and initialized-globals-13-20261204 installed (clone
work/data10-chain): discover on guarded inventory v6 5,605,731 (main 3b78b3e4e)
`{"targets": 1204, "layers_compiled": 280, "pointer_bytes_by_rule": {"literal": 80}, "objects": 20, "fields": 24, "bytes": 112, "pointers": 80, "layers": 7, "mismatch_bytes": 0}`.

| Object(s) | Cells | Bytes | Layer |
| --- | --- | ---: | --- |
| Mapi.MAPIDLL ('MAPI32.DLL') | 0x8F3880 | 4 | pascal-game-template-bodies-MapiDll-20261204 |
| OSWApplicationFileIO.ModsDirectory/ModsIniFile/DlcsDirectory/DlcsIniFile | 0x8F4D2C..0x8F4D3B | 16 | pascal-game-template-bodies-OSWFileIODirs-20261204 |
| CustomDirectory ('\customs\') | 0x8FA520 | 4 | pascal-save-replay |
| XPattern.PatternDirectory/PatternFileExt | 0x8FA524..0x8FA52B | 8 | pascal-game-template-bodies-XPatternPaths-20261204 |
| OSWObjects.TangentAttribName/BinormalAttribName | 0x8FAD8C..0x8FAD93 | 8 | pascal-game-template-bodies-OSWObjectsTangent-20261204 |
| debug.MsgStyle* (9 records: tag pointers + 4 unowned colour pairs) | 0x8FB844..0x8FB8A7 (pieces) | 68 | pascal-game-template-bodies-DebugMsgStyles-20261204 |
| frmHelloScreen.HelloScreenFileName | 0x8FB918 | 4 | pascal-game-template-bodies-HelloScreenFile-20261204 |

Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

Integration note (INTEG11, wave 13): the chain installed in main differs from the proposal's (the OSWFileIODirs and
OSWUtils/OSWImposter revisions were deferred, Q-INTEG11-1); `discover.py` was rerun on the guarded inventory
inv-pack-A of main 5f538019d, its result replaced the selection and the pins were renamed again
with pins_rename.py. Same scripts, no rule change.
