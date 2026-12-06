# Dynamic method table index words of owned entries (dynamic-method-indices-20261207)

Wave 14 THUNK14. A dynamic method table (VMT cell `vmtDynamicTable`, offset -48 in System.pas) holds a word count, the
count `Smallint` indices, then the count method addresses. Two accepted families share these tables:

* [class-reflection-tables-20261124](../class-reflection-tables-20261124/README.md) owns every table's count, and an
  entry's index word together with its method pointer when the method was an installed Pascal symbol at the time
  (family `dynamic`, field `dispatch-index`);
* [dynamic-method-pointers-20261130](../dynamic-method-pointers-20261130/README.md) later owned the method pointers of
  entries whose methods were installed afterwards and left their index words ("stay with their current owners": none).

This batch owns those index words: 14 words, 28 B, in the tables of 12 classes.

## Rule ([declare.py](declare.py))

An index word is derivable when class-reflection-tables owns its table's count and dynamic-method-pointers owns the
method pointer of the same entry. Its value is the entry's catalogue index (decomp/reference/delphi_metadata.json),
and the class's catalogue ancestor chain must contain exactly one stock Classes class that introduces a dynamic
method with that index (`STOCK`: TPersistent -1..-2, TComponent -3..-16). The entry is then an `override` of that
inherited dynamic method, and DCC32 gives an override the index of the introducing declaration.

Compiler oracle ([verify.py](verify.py) `oracle()`): the pinned DCC32 7.1 compiles a program using the stock Classes
with a detailed MAP; the dynamic tables of TPersistent and TComponent, named through the MAP, must be exactly `STOCK`
(GetOwner -1, GetNamePath -2; GetChildren -3, ..., SetChildOrder -7, SetParentComponent -8, ..., UpdateAction -16, in
table order). The game's catalogue tables of both classes have the same indices in the same order.

The selected entries override TPersistent.GetOwner (-1: TDataFile, TOSWCollectionItem, TOSWCollection,
TOSWTextureExItem, TOSWTextureEx, TOSWSoundSampling, TOSWSoundSamples, TOSWPathNodes, TOSWMovementPaths,
TOSWUpdateAbleObject), TComponent.GetChildren (-3: TOSWBaseSceneObject, TOSWScene), TComponent.SetParentComponent (-8:
TOSWBaseSceneObject) and TComponent.SetChildOrder (-7: TOSWScene); dynamic-method-pointers names the same methods
where the installed symbol carries a name (`TOSWCollection_GetOwner`, `TGLBaseSceneObject.GetChildren`,
`TGLScene.SetChildOrder`).

Emitter: the accepted editor-type-declarations producer and replay (`dw <index>`), chunk prefix
`dynamic_method_indices/`; [physical.py](physical.py) is the inventory adapter (peels its own chunks).

## Selection

| Class (VMT) | index words (VA) | bytes |
| --- | --- | ---: |
| TDataFile (0x4C3060) | 0x4C30A0 | 2 |
| TOSWCollectionItem (0x4C4078), TOSWCollection (0x4C4180) | 0x4C40C0, 0x4C419E | 4 |
| TOSWBaseSceneObject (0x4C659C) | 0x4C664E (-3), 0x4C6650 (-8) | 4 |
| TOSWScene (0x4C8744) | 0x4C8782 (-3), 0x4C8784 (-7) | 4 |
| TOSWTextureExItem, TOSWTextureEx, TOSWSoundSampling, TOSWSoundSamples, TOSWPathNodes, TOSWMovementPaths, TOSWUpdateAbleObject | 0x4E8396, 0x4E84EE, 0x512A22, 0x513EB6, 0x60434E, 0x6045C2, 0x890126 | 14 |
| **total** | 14 words, 12 classes | **28** |

Ranges (end-exclusive): [recovery-targets.json](recovery-targets.json). Discovery (wave 14 THUNK14, clone
C:/Temp/w14-THUNK14 on main 8957e22c6) on the guarded inventory v7 of main 3e9ed7705 (5,617,099): 14 fields, 28 B,
0 mismatches; tests 8/8.

## Commands

```
python decomp/experiments/dynamic-method-indices-20261207/discover.py INVENTORY_DIR [--check]
python decomp/experiments/dynamic-method-indices-20261207/tests.py        # 8 tests, no compiler
python decomp/experiments/dynamic-method-indices-20261207/verify.py [--install]
```

The table counts, the method pointers and the relocation records stay with their current owners. Full EXE checkpoint,
source-edit and runtime stages are pending.
