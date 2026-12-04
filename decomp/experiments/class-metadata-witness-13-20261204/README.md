# Class metadata from compiled class witnesses, thirteenth route (detached class TypeInfo as unit evidence)

Versioned follow-up of [class-metadata-witness-12-20261203](../class-metadata-witness-12-20261203/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
bindings, emitter and replay; chunk prefix `class_metadata_witness_31j/`, measurement variables `CW13_*`. The skeleton
was made by `.local/wave13/META10/tools/mkw13.py`. Every gate and test of the twelfth route is kept; the thirteenth
route adds one unit-evidence source (owner question Q-META10-1) and two accepted units.

## New rule: unit of a class's own detached class TypeInfo (Q-META10-1)

A `$M-` class whose class TypeInfo the compiler still emits (because another class publishes a property of that type)
has vmtTypeInfo = nil, so the metadata has no RTTI unit for it, and IDR may name its segment `_UnitNN`.
[evidence.py](evidence.py) `detached_class_units` takes the unit name of the class's own tkClass record when:

* the class has no metadata unit and vmtTypeInfo = nil (classes with a linked TypeInfo keep their evidence unchanged);
* exactly one tkClass TypeInfo of the image (relocated self cell) has a relocated ClassType cell that holds the VMT;
* the record's name equals the class name (metadata and VMT ClassName);
* its relocated ParentInfo cell reaches the parent's TypeInfo (the parent's vmtTypeInfo, or, for a parent without a
  linked TypeInfo such as TObject, the parent's own tkClass record whose ClassType is the parent VMT);
* the unit name is an identifier.

[discover.py](discover.py) `native_units` uses that unit (RTTI first, then the detached record, then IDR method
prefixes). In the image it evidences 136 classes; the two of this selection are XCollisionMask.TXCollisionMask (record
0x849998, the PropType of TXCollisionInterface.Mask) and XCollisionMask.TXCollisionInterface (record 0x849AB4, the
PropType of XGroup.TXGroup.CollisionInterface); both are `_Unit332` in IDR. The class TypeInfo bytes themselves are
already owned by earlier routes (detached type headers, property schema, property accessors).

Tests ([tests.py](tests.py), 62/62): the twelfth route's 55 plus 7: both XCollisionMask classes are evidenced; no class
with a linked TypeInfo or a metadata unit is re-evidenced; refused: two records naming one VMT, a ParentInfo cell that
reaches another class, a unit name that is no identifier, a record whose name differs from the class name.

## Accepted units

| Unit | Layer | Use |
| --- | --- | --- |
| XCollisionMask | pascal-game-template-bodies-XWorldDestroy-20261204 (COLL-1) | TXCollisionMask and TXCollisionInterface with their complete field layouts from the unit's RTTI |
| XPath | pascal-game-template-bodies-XPath-20261202 (as in the eleventh route) | replaces the declared XPath copy (which has no TXPath); TXPath is the type of TXCollisionInterface.FPath |

## Selection (r1, inventory of main 167828788): 12 B

| VA | Bytes | Field |
| --- | ---: | --- |
| 0x849948 | 4 | TXCollisionMask VMT InstanceSize (0x20) |
| 0x84997E | 4 | TXCollisionMask InitTable field offset of FMask (4) |
| 0x849A70 | 4 | TXCollisionInterface VMT InstanceSize (0x50) |

Not selected: the InitTable type cell 0x84997A (the anonymous `.3`, never selected by the seventh-route V3 rule),
TPathData (0x849D80 InstanceSize, 0x849DBA class name: no unit or name evidence, owner question Q-META10-2).

V2 / V4 / dead nil uses: none. Owned cells only. Full EXE checkpoint, source-edit and runtime stages are pending.
