# Class metadata from compiled class witnesses, forty-first route (query results, shader LOD list)

Versioned follow-up of [class-metadata-witness-40-20261207](../class-metadata-witness-40-20261207/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_41a/`, measurement
variables `CW41_*`. Skeleton: `.local/wave13/META15W/tools/mkwn.py` (versioned copy of the fortieth route);
declarations: `mkdecl41a.py`, `mkdecl41b.py`; `mk41.sh` rebuilds the directory; helpers as in the fortieth route.

Every gate, rule and test of the fortieth route is kept unchanged. Two declared classes and one enumeration:

* **XQueryMachine.TXResult** ($70; IDR method prefix): every field from +$08 to +$68 is named by the XML attribute
  that its load routine sub_005E0CCC reads into it and its save routine sub_005E1240 writes from it; +$6C FCustom the
  child node Custom (TOSWParserStruct, typed as its nearest declarable ancestor, B2); +$04 FResults (descriptive) the
  TXResults whose routines create the result and add it to their list.
* **XShaderLOD.TXShaderLODList** ($34; detached TypeInfo unit): +$04 FList (TPersistentObjectList; the XML child
  `List`), +$08 .. +$24 the LOD distance range bounds that sub_00546C34 copies from TXShaderLOD and widens over the
  list (descriptive names after the TXShaderLOD fields), +$28 FEnabled, +$29 FChildPooled, +$2C FChildPoolMax (XML
  attributes), +$30 FChildPoolMaxSqr (descriptive: the square the setter stores).
* the enumeration **XShaderLOD.TXPoolOption** = (poNone, poLibMat, poFull), from its native TypeInfo 0x546328 (the
  type of FChildPooled; the load routine maps the attribute through the name table 0x8F6184).

## Selection

The InstanceSize cells 0x5E061C (TXResult) and 0x5463E4 (TXShaderLODList): 8 bytes, measured on the
guarded inventory v7 of main 215c70749 (C:/Temp/w14-META15W-inv/inv-w40, 5,617,147); the enumeration adds no bytes. Shared claim m15w41
(e6490ab5-49d3-46dc-96b1-3859ae30e3b7).

## Not taken

TXTerrainLocalParams (+$08 not evidenced) and TXPatternLocalZone (+$0C not evidenced), TXRenderShaderLODList (method
pointer fields, event types not evidenced), TXRenderShaderLOD (+$04 / +$08 roles not traced); the fortieth route's
not-taken list stands.
