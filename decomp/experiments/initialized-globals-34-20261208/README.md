# Initialized DATA globals, batch 34 (batch 33 code + class-typed companions + `pointee`)

Code: [initialized-globals-33-20261208](../initialized-globals-33-20261208/README.md) unchanged except names (unit
`InitializedGlobals34`, chunk prefix `initialized_globals_34_35/globals_`, witness `InitializedGlobals34Witness`) and
three additions. Wave 14 POOL17, coordinator item 3 (DATA cells whose only readers are methods). The additions are
extensions decided by POOL17 and logged in `.local/wave13/POOL17/status.md`:

1. **Class-typed companions** (`parse_unit_types`, `Ty('classref')`, `values`): a companion declared with a class type
   of its unit (`TX = class ...`, not `class of`) is a 4-byte object reference (layout `Pointer`). Its only
   expressible value is `nil`, which dcc32 compiles to 4 zero bytes.
2. **`pointee` type source** (`pointee_of`, `cell_pointee_type`, last step of `decide`). It applies to an object
   with no direct accepted reader, no companion and no accepted slot reader. Every relocated reference to the
   object must be a 4-aligned DATA cell whose relocated value is exactly the object start. Every accepted declaration
   bound to such a cell (a companion: targets.json `dep_` or native-bindings.json) must name the same scalar through
   a stock pointer alias that its unit does not redeclare, `P<T>` or `array[0..0] of P<T>`, and at least one must
   exist. Then T is the type, and the extent must be SizeOf(T) plus the dcc32 fill. verify.py pins those binding files.
3. **Demonstration edit**: after the Cardinal variant, the first Byte/Word scalar gets value + 1.

Selection (inventory C:/Temp/integ15/inv-pack-7, worktree of main 73cfad2cb + the queued ScriptGlobalCells
revision, IG33 and IG revision-1 proposals; reservations = `reservations.py` on `recovery.py status`): 3 objects,
12 B.

| Object | Type (source) | Value | Evidence |
| --- | --- | --- | --- |
| G008F4D4C | GC008800D8.TGa (companion, class) | nil | `dep_008F4D4C: TGa` of template 125. IG-1's cell 0x8FBFA0 = `@GC008800D8.dep_008F4D4C` already names it; its reader is TFireEffectView.ReadState (`RegistryReference^`) |
| G008FA5C0 | Byte (pointee) | 1 (+ `8D 40 00` fill) | the cell 0x8FCC08 is `C3PlayerGraph.CurrentSide: array[0..0] of PByte` (save-replay-13 native-bindings.json); TPlayerPayload.Load reads `mov cl, byte ptr [ecx]` through it |
| G008FCC08 | Pointer (instruction) | @G008FA5C0 | the cell itself, now naming an object of this unit |

Demonstration edit: G008FA5C0 1 -> 2. Install after IG33 (registration order); the objects do not depend on it.
Claim bf9abcda. Pending: source-edit/runtime stages; full-EXE checkpoint.
