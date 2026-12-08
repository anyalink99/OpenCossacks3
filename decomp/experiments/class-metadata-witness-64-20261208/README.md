# Class metadata from compiled class witnesses, sixty-fourth route (sprite, HUD sprite)

Versioned follow-up of ANON17's [class-metadata-witness-63-20261208](../class-metadata-witness-63-20261208/README.md):
the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_64a/`,
measurement variables `CW64_*`. The route contains the declarations of routes 61-63 and must be installed after them.
Skeleton and declarations: ANON17 lab scripts (C:/Temp/w14-ANON17-lab) `w64/mkw64.py`, `w64/lib64.py`,
`w64/mkdecl64a.py`, `w64/pins64.py`. Every gate, rule and test is unchanged; the route adds declarations only.

## Declarations

* **OSWObjects.TOSWSprite** ($17C, RTTI, parent OSWScene.TOSWCustomSceneObject $A8):
  * 47 published properties (field accessors F + property name; static accessors dep_00876B7C .. dep_00876CA4,
    stored dep_00876C38 for AlphaChannel, getter dep_00876C74 for FrontProperties; MirrorU / MirrorV default False).
  * The unpublished fields FStartPosition (+$110), FEndPosition (+$11C), FTexScale (+$12C), FTexScroll (+$138),
    FTexOffset (+$144) (TAffineVector) and FLerpPosition (+$128), FLerpAround (+$129) (Boolean) are named after the
    XML attributes that TOSWBSpriteFX's save routine 0x7FBF5C / loaders 0x7FAE10 / 0x7F9FD0 write and read on its
    sprite; cited by the constructor 0x87579C stores.
  * Amendments: OSWSpriteFX.TOSWBSpriteFX.FSprite now has its native type TOSWSprite (was TOSWCustomSceneObject, B2);
    XResource.TXResource.FMiniMap (native TXMiniMap, a TOSWSprite descendant) now takes the nearer declarable
    ancestor TOSWSprite (B2 kept for TXMiniMap).
* **OSWHUDObjects.TOSWHUDSprite** ($188, RTTI, parent TOSWSprite; new declaration unit): published XTiles / YTiles
  (default 1, setters dep_005A5A70 / dep_005A5A88). Its own field block starts at $180: the parent InstanceSize $17C
  rounded up to 8 (`block_align`, ancestor TOSWSprite with the 8-aligned method pointer FOnEndTimeReached). A first
  run with a +$17C filler compiled InstanceSize $18C (native $188), so the gap is alignment padding, not a field.

## Deferred

* TOSWCustomBitmapFont / TOSWBitmapFont: +$40 is the named dynamic array TOSWCharInfoArray (36-byte unmanaged
  element); the InitTable gate has no rule for named dynamic arrays (Q-ANON17-W64-1).
* TXGameManager: spans accessed only through non-Self bases in XManager's routines (Q-ANON17-W64-2).
