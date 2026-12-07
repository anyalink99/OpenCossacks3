# Class metadata from compiled class witnesses, forty-fifth route (accessor-result items, Q-META15W-2)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md) through
the unpublished forty-fourth proposal (class-metadata-witness-44, superseded: its two x64 classes are part of this
route): the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_45a/`,
measurement variables `CW45_*`. Skeleton: `.local/wave13/META15W/tools/mkwn.py`; code change: `mkev45.py`;
declarations: `mkdecl44a.py`, `mkdecl45a.py`, `mkdecl45b.py`; `mk45.sh`.

## New code-item kind (COORDINATOR Q-META15W-2, 2026-12-07, extension of V4)

A field may be evidenced by an access in an accepted unit routine of another unit (`routine_kind` "other unit
routine", item `kind` "accessor result") when the accessing register provably holds an object of the class, the return
value of the class's list accessor in the same routine. `evidence.accessor_result` re-checks:

* the routine is an IDR unit routine `Unit.sub_<VA>` of another unit than the class's, with an accepted body containing
  the access, and is no method or unit routine of the class;
* the accessor is an accepted body and a routine of the declared list class's unit; the list class's declaration
  declares the return type: an indexed property of the evidenced class read by the dep_<VA> boundary of exactly the
  accessor;
* the element type is evidenced in the list's unit: an accepted routine there loads the class reference (VMT self
  cell) of the class (`element`);
* register proof (`evidence.result_registers`): a forward must-dataflow over the routine's accepted ranges (entries: the
  routine start, pushed addresses inside the ranges, i.e. exception and finally frames, and instructions without a decoded
  predecessor start empty; joins intersect); a call of the accessor defines eax, `mov r32, r32` copies, every other
  register write and every call (eax, ecx, edx under the register convention) kills; an indirect jump refuses the
  routine. At the cited instruction the base register of its only memory operand must hold the result on every path,
  with no index, the displacement inside the field and the field's access width;
* the role (name, type) comes from that routine's use, stated in name_evidence / type_evidence.

New tests cover the baseline, register copies and overwrites (also a patched image where the copy at 0x723FDE takes
ebx), the routine's own Self, an object from another accessor (0x723DA7), an accessor that is not accepted or is another
routine, a list class without the declared return type or not declared, a TObject-typed property, element evidence of
another class or outside the list unit, a routine of the class's own unit, a mismatched item or routine kind, and an
access of another field.

## Declarations

From the forty-fourth proposal (new unit x64_Linker):

* **TX64_Linker** ($10; PACKAGEINFO unit x64_Linker of its name, segment _Unit374): FPrograms (TDSList),
  FCurrentProgram (TX64_LinkerProg), FRootProgram; evidenced by Create and the segment routines sub_0052E738 (reset),
  sub_0052E74C (program adder), sub_0052E79C (return to the parent program).
* **TX64_LinkerProg** ($1C; parent TX64_Commands; PACKAGE segment mate): FProgram, FLinker, FParent from its Create.

The program objects (FRootProgram, FProgram) are typed TDSBaseObject (B2, native TDSTypeCompileBase): the linker
receives them only through sub_005300B8, whose three callers pass a TDSProgram (TDSProgram.Create in sub_00534F30) or
the result of the virtual slot $44 / $40 of the current program object (sub_005303D8 / sub_00536C4C), whose
implementations (TDSProgramBlock 0x51CF08 / 0x51CE0C, TDSTypeClass 0x51D97C / 0x51DC84, TDSProgram 0x51D4BC /
0x51D65C delegating to its block) create a TDSProgram / TDSTypeClass or return nil; both descend from
TDSTypeCompileBase. Names descriptive.

New in this route (XMapCover):

* **TXPatternCover** ($60, XMapCover, IDR method prefix): +$04..+$43, +$58, +$5C named after the XML attributes of the
  XMapCover loader sub_00730498 (PatternName .. RandomAngle, Hint, child 'Pattern Local Zones'); +$0C FPattern
  (TXPattern) from the XMapCover resolver sub_007316D4; +$44 FMapQuota, +$48 FBorderQuota, +$4C FMapPlaced,
  +$50 FBorderPlaced, +$54 FMaxCellFrequency (descriptive) by accessor-result items in the map generator's unit routines
  sub_00723E48 / sub_00723748 (_Unit313) on the result of the cover list accessor sub_00730944. TXPatternCoverList
  is amended with `property Items[Index: Integer]: TXPatternCover read dep_00730944; default;` (adder sub_00730968
  creates TXPatternCover).
* **TXPatternLocalZone** ($10) and **TXTerrainLocalParams** ($18) (XMapCover): names from the XML attributes of their
  loaders sub_00730188 / sub_00730A30; the item reference +$08 resolved by sub_00731750 / sub_0073161C (lookup
  sub_0072F904 of TXTerrainLocalParamsCollection) typed as the nearest declarable ancestor of TXTerrainLocalParamsItem
  (B2). No accessor-result items needed.

## Selection

20 bytes: the InstanceSize cells 0x52E680 (TX64_Linker), 0x52E620 (TX64_LinkerProg), 0x72EA50 (TXPatternCover),
0x72E8F4 (TXPatternLocalZone), 0x72EBB0 (TXTerrainLocalParams). Shared claims m15w44 (the x64 cells) and m15w45.

## Not taken

TXPatternFreq / TXBridgePatternFreq (XPatternFreqs: +$10 only cleared by Create, no reader); TXClimaticZoneItem
(+$24..+$33 only indexed accesses); TX64_Mnemonic (argument patterns copy only bytes 0/2/4/5 of the token descriptor;
+$0E, +$10, +$14, +$16 have no reader or writer); TXCoverMeshLibrary (+$08 only cleared by Create).
