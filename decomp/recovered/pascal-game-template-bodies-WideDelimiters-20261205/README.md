# pascal-game-template-bodies-WideDelimiters-20261205

Revision layer of [game-template-bodies-WideDelimiters-20261205](../../experiments/game-template-bodies-WideDelimiters-20261205/README.md):
seven accepted game routines in two units, each with an initialized WideString variable (the line-break delimiter
set ` .,<TAB>:;<>?/\|+-*~`'"{}[]()!@#$%^&`).

| File | Content |
| --- | --- |
| OSWSpaceText.pas | the real unit (TypeInfo 0x53EA48): TOSWSpaceText.sub_0053F3DC (wide-text line breaker), TFontManager.NotifyClients, WordDelimiters (0x8F613C), initialization (font manager message, RegisterClass) and finalization (ReleaseFontManager placeholder) |
| GB00847E88.pas | stand-in name of the unidentified native unit IDR `_Unit354`: sub_00847E88 (prefix search in a TStrings), WordDelimiters (0x8FA7EC), compiler lifecycle only |
| OSWScene.pas | the XCliff revision's OSWScene plus TOSWImmaterialSceneObject and TOSWSceneObject (no own fields) |
| OSWContext.pas | the OSWSpaceText revision's (TOSWContextHandle, TOSWVirtualHandle) |
| OSWCollection.pas, OSWMisc.pas, OSWPersistentClasses.pas, OSWVectorTypes.pas | the XCliff revision's companions |
| GameTemplateBodiesWideDelimiters.dpr | carrier library keeping the three routines |

Supported edits: the routines' logic and the delimiter text (the literal pool and table follow the compile; their
data batch must then be rediscovered). Pending: source-edit and runtime stages, full-EXE checkpoint.
