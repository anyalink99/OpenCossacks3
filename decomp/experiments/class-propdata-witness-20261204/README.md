# Class metadata from compiled class witnesses: published PropInfo records (PropData) and OSWContext enumerations

Versioned copy of [class-metadata-witness-13-20261204](../class-metadata-witness-13-20261204/README.md) (wave 13
TINFO, owner question Q-TINFO-1): the same witness compile, provenance kinds, natural() gate, ancestor rule, property
gate, V2/V4 gates, type-stub rule, unit evidence, bindings, emitter and replay; chunk prefix
`class_propdata_witness_32/`, measurement variables `CWP_*`. Every test of the thirteenth route is kept (62) and 10
are added (72/72).

## What changes

* **PropData roles (`pd.*`).** Every earlier route compiled the declared classes and required each own PropInfo
  record of the witness to equal the native one (evidence.properties, role `ti.props`), but never selected those
  bytes. For a class whose `ti.props` gate passes, this route also observes the PropData of its class TypeInfo
  (witness.Image.prop_fields, TypInfo.pas layout): the own count (2), and per property PropType (4), GetProc,
  SetProc, StoredProc (4 each), Index, Default (4 each), NameIndex (2) and Name (ShortString).
  * PropType is a PPTypeInfo: it is bound, never copied. Both cells are relocated, the compiled and native
    TypeInfo have the same kind and name, the native TypeInfo of that kind+name is unique and the cell is its self
    cell (the rule of the InitTable field types); bindings.json records target, kind and name, and witness.fields /
    verify.py re-check them.
  * GetProc/SetProc/StoredProc are observed only when the native value is a constant: a field accessor
    (`$FFxxxxxx`), a virtual slot (`$FExxxxxx`, the slot method bound to the installed body by the property gate /
    V2 slot gate), 0 or 1 (stored). Static method addresses are never selected (they belong to
    property-accessor-pointers-20261130).
  * The other fields are compiled bytes compared with the native bytes.
* **Selection limited to `pd.*` and `enum.*` roles** (discover.SELECTED), so this route never selects the
  header/InstanceSize/InitTable roles of the earlier routes (disjoint from parallel witness work).
* **Declared unit OSWContext** ([declarations/OSWContext.pas](declarations/OSWContext.pas)): the four enumerations of
  the native OSWContext TypeInfo (0x4BF080, 0x4BF0D8, 0x4BF114, 0x4BF160, EnumUnitName OSWContext) in native order,
  names and values from the game RTTI. Their heads (self, kind, name) are owned by editor-type-declarations; the
  existing enum witness roles select the tails (ordinal type, range, BaseType, names, unit name).

## Selection (inventory v6 of main 082211925, C:/Temp/integ10/inv-m10): 614 B, 127 fields

| Record | Bytes |
| --- | ---: |
| XVideoPlayer.TXBaseVideoPlayer PropData (0x8D188E, 7 properties; 5 static setter cells excluded) | 236 |
| XVideoPlayer.TXVideoPlayer PropData (0x8D1AA6, 3 properties; Handle setter cell excluded) | 103 |
| XVideoPlayer.TXVideoPlayList PropData (0x8D1BD0, 2 properties) | 80 |
| WinMain.TMainForm PropData count (0x8EE39D, 0 own properties) | 2 |
| OSWContext.TOSWAntiAliasing tail (0x4BF092) | 65 |
| OSWContext.TVSyncMode tail (0x4BF0E4) | 42 |
| OSWContext.TOSWRenderTextureTarget tail (0x4BF12D) | 47 |
| OSWContext.TOSWRenderTextureFormat tail (0x4BF179) | 39 |

Alignment fill after the PropData (0x8D198E 2 B, 0x8D1B11 3 B, 0x8EE39F 1 B) and after the TOSWAntiAliasing /
TVSyncMode tails (0x4BF0D3 1 B, 0x4BF10E 2 B) is not TypeInfo and is left to the fill families.

## Tests added (tests.py)

PropData layout of TXBaseVideoPlayer; only pd./enum. roles selected; no static method accessor selected; every
selected PropType a relocated self cell of a unique TypeInfo; refused: PropType bound to another type name or kind;
compiled witnesses refused by the property gate (so no PropData of the class): Default changed, property renamed,
stored False, virtual getter in another slot.

Full EXE checkpoint, source-edit and runtime stages are pending (as for the other witness routes).
