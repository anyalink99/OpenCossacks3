# Class metadata from compiled class witnesses, sixty-fifth route (edit control, progress thread, bitmap fonts)

Versioned follow-up of ANON17's [class-metadata-witness-64-20261208](../class-metadata-witness-64-20261208/README.md):
the same witness compile, gates, bindings, emitter and replay; chunk prefix `class_metadata_witness_65a/`, measurement
variables `CW65_*`. The route contains the declarations of routes 61-64 and must be installed after them. Skeleton and
declarations: ANON17 lab scripts (C:/Temp/w14-ANON17-lab) `w65/mkw65.py`, `w65/lib65.py`, `w65/mkdecl65a.py`,
`w65/mkdecl65b.py`, `w65/pins65.py`.

## Rule extensions (COORDINATOR 2026-12-08)

* **Q-ANON17-W65-1, library block alignment.** `block_align` may name a library ancestor (`library_unit`) that is in
  the native parent chain and is not declared by the group. `witness.library_block` compiles a probe library with the
  pinned compiler and library (`TProbe = class(<Unit>.<Ancestor>) Probe: Byte; end;`). The compiled ancestor
  InstanceSize must equal the native one; the probe's block start must equal the parent InstanceSize rounded up to 8.
  For Classes.TThread: InstanceSize $3C, block start $40 (FOnTerminate is an 8-aligned method pointer).
* **Q-ANON17-W64-1, named dynamic arrays.** An InitTable field with `named_dynarray: true` is typed with a named
  tkDynArray. Static gate (`evidence.named_dynarray_field`): the native InitTable entry is a named tkDynArray whose
  name is the field type, whose element is unmanaged (elType and elType2 nil) and whose DynUnitName is the class's
  unit; the unit's declaration file declares `T = array of E` once and E as a record. Compiled gate
  (`evidence.named_dynarray_equal`, used by `discover.compare`): the witness TypeInfo equals the native one byte for
  byte (name, elSize, elType, varType, elType2, DynUnitName).

11 new tests ("65: ..."): 2 accepted cases and 9 refusals:
- block_align: a library class outside the parent chain (TList); a wrong library unit (SysUtils.TThread does not
  compile); a chain class whose compiled block differs (System.TObject);
- named dynamic arrays: a wrong type name; another unit; a managed element (static); a wrong element size, a managed
  element and a wrong unit name in the witness TypeInfo (compiled comparison).

Every other gate is unchanged.

## Declarations

* **XEditControl.TXEditControl** ($290, RTTI unit, parent OSWGui.TOSWImageGuiControl $264; new declaration unit):
  * FNormalMat, FHoverMat, FEditFilter (InitTable Strings), FSelStart, FEditChar (Char, '|' by default), FMaxLength:
    named after the XML attributes of the load routine 0x5A7624.
  * Descriptive (identifier not evidenced; role from code): FDrawOffset (+$288, draw argument, reset to 0) and
    FWantReturns (+$28C, the key routine accepts #13 only when set).
  * FUnknown270 / FUnknown274: never-accessed spans (owner decision 2026-12-07).
  * Own field block at $268 (`block_align`, ancestor TOSWImageGuiControl): an Integer at $264 compiled to $294.
* **XGui.TXProgressControl** ($44, IDR method prefix, parent Classes.TThread $3C): FBaseControl (+$40, B2
  TOSWImageGuiControl for TXBaseControl; descriptive), the TXBaseControl that creates the thread (0x76B808). Own field
  block at $40 by the library block alignment (Q-ANON17-W65-1).
* **OSWBitmapFont**:
  * the record TOSWCharInfo (Width, Rect: TRect, PixelW, PixelH, OffsX, OffsY; $24 bytes), named after the XML
    attributes that the XFont loader 0x5A4270 reads into each element; the game script functions
    Get/SetGUIFontCharWidth and Get/SetGUIFontCharOffsetX confirm Width / OffsX;
  * TOSWCharInfoArray = array of TOSWCharInfo (the named tkDynArray, Q-ANON17-W64-1);
  * TOSWCustomBitmapFont ($54, RTTI unit, parent OSWMisc.TOSWUpdateAbleComponent $30): FMaterial, FHSpace, FVSpace,
    FMaxChar, FCharHeight, FFamily after the loader's attributes / elements; FUsers (TList) and FCharInfos
    descriptive; FUnknown50 (String; cleared by the constructor and copied by Assign; role not evidenced);
  * TOSWBitmapFont ($54): published HSpace / VSpace on the parent fields (setters dep_0053CF50 / dep_0053CF60,
    default 1).
  * Amendments: TFontFamily.FFont, TFontFamilyMember.FFont and OSWGui.TOSWBaseGuiTextControl.FBitmapFont now have
    their native type TOSWCustomBitmapFont (were TOSWUpdateAbleComponent, B2).
