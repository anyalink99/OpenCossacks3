# Class metadata from compiled class witnesses, forty-second route (water uniforms, cover objects, HDR presets, light patterns)

Versioned follow-up of [class-metadata-witness-41-20261207](../class-metadata-witness-41-20261207/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_42a/`, measurement
variables `CW42_*`. Skeleton: `.local/wave13/META15W/tools/mkwn.py`; declarations: `mkdecl42a.py` .. `mkdecl42d.py`
(42d uses CORE14's `lib34.py` for the published section); `mk42.sh` rebuilds the directory.

Every gate, rule and test of the forty-first route is kept unchanged. Four declared classes:

* **XWaterShader.TXWaterUniforms** ($80; IDR method prefix; new unit): thirty uniform-name Strings named after the XML
  attributes `f<Name>` of the load routine sub_00854398 (defaults sub_00853AD4, binding sub_00854054), and
  FWaterStates: TXWaterStates (+$7C). TXWaterState has no native TypeInfo: its values are the name table 0x8FABB0 in
  table order; the type names are descriptive (after the attribute fWaterStates).
* **XCover.TXCoverObj** ($38): attributes MaxFreq .. NumCells of the load routine sub_00575D94, the lists of the child
  nodes meshindices / meshfreqs / materialindices (TIntegerList, TSingleList as B2), FTotalFreq descriptive.
* **XPHDR.TXPHDRItem** ($D0; IDR segment TypeInfo unit): the 45 XML attributes of the load routine sub_005D570C,
  FGammaTexName via its setter, FGammaLibMaterial descriptive (TOSWLibMaterial as B2).
* **XLightPatterns.TXLightPattern** ($134; RTTI unit; parent TCollectionItem): 27 published properties (field
  accessors) and the other XML attributes of the load routine sub_007E9058; FLightSourceManager the child list
  (TXLightSourceDataList as B2).

## Selection

16 bytes: the InstanceSize cells 0x8535E8, 0x5745FC, 0x5D16AC, 0x7E63C8, measured on the guarded inventory v7 of main
bd6c5b978 (C:/Temp/w14-META15W-inv/inv-w41, 5,617,402). Shared claim m15w42 (6a198e66-d32f-47a0-9818-338e99d51595).

## Not taken

TXPatternCover (+$0C and +$44 .. +$54 not evidenced), TXCoverMeshLibrary (+$08 .. +$10 not traced),
TXLightSourceDataList (+$08 .. +$14 roles not traced), the OSWMod classes (their Int64 fields have no real 8-byte
access, so the Q-META13-4 / Q-CORE14-1 dword-pair form cannot apply).
