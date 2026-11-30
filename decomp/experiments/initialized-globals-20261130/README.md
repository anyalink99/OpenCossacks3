# Initialized DATA globals from typed Pascal declarations (proposal)

Owner decision 2026-11-30: data described by Pascal declarations and compiled by the pinned DCC32 counts as
source. This batch describes **1,064 initialized globals, 6,501 bytes of the DATA section**, as writable typed
constants in [InitializedGlobals.pas](../../recovered/source-initialized-data/InitializedGlobals.pas). The
mixed build takes their bytes from fixed-address NASM chunks that `verify.py` generates from the freshly
compiled DLL, never from the native image. Declared names keep the VA (`G008F206C`) until the declaring unit is
identified; the type and the value are the description.

| Pascal type | Objects | Bytes |
|---|---:|---:|
| `Pointer = @Symbol` (relocated cells) | 607 | 2,428 |
| `array[0..N-1] of Integer` (indexed readers) | 104 | 1,628 |
| other arrays (Byte, Word, SmallInt, ShortInt, Single, Cardinal; companion arrays) | 49 | 892 |
| records of accepted companion types (`TVec4`, `TVec`, `TQ`, `TV3`, `TR…`) | 33 | 464 |
| `Integer` / `Cardinal` | 143 | 572 |
| `Byte` / `Word` / `Boolean` | 51 | 201 |
| `Single` / `Double` | 41 | 172 |
| `Pointer = nil` (cells read by `call [X]` / `mov`, or declared Pointer) | 36 | 144 |

The byte counts include 181 bytes of compiler alignment fill after 1-3 byte objects. A pointer cell names one of
these symbols:

| Pointer target | Bytes |
|---|---:|
| `@G<VA>`, an object of this unit | 440 |
| a `dep_<VA>` variable of an accepted template companion unit, BSS | 980 |
| a `dep_<VA>` variable of an accepted template companion unit, DATA | 416 |
| a `dep_<VA>` variable of an accepted template body unit, BSS | 536 |
| a `dep_<VA>` variable of an accepted template body unit, DATA | 56 |

By type source: the reader instruction alone fixes 4,837 B, an accepted declaration and the instruction agree on
964 B, and an accepted declaration alone fixes 700 B.

## Type rule

A type is fixed by evidence, never chosen to fit bytes ([discover.py](discover.py), `decide`):

* **instruction**: every accepted reader patch that binds the object start is decoded at the instruction
  boundary of its link proof. x87 m32/m64/m80 gives Single/Double/Extended, fild/fist gives SmallInt/Integer/Int64,
  movsx gives ShortInt/SmallInt, movzx and 8/16/32-bit ALU operands give Byte/Word/Integer, setcc gives Boolean,
  and `call [X]` gives a code pointer. A plain mov/push of the same width is a copy and does not contradict an x87
  type. An indexed operand (base or index register) makes the object `array[0..N-1]` of that element. N is the
  extent up to the next referenced address, minus the compiler fill. This count is the weakest evidence in the
  batch: 1,908 B of instruction-only arrays. Loop bounds are not checked;
* **declaration**: an accepted template layer declares the object as a unit-level variable `<Unit>.dep_<VA>`,
  either in a companion unit `GC<key>` or in the body unit. The layer's `targets.json` binds the declaration to
  the VA, and the reader body was proved against it. Its type, including named records, is used through
  `uses <Unit>`. A declaration whose SizeOf does not match the extent is a view (for example
  `array[0..255] of Integer` over a 16-byte table) and gives no evidence. A matching declaration may refine the
  instruction class (Cardinal, Boolean, Pointer, named record); a contradiction leaves the object open. When
  several accepted declarations fit and disagree, for example four Integers against four Singles, a typed
  machine read decides between them. Without such a read the object stays open (112 B);
* **cell**: a relocated dword read as a dword is a `Pointer`. Its value must be `@G<VA>` of this unit or the
  `@`/`@@` address of a bound `dep_<VA>` variable. `@@` is used when the variable has a procedural type, its
  unit's own or a Delphi 7 one such as `TAssertErrorProc`. Code targets, including template call stubs, are
  never used.

The extent equals SizeOf, or SizeOf plus the compiler fill up to the next 4-byte boundary.

Compiler oracle facts used here, each measured with the pinned DCC32 on a probe library:
- Typed constants and initialized variables in DATA start on 4-byte boundaries.
- The gap after a 3-, 2- or 1-byte remainder is the x86 no-op `90`, `8B C0` or `8D 40 00`. It is not zero.
- `-2147483648` overflows, so the unit writes `Low(Integer)`.
- The address of a procedural variable in a constant initializer is written `@@`.

## Checks ([verify.py](verify.py))

1. Ownership. Every object is file-backed DATA, outside every installed chunk, Pascal body and ledger range,
   EPSILON2 (`source-data.json`) and `ComCtrls.DownMessage` (built from the vcl-setdown layer by
   `setdown_data.py`), and outside every active claim ([excluded-reservations.json](excluded-reservations.json)).
   No relocated pointer or accepted reader names an address strictly inside an object.
2. Evidence. Without any inventory, the accepted readers, the `targets.json` bindings and the relocated cells
   re-derive each recorded type, extent, fill and pointer target ([selection.json](selection.json)).
3. Source. The unit declares exactly the selected names with exactly these types and `uses` only the pinned
   units. The compile copies the 233 units of their in-layer `uses` closure, each pinned by hash. Values are
   free, so edits are possible.
4. Compile. A fresh DCC32 build of a probe library exports Addr/SizeOf of every object and the address of every
   pointer target. Per object it checks SizeOf, 4-byte alignment, the fill bytes, that relocations occur only in
   pointer cells, and that each cell holds exactly `@symbol`. The emitted dword is the VA bound to the symbol.
   All 1,064 objects equal the native bytes.

   Cross-check: 17 objects are already declared with an initial value by an accepted template unit. These
   declarations are compiled in the same probe.
   - 12 give the same bytes, for example `GB00403A28_Q3.dep_008F206C: double = ((1.0/$10000) / $10000)`
     (System `two2neg32`) and `MSecsPerDay`.
   - 5 differ. They are `GB008D0030.dep_008FB8xx: TMsgStyle = (A: 0; B: 0; S: '')`, placeholder zeros over
     nonzero native data.

   The comparison is recorded in the proof and does not gate the batch.
5. Mixed build in a private project:
   - With every selected byte inverted in the template, the build with only these chunks returns the whole
     5,768,048-byte file equal to the template.
   - Editing `G008F20B4: Integer = -1` to `0` changes exactly its 4 bytes.

   [negative-checks.json](negative-checks.json) records these refusals:
   - a changed type;
   - a dropped declaration;
   - a pointer retargeted to another symbol.

   It also records an edit of `G008F206C: Double`, which changes only that object.

This proposal was verified on scratch copies at HEAD 976895c32 (round 264), with the guarded inventory v2
(`source-revision-views-20261130/inventory.py`) as the discovery input. Results are in `proof.preview.json`
and `inputs-sha256.json`. Two independent `--prove-only` runs give an identical proof. Runtime behaviour of an
edited game is not tested.

## Edit a value

Change a value in your experimental copy of `InitializedGlobals.pas`, then run
`python decomp/experiments/initialized-globals-20261130/verify.py --allow-changes --emit-asm NEW_DIR`. It prints
the changed objects and writes the chunks. Copy them over `decomp/recovered/asm/initialized_globals_*.asm` in
that copy and run `decomp.py mixed build --allow-changes`. Types, names and layout are fixed: a changed type or
extent is refused. Re-declaring a global with another size needs new layout evidence.

## What remains (6,753 of 13,254 bytes)

The pool is the D2 census of unowned DATA, 13,266 bytes in 1,959 objects. 12 bytes leave it here: 4 lie inside
the `delphi_hint_window` chunk, and 8 are `ComCtrls.DownMessage`, produced by the SetDown route.

| Bytes | Reason (remaining.json) | Next route |
|---:|---|---|
| 2,174 | Only not-yet-accepted code reads the object; no accepted declaration matches it | Accept the reader bodies first |
| 1,934 | Accepted code takes the address (lea/mov offset/add base, block copies) without a typed access: records and tables | About 520 B are stock RTL/VCL/library tables whose declarations exist in decomp/reference: install from the stock declaration (SetDown-style layer data). Game records need declared record types (template companions) |
| 860 | Pointer cell to CODE: AnsiString literals, VMTs, code (60 B to accepted entries) | AnsiString typed constants for owned literals; vmt-method-slots rule for code pointers |
| 568 | Pointer cell to an object of this pool that stayed open | Follows from the rows above |
| 416 | Pointer cell to BSS without a `dep_<VA>` binding: stock or loader variables (C3GLProcedures, FMod, UxTheme, MultiMon, FlatSB, System…) or unbound | Reference the declaring unit's symbol once its name→VA binding is read from that layer's MAP |
| 276 | Pointer cell to other DATA (open or owned by earlier producers) | Shared symbol unit for data-section objects |
| 385 | Extent ≠ SizeOf+fill (154), accepted declarations disagree (112), readers disagree (61), no exact literal (28), array extent (22), instruction vs declaration (8) | Need more evidence |
| 140 | Unreferenced tails | Belong to the preceding object's type |

About a fifth of the selected bytes are read only by stock RTL/VCL/library bodies (System, Classes, Graphics,
ComCtrls, VectorGeometry…). They are correct by evidence but carry VA names. Renaming them to the stock
identifiers (for example `two2neg32` for `G008F206C`) is a follow-up that changes no bytes.
