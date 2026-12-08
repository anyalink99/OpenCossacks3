# Class metadata from compiled class witnesses, sixty-second route (light shader, query machine, sprite effect, editor state, player zones)

Versioned follow-up of ANON17's [class-metadata-witness-61-20261208](../class-metadata-witness-61-20261208/README.md):
the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_62a/`,
measurement variables `CW62_*`. The route contains route 61's declarations and must be installed after it. Skeleton and
declarations: ANON17 lab scripts (C:/Temp/w14-ANON17-lab) `w62/mkw62.py`, `w62/lib62.py`, `w62/mkdecl62a.py` ..
`w62/mkdecl62e.py`, `w62/pins62.py`. Class list: the route-49 candidates taken over from META16 (coordinator order of
2026-12-08, recorded in META16/claims.md).

## Rule extension (COORDINATOR 2026-12-08, Q-ANON17-W61)

The thirty-seventh route's indexed element form (`kind: "indexed element"`) admits a scalar element type. The type
must be Integer or Cardinal (`SCALAR_ELEMENTS`). The field must be `array[lo..hi] of T` with literal bounds, with size
(hi - lo + 1) * 4, `element_size` 4 and scale 4. The cited access must be a whole 4-byte element. Its displacement must
equal the address of element 0, which is the field offset minus lo * 4: the compiler folds the low bound into the
displacement. The base register must hold Self (self_base37, unchanged). No record type is declared.

`evidence.indexed_element` documents the extension. There are 8 new tests: 1 accepted case and 7 refusals:
- a 0-based array;
- bounds that are not literal;
- a size that does not match the bounds;
- a Single element;
- a Word element;
- the push store, whose base register is eax rather than a callee-saved copy of Self;
- the access cited as a plain item.

Every other gate is unchanged.

## Declarations

* **XLightShader.TXLightShader** ($C4, RTTI, parent OSWTexture.TOSWShader):
  * 23 published properties, with the new enumerations TXShaderType and TXShaderTarget (TypeInfo 0x857A9C / 0x857AE0)
    and the static accessors dep_0085AB08 / dep_0085AB7C / dep_0085AC30 / dep_0085ABF8 / dep_0085AAE4.
  * Descriptive names (identifier not evidenced; role from code): FLoaded, FAppliedShaderTarget, FAppliedShaderID,
    FShaderStackCount, and FShaderStack: array[1..8] of Integer.
  * FShaderStack is reached as [Self + count * 4 + $9C]. The push routine 0x85ADE4 stores at index count after the
    increment; the pop routine 0x85AE08 reads before the decrement.
  * Only the pop access is cited: the push routine keeps Self in eax.
  * Amendments: TXPHDRCollection.FLightShader and TOSWAnimatedSpriteFXRenderer.FLightShader now have their native type
    TXLightShader; they were TOSWShader (B2).
* **XQueryMachine**:
  * TXExecutedEvent ($C, IDR method prefix): FSender and FEventKind (Byte), both constructor arguments with
    descriptive names.
  * TXQueryMachine ($A0, RTTI):
    * 16 script-event strings and FQuestProgressInterval are named after the XML attributes of the save routine
      0x5E40E8 / load routine 0x5E2B68.
    * FQueries / FCustomQueries / FQuestQueries (TXQueries) are named after the 'queries' / 'custom' / 'quest'
      elements.
    * Descriptive names: FStateMachine (B2: TXStateMachine), FExecutedEvent, FEventStack, FQueryFiles (TStringList),
      FLocaleTableList (B2: TXLocaleTableList), FQuestProgress (Double, $A8-aligned at +$80).
    * Amendment: TXQueries.FOwner now has its native type TXQueryMachine (it was B2).
* **frmAIXEditor.TAIXEditorState** ($C, IDR method prefix, new declaration unit): FState (B2: TXBaseState) and FEditor
  (B2: TSynEdit as TCustomControl; type_code 0x8C6FC1).
* **XGroupDataViewer.TXPlayerZonesCollection** ($2C, RTTI): FOwner (as TXGroupDataViewerCollection.FOwner, B2), plus
  FFollowGround, FRadiusFactor, FHeight and FSegmentLength, descriptive names from the zone outline routine 0x5D90C8.
* **OSWSpriteFX.TOSWBSpriteFX** ($3C, RTTI):
  * 16 fields named after the XML attributes that the attribute loaders 0x7F9FD0 / 0x7FA4F8 / 0x7FA588 / 0x7FABDC
    compare before storing each one.
  * Descriptive names: FManager (TOSWSpriteFXManager) and FSprite (B2: TOSWSprite as TOSWCustomSceneObject).

## Not taken

* The META16 candidates whose fields are only zero-stored by their constructors, such as TXLocaleTableList,
  TXCoverMeshLibrary, TXSchemeDonjon, TXLensFlareData and TXMeshObjectsData. Under the coordinator's rule of
  2026-12-08 these fields get FUnknown<OFF> with an honest comment. That is left for a later route.
* XTrackPoint.TXTrackPoint and TXTrackPointPointInfo: no unit evidence.

## Naturalness-audit list (new)

* Descriptive role names, each with the comment "identifier not evidenced; role from code". They are listed above.
* Width typing (A): TXExecutedEvent.FEventKind.
* The scalar element array TXLightShader.FShaderStack.
* B2 types: FStateMachine, FLocaleTableList, FState, FEditor, FSprite and the TXPlayerZonesCollection owner.

## Selection

74 bytes in 14 classes, measured on INTEG15's guarded inventory C:/Temp/integ15/inv-pack-6 (main 6fd6f73a4, 5,618,162),
where route 61 is not yet installed. 50 of those bytes are route 61's own rows (8 classes, the same rows as its
selection). The new rows of this route are 24 bytes in 6 classes:

| Class | Bytes | Rows |
| --- | --- | --- |
| XGroupDataViewer.TXPlayerZonesCollection | 4 | InstanceSize 0x5D6E70 |
| XQueryMachine.TXExecutedEvent | 4 | InstanceSize 0x5E05C0 |
| XQueryMachine.TXQueryMachine | 4 | InstanceSize 0x5E087C |
| OSWSpriteFX.TOSWBSpriteFX | 4 | InstanceSize 0x7F8A38 |
| XLightShader.TXLightShader | 4 | InstanceSize 0x858320 |
| frmAIXEditor.TAIXEditorState | 4 | InstanceSize 0x8C2520 |

The other header rows and class names of these classes are already owned. On the pack-6 inventory: discover found
988 witnessed classes, 853 of them accepted; --check passed; tests 202/202. After route 61 is installed, rerun discover
(which writes the selection) and then --check on that inventory. The expected result is the 24 bytes above.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
