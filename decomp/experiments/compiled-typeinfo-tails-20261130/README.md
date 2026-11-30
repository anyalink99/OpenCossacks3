# TypeInfo and class data from a fresh compile of the installed layers (owner decision 2026-11-30)

Delphi 7 writes run-time type information for every declared type and class: TypeInfo records
(TypInfo.pas `TTypeInfo`/`TTypeData`) and, next to each VMT, the class name, the instance size and the
InitTable/FieldTable. The game declares these types in units that are already installed as Pascal layers.
Earlier families own the record heads (self cell, kind, name) and the method parameter lists. This family owns
the rest of each record where **a fresh DCC32 compile of an installed layer reproduces it**.

The value of every field comes from that compile, never from the native image:

* **Pairing.** A native record is paired with a compiled one by a placement:
  * `patch`: the installed layer has a pinned link_proof patch (an installed body's reference) whose compiled
    target is the compiled record's self cell (or VMT, or its vmtSelfPtr cell) and whose native target is the
    native one. Both must carry the same name;
  * `name`: a named type or class that is the only one of its kind and name in the native CODE section and in
    the compiled image, and is declared (`Name =`) in a Pascal source of that layer.
* **Layout.** A field is modelled only when it has the same role, the same distance from the self cell (or VMT)
  and the same width in both images. So the compiled declaration fixes where every field lies.
* **Values** ([describe.py](describe.py)): numbers and ShortStrings are the compiled values. A type reference
  (PPTypeInfo) becomes the native self cell of the type that the compiled reference names, by `patch` or
  `name` placement. A code or class address (`class_type`, property get/set/stored procs, a thunk's jump
  target) needs a binding from the same layer: a pinned patch with that compiled target, or an installed body
  whose link_proof `compiled_va` is that address (`entry`). A sub-table pointer of a VMT (`field_classes`, IMT pointers and slots) is the VMT plus
  the compiled distance. Unresolved fields are refused, not guessed.

The frozen models are in selection.json (one row per field: file offset, symbol, role, width, model, layer),
placements.json (every placement key with its native cell and provenance), pairings.json (the record pairings)
and layers.json (the settings of every layer used: compiler, profile, sources with their hashes). The inventory
adapter ([physical.py](physical.py)) encodes the models through the accepted type emitter of
[editor-type-declarations-20261126](../editor-type-declarations-20261126/README.md) (chunk rewrite
`compiled_typeinfo_tails_30/`), so the inventory never compiles.

## Kinds and roles

Layouts follow Delphi 7 TypInfo.pas (see describe.py):
* tkArray, tkRecord (Size, ManagedFldCount, TypeInfo/Offset per managed field);
* tkInterface (IntfParent, IntfFlags, GUID, IntfUnit, method counts);
* tkDynArray (elSize, elType, varType, elType2, DynUnitName);
* ordinal, float, string and Int64 data; tkEnumeration (with names and unit); tkSet;
* tkMethod, including the tail: ResultTypeRef, calling convention, ParamTypeRefs;
* tkClass (class, parent, counts, unit, published property records).

The class data of a VMT is modelled too:
* vmtInstanceSize, the ClassName, the InitTable, the FieldTable and the DynamicTable index words;
* the IntfTable (GUID, IMT pointer, IOffset, getter);
* the interface method tables (IMT);
* the compiler's adjustor thunks. A thunk is `add eax,imm` / `add [esp+4],imm`, then either
  `jmp rel32` to the implementing method or a position-independent virtual dispatch. The rel32 is recomputed
  from the placed method entry (the installed body's `compiled_va` to `va` binding), and the other bytes are
  compiled bytes.

A sub-table (ClassName, InitTable, FieldTable, IntfTable, IMT, thunks) is modelled only when it lies at the same
distance from the VMT in both images.

## What this batch owns (scratch base 948c63512, inventory `C:/Temp/d6/inv1`)

| Part | Fields | Bytes |
| --- | ---: | ---: |
| VMT interface adjustor thunks | 192 | 1,234 |
| tkMethod tail (ResultTypeRef, calling convention, ParamTypeRefs) | 353 | 1,172 |
| tkRecord managed fields | 171 | 684 |
| VMT IntfTable | 105 | 684 |
| VMT interface method tables (IMT) | 132 | 528 |
| tkInterface data | 83 | 471 |
| tkRecord Size/ManagedFldCount | 92 | 368 |
| VMT vmtInstanceSize | 89 | 356 |
| VMT ClassName | 20 | 263 |
| VMT DynamicTable index words | 76 | 152 |
| tkEnumeration data | 10 | 79 |
| tkDynArray data | 10 | 40 |
| tkSet data | 4 | 4 |
| VMT InitTable | 1 | 4 |
| tkClass data | 1 | 2 |
| **total** | **1339** | **6,041** |

289 records from 41 installed layers. Pairing: TypeInfo by name 149, VMT by name 139, VMT by patch 1.

Every record is paired with a compiled declaration of the **same name**. A compiled view under another name, such
as a template layer's `TC<VA>` stub class, is refused, even when a patch binds it.

## Checks (verify.py)

1. Pins: this family's inputs, the accepted producer/adapter/verifier, the carrier compilers
   (`tools/recovery_carriers.py`, `fixed_image.py`, `save-replay-38/carrier_compile.py`), DCC32, every library
   DCU and NASM.
2. Fresh compile witness: every layer of layers.json must be an installed layer of the current manifest view with
   identical settings. Each is compiled afresh, with no cache, by `recovery_carriers.compile_workspace`, which checks
   every source hash of the layer. `plan.replay` then pairs and models the records again. Every row of
   selection.json, every placement (cell and provenance) and every pairing must be reproduced exactly.
3. Every encoded field equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk. `--install` writes the chunks, the manifest rows and proof.json.

## Not covered

* **Local anonymous `.NN` types**: excluded on purpose (wave-6 ANON).
* **773 VMTs without a same-name compiled declaration**, with about 6 KB of unowned class data. Most of them are
  read only through template layers' `TC<VA>` stub classes, and some have no reader at all. They need the real
  class declarations (CL3 shapes) in an installed layer. **49 class TypeInfo records** (the forms, 824 B) and
  **11 interfaces** (HelpIntfs, DirectShow and others, 525 B) are not declared in any installed layer either.
* **Sub-tables at another distance from the VMT** (refusals: InitTable 44, DynamicTable 38, ClassName 20,
  IntfTable/IMT 10). The compiled class lays out its tables differently from the native one. **Rule candidate:**
  place a sub-table by the native VMT header pointer, which is already source-owned by
  source-vmt-header-fields-20261124, instead of by the compiled distance.
* **60 thunk jumps to methods without an installed body** (mostly System `TInterfacedObject._AddRef/_Release`
  and `QueryInterface`, which are stock DCU code). The head and padding bytes of those thunks are owned. The rel32
  becomes provable once the target is placed.
* **Refused references**: 5 record fields, 4 set element types and 2 dynamic-array element types point to
  anonymous types that have no binding. Two values differ: the IDSDebugger unit name (the recovered unit is named
  differently) and TTntSpeedButton's dynamic-method thunk (it calls `CallDynaInst`).
* **Code fill after the newly owned records**: rerun linker-alignment-fill-typed's generator after installation.
* **Source-edit and runtime stages are pending.** The proof is the fresh compile plus the byte-exact replay. Editing
  a declaration changes the compiled values, so verify.py refuses the edit until discover.py regenerates the
  selection; that path has not been exercised.
