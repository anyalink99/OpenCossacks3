# Class metadata from compiled class witnesses, seventy-first route (cursor item, AIX script editor forms)

Versioned follow-up of META19's [class-metadata-witness-70-20261208](../class-metadata-witness-70-20261208/README.md)
(install route 70 first): the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix
`class_metadata_witness_71a/`, measurement variables `CW71_*`. The route adds declarations only (no new evidence form);
it carries route 70's declarations unchanged. Generators (`.local/wave13/META19/tools71/`): `mkw71.py` (skeleton),
`lib71.py`, `mkdecl71a.py` .. `mkdecl71c.py`, `ft71.py` (FieldTable component classes), `pins71.py`. Class list:
META19/scope.md.

## Declarations

* **XCursor.TXCursorItem** ($34): nine published fields (Cursor, Name, FileIcon, FileTexture, Material read-only,
  CursorWidth, CursorHeight, SpotX, SpotY) and FCursorHandle (+$30, HCURSOR: the result of LoadCursorFromFileA /
  CreateIconIndirect, released by DestroyCursor in Destroy).
* **frmStateMachines.TFormStateMachines** ($334, new declared unit): published components (FieldTable),
  FGlobalScript (+$32C, Pointer: compared with nil and dereferenced only) and FStateMachines (+$330, TObject: passed as
  Self to the list routines of the unnamed unit _Unit307).
* **frmAIXEditor.TAIXEditor** ($534, new declared unit): 125 published components (FieldTable) and the editor state:
  FDebugMode (+$4EC), the parameterless events FOnEditorDeactivate / FOnEditorActivate (+$4F0 / +$4F8, new method type
  TAIXEditorEvent), FCodeChanged / FReplaceInCurrentState (+$500 / +$501), FStateMachine / FStateMachines (+$504 /
  +$510, TObject), FFindIndex / FLastStateIndex (+$508 / +$50C), four Strings (+$514..+$520), FHighlighter (+$524, B2
  for TSynPasSyn), FUnknown528 (zero-store rule), FSearchEngine (+$52C, B2 for TSynEditSearch), FStates (+$530,
  TPersistentObjectList).

All non-published names are descriptive ("identifier not evidenced; role from code"), as decided by the coordinator for
all class witnesses (decision (A), 2026-12-08).

## Naturalness-audit list (new)

* Descriptive role names (listed above), each with the comment "identifier not evidenced; role from code".
* B2 types: TAIXEditor.FHighlighter, TAIXEditor.FSearchEngine.
* TObject for object references of no evidenced class (TFormStateMachines.FStateMachines, TAIXEditor.FStateMachine /
  FStateMachines); Pointer for TFormStateMachines.FGlobalScript (dereferenced only; type not evidenced).
* The method type TAIXEditorEvent (type name descriptive).
* The zero-store field TAIXEditor.FUnknown528 (zero-store rule).

## Selection

52 B measured on inventory pack 7 (before route 70 is installed): the VMT InstanceSize rows of 13 declared classes,
40 B of them route 70's; 12 B new (provenance declared; discover --check passed and tests 194/194 in the LIGHT lane,
2026-12-08). After route 70 is installed, rediscover: expected 12 B.

| Row (InstanceSize) | Class | Bytes | Route |
|---|---|---|---|
| 0x4C1FD0 | OSWGraphics.TOSWBitmap32 | 4 | 70 |
| 0x4E7000 | OSWTexture.TOSWRefTextureImage | 4 | 70 |
| 0x4E7520 | OSWTexture.TOSWDDSImage | 4 | 70 |
| 0x5A5DB8 | XCursor.TXCursorItem | 4 | 71 |
| 0x5D9700 | XHighlight.TXHighlightRender | 4 | 70 |
| 0x5FA28C | XDScriptEditor.TExecuteForm | 4 | 70 |
| 0x75F304 | XParticleFX.TXPFXSourceLibrary | 4 | 70 |
| 0x87049C | XMaterialLibraryInterface.TXMaterialLibraryInterfaceItem | 4 | 70 |
| 0x89F068 | frmAIXVarsEditor.TAIXVarsEditor | 4 | 70 |
| 0x89F7EC | frmScriptFieldsList.TFrmScriptFields | 4 | 70 |
| 0x8C0B54 | frmAIXArgsEditor.TAIXArgsEditor | 4 | 70 |
| 0x8C136C | frmStateMachines.TFormStateMachines | 4 | 71 |
| 0x8C2580 | frmAIXEditor.TAIXEditor | 4 | 71 |

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
