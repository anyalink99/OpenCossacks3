# Class metadata from compiled class witnesses, thirty-ninth route (light patterns and the colour table interface)

Versioned follow-up of [class-metadata-witness-38-20261207](../class-metadata-witness-38-20261207/README.md). It keeps
the same witness compile, gates, rules, bindings, emitter and replay. The chunk prefix is
`class_metadata_witness_39a/` and the measurement variables are `CW39_*`.

* Skeleton: `.local/wave13/CORE15/tools/mkw39.py`.
* Rule texts: `rule39_def.py.txt`, `rule39_kind.py.txt`.
* Tests: `tests39.py.txt`.
* Declarations: `mkdecl39a.py`, `mkdecl39b.py`, `mkdecl39c.py` (helpers `mkdecl39a_lib.py`).

Every earlier rule is unchanged. The new item kind applies only where a declaration names it.

## Declared classes

* `XLightPatterns.TXLightSourceDataList` ($20): the list its constructor creates (FItems), the integer and Boolean
  values its loader 0x7E7560 reads from the XML attributes MainIndex, ShadowIndex, LensFlareIndex, MoonIndex and
  Attached (names: the attribute literals, route-18 precedent), and FOwner, the collection its two callers pass to the
  constructor (TCollection; descriptive name, role from code).
* `XLightPatterns.TXLightPattern` ($134): published fields from RTTI; every other field named by the XML attribute
  its loader 0x7E9058 reads into it (SkyVisible .. SkySceneScaleY, AirWindVector, AirWindVectorTarget). TVector
  fields by form (a) block copies, the TAffineVector SkyScaleFactor by its three dword stores.
* `XLightPatterns.TXLightPatterns` ($144): published fields from RTTI; +$2C .. +$13B are the blend start values: the
  snapshot routine 0x7EA618 stores the environment's current values there and the blend routine 0x7EAB5C lerps each
  towards the target TXLightPattern field at the offset - 8. Each takes that field's type and the descriptive name
  FStart<field> (identifier not evidenced; role from code).
* `XColorTable.TXColorTableInterface` ($48): the twelve TXColorTable its constructor creates (indexed element item)
  and the fields of its detached TypeInfo record's PropInfo (DateTimeManager, StaticTables, LightPatterns,
  CurrTableInd, FileName).

The routes' B2 fields of TXPHDRCollection (FLightPatterns) and TXResource (FLightPatternsLibrary) take the newly
declared TXLightPatterns.

## Block copy with a forward-only Self proof (CORE15 2026-12-08, logged extension of form (a) / Q-CORE14-1)

Item kind `block copy forward` (`block_copy39`): exactly the thirty-eighth route's `block copy`, except that when its
only objection is another write of the base register, `self_base_forward39` may prove the base instead:

* the prologue loads the register with `mov reg, eax`, with no earlier write of eax or of the register, before any
  jump, call or return, and the copy lies after the load;
* every jump of the routine's installed intervals is a direct jump to a higher address (no backward and no indirect
  jump), so every instruction executed before the copy lies below it;
* every other write of the register (except pushes and the pops of an epilogue) lies above the copy.

Used by the six TVector blend start values of TXLightPatterns in 0x7EA618, whose `mov ebx, eax` at 0x7EAAD9 follows
all copies. Tests (`39:`): the six copies are accepted; block_copy38 refuses them for the later write; the TXAir copies
stay accepted. Refused: a backward jump, a write of ebx before the copy, an indirect jump, eax written before the
load, a lea off the field start, a copy that is not SizeOf(T).

## Selection (CORE17, 2026-12-09)

Measured on INTEG15's inventory of pack 8 (`inv-pack-8`, 5,619,012) with the materialized project of local main
1d54fb063 plus the re-discovered route 38 (062a4be9d), which is not yet installed: 24 bytes of InstanceSize, of which
12 are route 38's (TOSWNonVisualViewer 0x4C90CC, TOSWMemoryViewer 0x4C9294, TXColorTable 0x584650) and 12 are new:
XColorTable.TXColorTableInterface 0x584ABC, XLightPatterns.TXLightSourceDataList 0x7E6228, XLightPatterns.TXLightPatterns
0x7E6900. After route 38 is installed the route is re-discovered on that inventory (expected 12 bytes).
