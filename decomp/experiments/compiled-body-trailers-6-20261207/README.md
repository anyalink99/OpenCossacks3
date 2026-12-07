# Compiled body trailers, batch 6

Method, discover.py, physical.py and verify.py of [compiled-body-trailers-5-20261207](../compiled-body-trailers-5-20261207/README.md),
unchanged except for the chunk prefix `compiled_body_trailers_6_31/` and the scratch path, applied to the bodies
installed since batch 5: the five source revisions of 2026-12-07 (wave 14 LIT15) whose compiles now emit the routines'
set-literal pools. excluded-reservations.json: batch 5's.

| VA | bytes | body | layer | value |
| --- | ---: | --- | --- | --- |
| 0051CF82 | 6 | TDSProgramBlock.NewProgram | pascal-game-template-bodies-DSProgramBlock-20261207 | `0000` + [7] |
| 00537BAA | 10 | TDSManager.ParseRoutine | pascal-game-template-bodies-DSRoutineHeader-20261207 | `0000` + [] (8-byte set) |
| 005909D0 | 4 | TXCloud.Reset | pascal-game-template-bodies-XClouds3-20261207 | [moNoLighting] `02000000` |
| 0067CAA0 | 4 | GUIElementInternalMouseMove | pascal-game-template-bodies-ScriptGUIMouse-20261207 | [] `00000000` |
| 0067CAF4 | 4 | GUIInternalMouseEnter | pascal-game-template-bodies-ScriptGUIMouse-20261207 | [] `00000000` |
| 0070AE84 | 4 | TXDMScript.GetSerialTypes | pascal-game-template-bodies-XDMScriptTypes-20261207 | [] `00000000` |

Expected 32 B (dry builds of the five revisions: the compiled bytes after each body equal native). The discover runs
in main on the base inventory after the revisions are frozen and recorded; its recovery targets must equal this
file. Every value is the owner layer's fresh DCC32 compile; the native bytes are only compared. Source-edit and
runtime stages pending; full-EXE checkpoint pending.
