# Class metadata from compiled class witnesses, thirty-eighth route (scene buffer, air and color tables, new evidence forms)

Versioned follow-up of [class-metadata-witness-37-20261207](../class-metadata-witness-37-20261207/README.md). It keeps
the same witness compile, gates, rules, bindings, emitter and replay. The chunk prefix is
`class_metadata_witness_38a/` and the measurement variables are `CW38_*`.

* Skeleton: `.local/wave13/CORE14/tools/mkw38.py`.
* Rule texts: `rule38_indexed_def`, `rule38_sb_def` / `rule38_sb`, `rule38_gap_def` / `rule38_gap` / `rule38_dyn` /
  `rule38_tail` (all `.py.txt`).
* Tests: `tests38.py.txt`.
* Declarations: `mkdecl38a.py`, `mkdecl38b.py`, `mkdecl38c.py`, `mkdecl38d.py`.

Every earlier rule is unchanged. The new item kinds and the InitTable variant apply only where a declaration names
them.

## Extended indexed element items (extension of Q-CORE14-3 / Q-CORE14-1, CORE14 2026-12-08)

* `element_layout38`: the element may be a scalar of SCALAR_SIZES, a class the group declares (a 4-byte reference),
  or a record of `record_layout`.
* `self_base38`: Self also holds after a constructor prologue `test dl, dl; je L; add esp, -16; call
  System.@ClassCreate; L:`.

## Form (a): `lea reg, [Self + off]` with a typed use (COORDINATOR 2026-12-08)

* **`block copy`**: `lea esi|edi` at the field start, followed in straight-line code, with the register unwritten,
  by a dword string copy of exactly SizeOf(T) bytes. Two shapes qualify:
  * `mov ecx, n` after the lea, then `rep movsd`, with n * 4 = SizeOf(T);
  * a run of exactly SizeOf(T) / 4 movsd. This is the compiler's unrolled copy, a logged extension.
* **`typed parameter`**: the lea register is register parameter k (eax / edx / ecx) of a direct call to an accepted
  unit-level routine. The routine must meet all of these:
  * it is a ledger entry, and the manifest compiles exactly one function name in a layer-pinned unit to it;
  * it has the default register convention, no overload, and every declaration of it has the same parameter list;
  * parameter k is var / out / const of type T, passed by reference;
  * the parameters before k are register references.
* `size_of38` sizes types by these means, in order:
  * scalars;
  * records (`record_layout`);
  * one interface declaration `X = array[lo..hi] of U` or `X = U` in the group's units or its pinned accepted units
    (OSWVectorTypes: TVector 16, TMatrix 64).
* Self is `self_base38s`: eax, unwritten from the entry; or self_base38. A logged extension also accepts frame
  epilogues (`pop reg ...; mov esp, ebp; pop ebp; ret n`, `self_base_frame38`).

## Form (b): `record member` (COORDINATOR 2026-12-08)

Form (b) is a non-indexed read `[Self + disp]`, never a lea and never a write. The field must be a `record_layout`
record of the field size. disp - offset must be a declared member boundary, and the read width must equal that
member's size.

## Q-CORE14-5 (COORDINATOR 2026-12-08 01:25)

* **`gap lea`**: a lea `[Self + off]` whose address is passed to a call (pushed, or held in a register parameter).
  It evidences ONE field only when all of the following hold:
  * the field spans exactly to the next declared field, which is not a filler;
  * SizeOf(T) is that span;
  * no other instruction in these routines touches the span (any base but esp / ebp, any width): the class's own
    methods, its accessor bodies, and the routines that its fields' items cite;
  * the reference library class (`library`: a layer-pinned unit and class) declares a member with the field's name
    and type;
  * the library's next member has the name and type of the next declared field.
* **untyped dynamic array** (`dyn_rule: "untyped element"`, an extension of V3). The native InitTable record must be
  anonymous, unmanaged, of the class's unit, with no element TypeInfo, and with elSize = SizeOf(T). In addition:
  * T is no scalar, class or enumeration;
  * the class's own code passes the field's address with the same cell to System.@DynArraySetLength (`dyn_use`);
  * the library class declares a member of type `array of T`.
* **`int64 halves`** (a logged extension of the Q-META13-4 dword pairs with this library check): `mov eax, [Self +
  off]; mov edx, [Self + off + 4]` directly followed by a 64-bit operation on a dword pair (sub/sbb, add/adc,
  cmp/sbb). The field must be an 8-aligned Int64, and the library must declare an Int64 member of that name.

* **library tail** (Q-CORE14-6 (B), COORDINATOR 2026-12-08 02:25; evidence `library tail`, comment "layout from
  GLScene; no access in the fork"): a run of fields that ends the class takes the reference library class's trailing
  members by name and type when:
  * the library class declares exactly the class's own fields, in order: the evidenced ones first (GLScene's TGL
    prefix read as the fork's TOSW), then the run, and nothing after it;
  * each run field has SizeOf(type) = its size, and the layout ends at InstanceSize with padding only;
  * no instruction of the class's own methods, accessor bodies or cited routines accesses the span.

Tests (`38:`) cover both sides.

**Accepted:**

* the TXAir copies;
* the rep copies of +$28;
* VectorSubtract's V2;
* the Width / Height reads;
* FBaseProjectionMatrix;
* both matrix stacks;
* FFirstPerfCounter;
* a frame-epilogue routine.

**Refused, by form:**

* Block copy:
  * the count or run differs from SizeOf;
  * the lea is not at the field start;
  * the type cannot be sized;
  * the register is not esi / edi;
  * the register is written before the copy;
  * a jump comes before the copy;
  * the base is not Self;
  * eax is written in the prologue.
* Typed parameter:
  * another type;
  * glGetFloatv (no accepted Pascal declaration);
  * no declared parameter for the register;
  * the register is written before the call;
  * the base is not Self.
* Record member:
  * a write;
  * not on a member boundary;
  * a byte read;
  * not a record;
  * the base is not Self.
* Gap lea:
  * a size or span mismatch;
  * a second access in the span;
  * not at the span start;
  * a library member type mismatch;
  * a library next-member mismatch;
  * an unpinned library unit;
  * outside the class's routines;
  * the address is not passed.
* Untyped dynamic array:
  * elSize differs;
  * a scalar element;
  * another unit;
  * another cell;
  * the library has no such member;
  * no dynamic array record.
* Int64 halves:
  * a Double;
  * no library member;
  * sub without sbb;
  * swapped registers.
* Frame epilogue: a pop followed by a non-epilogue instruction.
* Library tail:
  * no comment;
  * another member name;
  * another member type;
  * another library class;
  * an own routine accessing the span;
  * a field after the run;
  * evidenced fields that differ from the library.

## Declarations

* **XAir.TXAir** ($5C):
  * TVector fields +$18 / +$28 / +$48 come from block copies (4 x movsd).
  * The other fields come from its reset, copy and setter routines.
  * FFileName comes from the InitTable.
* **XClouds.TXCloudsCollection** ($1C): FileName.
* **XColorTable.TXStaticColorTables** ($C) and **TXColorTable**:
  * TXColorTable.FItems is an `array[0..23] of TXColorTableItem`, evidenced by an indexed element item in the
    constructor, which uses the ClassCreate prologue.
* **OSWScene.TOSWSceneBuffer** ($1AC): GLScene TGLSceneBuffer, using these field evidence kinds:
  * plain items;
  * published field accessors;
  * B2 FGLStates (TOSWStateCache);
  * block copy: +$28 / +$68;
  * untyped dynamic arrays: +$A8 / +$AC;
  * gap lea: +$B0;
  * typed parameter: +$F0;
  * record member: +$100;
  * int64 halves: +$148;
  * method pointer items: +$168 / +$178.
* New types:
  * enumerations TOSWDepthPrecision, TOSWColorDepth, TOSWShadeModel and TContextOption, with the 2-byte set
    TContextOptions at +$123 (align 1);
  * TDirectRenderEvent;
  * OSWContext TOSWRenderTextureFormat / Target.
* Amendments: TOSWFogEnvironment.FSceneBuffer and TOSWScene.FCurrentBuffer.
* **OSWScene.TOSWNonVisualViewer** ($58): FBuffer / FWidth / FHeight (published), then the library tail
  FCubeMapRotIdx, FCubeMapZNear, FCubeMapZFar, FCubeMapTranslation (TAffineVector) and FCreateTexture (+$3C..+$54).
* **OSWScene.TOSWMemoryViewer** ($5C): BufferCount.

## Naturalness-audit list (new)

* gap lea FBaseProjectionMatrix: its type comes from the library only.
* untyped dynamic arrays: identity by size, plus the library element type.
* int64 halves FFirstPerfCounter.
* the frame-epilogue Self rule.
* TXAir names are descriptive.
* FProjectionMatrixStack: a fork name beside the library's FModelViewMatrixStack.
* TOSWNonVisualViewer cube map members: names and types from GLScene only (library tail).

## Selection

**Rediscovered 2026-12-09 (CORE17) on INTEG15's inventory of pack 8 (`inv-pack-8`, 5,619,012) at local main 1d54fb063
with the materialized project: 12 bytes in 3 classes** (TOSWNonVisualViewer, TOSWMemoryViewer, TXColorTable
InstanceSize). TOSWSceneBuffer (20 B) is no longer selected: the accepted layer
pascal-game-template-bodies-OSWSceneRenderPoint-20261207 (OSWScene source revision 273eb1839, partial TOSWSceneBuffer
layout +$18..+$AC) now compiles in the witness run and its InstanceSize disagrees with the native value, so the route's
unchanged mismatch gate excludes the class. The declaration stays (amendments keep compiling); selecting it again needs
a source revision of that layer's TOSWSceneBuffer to the full layout. No check was changed.

Original measurement: 32 bytes in 5 classes, measured on INTEG15's guarded inventory of main 6fd6f73a4 (pack 6, 5,618,162: route 37
installed); the branch is rebased on 6fd6f73a4:

| Class | Bytes | Rows |
| --- | --- | --- |
| OSWScene.TOSWSceneBuffer | 20 | InstanceSize 0x4C8B80; InitTable entries 0x4C8BC6..0x4C8BD5 (FModelViewMatrixStack +$A8, FProjectionMatrixStack +$AC) |
| OSWScene.TOSWNonVisualViewer | 4 | InstanceSize 0x4C90CC |
| OSWScene.TOSWMemoryViewer | 4 | InstanceSize 0x4C9294 |
| XColorTable.TXColorTable | 4 | InstanceSize 0x584650 |

TXAir, TXCloudsCollection and TXStaticColorTables are witnessed and add no unowned bytes. Their rows are already owned.

## Not taken

* TXCloudsBlock: TXColorTableInterface chain, plus the InitTable rule for the static array of dynamic arrays.
* TXDecal: needs TXHeightField.

The full EXE checkpoint, the source-edit stage and the runtime stage are pending, as for every class witness route.
