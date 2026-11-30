# Initialized DATA globals, batch 2 (proposal)

Batch 2 of [initialized-globals-20261130](../initialized-globals-20261130/README.md). It follows the owner decision
of 2026-11-30: data described by Pascal declarations and compiled by the pinned DCC32 counts as source.

This batch describes **306 initialized globals, 1,244 bytes of the DATA section**. They are writable typed constants
in [InitializedGlobals2.pas](../../recovered/source-initialized-data/InitializedGlobals2.pas). The mixed build takes
their bytes from fixed-address NASM chunks (`initialized_globals_2_30/globals_<va>.asm`). `verify.py` generates
those chunks from the freshly compiled DLL, never from the native image.

The code is batch 1's code. The changes are listed under "What batch 2 adds" below; everything else, the type
rule, the compiler oracle facts and the checks, is unchanged and described in batch 1's README.

The pool is the unowned DATA of the base after DATA6's three wave-6 families: 811 objects, 5,318 B. Some objects
are now readable by accepted bodies that were accepted after batch 1, and the batch-1 rules select those
unchanged. Most of the batch, however, comes from pointer cells that batch 1 refused because their target had no
declared name.

| Pascal type | Objects | Bytes | Type source |
|---|---:|---:|---|
| `Pointer = @Unit.Routine` (FastCode/FastMM function tables, memory manager) | 129 | 516 | accepted companion declaration (`dep_<VA>`) |
| `Pointer = @…` (tables of pointers to the cells above, GL procedure tables, …) | 163 | 652 | reader instruction |
| `Pointer` / `array[0..N-1] of Pointer` (every dword relocated, no typed reader) | 7 | 36 | relocation (new, see below) |
| `Integer`, `DWORD`, `Int64`, `Single` | 7 | 40 | accepted companion declaration and reader instruction |

The values of the 306 cells name these targets:

| Pointer target | Bytes |
|---|---:|
| entry of an accepted, installed routine, `@GB<VA>_<x>.Routine` (new) | 540 |
| `@G<VA>`, an object of this unit | 516 |
| a variable bound by name in an accepted layer's `bindings.json`, `@C3GLProcedures.glX` / `@@…` (new) | 112 |
| a `dep_<VA>` variable of an accepted template unit (batch-1 rule) | 36 |

Together these are 1,204 B in 301 relocated cells. The `.reloc` entries for those cells (602 B) can then be owned
by the relocation route (wave-7 RELOC).

## What batch 2 adds

1. **Code entry as a pointer target** (`discover.code_entries`). A cell may name the entry of an accepted,
   installed Pascal body. The binding is the function row of the installed layer: its MAP symbol `Unit.Routine`
   is placed at that VA by the layer's link proof, and the body's VA is in the ledger. Only these qualify:
   * plain unit-level routines (`map_symbol` with exactly two parts);
   * declared exactly once in the interface of their unit, and not `overload`;
   * not `dep_`/`TC` template stubs.

   Methods (`GB0081EF64.TX.sub_…`, `RegExpr.TRegExpr.InvertCaseFunction`) are left out. The layer manifest of
   each routine used (`project-manifest/layers/*.json`) is a pinned proof input.
2. **Variable bound by name** (`discover.bound_symbols`). A cell may name a DATA/BSS variable that an accepted,
   installed layer binds by name in its `bindings.json` (`{"kind": "symbol", "name": "Unit.Ident", "native": VA}`).
   That file is pinned by the layer's proof. `Ident` must be declared exactly once in the interface of `Unit`, a
   source of that layer. `@@` is written for a procedural variable (batch-1 `procedural()`). Both the bindings.json
   and the proof.json of the layer are pinned proof inputs. Today this covers 28 cells into
   `pascal-opengl/C3GLProcedures.pas` (opengl-loader-57).
3. **Relocation type rule** (`discover.relocated_only`). Some objects have no typed accepted reader, no matching
   declaration, and every one of their dwords is a relocated cell. The base relocation table then fixes the layout:
   the object is `Pointer` or `array[0..N-1] of Pointer`. Each value must still name a declared symbol. This rule
   types 36 B.
4. **Batch-1 objects as pointer targets** (`discover.batch1`). A cell may name `@InitializedGlobals.G<VA>`. The
   binding requires that batch 1 is installed exactly as its frozen proof: the chunk rows equal the proof
   intervals, and every pinned input is unchanged. The base has no such cell (0 B). The rule is kept for the next
   batch.

Chunks live in their own directory `initialized_globals_2_30/`, and the physical adapter is `physical.py`
(symbols `InitializedGlobals2.G<VA>`). `discover.py` and `reservations.py` write their JSON with LF on every
platform.

## Checks

`verify.py` runs batch 1's checks; its module docstring lists them. The changes are:
* the three new binding kinds are re-derived in `evidence()` and `compile.check_bindings()`;
* the demonstration edit is `G008FB9BC: Integer = 1000` → `1001`, which changes exactly one byte.

Scratch evidence is in `.local/wave7/DATA8/evidence/`. The base is the committed HEAD **d80890d93 (Round 318)**,
with DATA6's three families installed by their INTEGRATION.md steps on scratch:
* `prove-only.log`, `proof.preview.json`: the installed proof equals the `--prove-only` preview;
* `install-IG2.log`, `recheck-IG2.log`: the post-install `verify.py` reproduces the frozen proof;
* `inventory-IG2.log`: guarded inventory. The numerator moves from 5,540,859 to 5,542,103 (+1,244), and
  `source_owned_data` grows by exactly 1,244 B;
* `tests.txt`: negative tests. Each tampered input is refused:
  * a changed type;
  * a dropped declaration;
  * a code-entry pointer retargeted to another routine;
  * an in-unit pointer retargeted;
  * a type source edited in selection.json;
* `fresh-pins.txt`: all proof input pins match the proposal files or the Git blobs, and every file is LF.

Runtime behaviour of an edited game is not tested.

## Edit a value

The procedure is the same as for batch 1. Run
`python decomp/experiments/initialized-globals-2-20261130/verify.py --allow-changes --emit-asm NEW_DIR`. Copy the
chunks over `decomp/recovered/initialized_globals_2_30/`, then run `decomp.py mixed build --allow-changes`.

## What remains (4,074 B of the 5,318-B pool; `remaining.json`)

| Bytes | Reason | Next route |
|---:|---|---|
| 1,240 | Accepted reader, pointer target undeclared. Targets: AnsiString literals owned by the string routes or in CODE chunks (~620 B), VMTs, BSS variables with no name binding (160 B unpatched, plus patched ones in layers without bindings.json), unowned code | Owner question 2 (literals); a MAP-symbol binding for BSS |
| 1,113 | Only native code reads the object | Accept reader bodies |
| 704 | Accepted code takes the address without a typed access (records, tables) | Declared record types |
| 456 | Native-only reader, pointer target undeclared | As above |
| 561 | Extent/declaration/reader disagreements (390), unreferenced tails (135), pointer to an unselected object (56) | More evidence |

## Owner questions

1. **New binding and type rules.** This batch rests on three rules that batch 1 did not have:
   * the code-entry pointer target (the installed function row binds `Unit.Routine` to its VA): 540 B;
   * the bindings.json name binding: 112 B;
   * the relocation type rule for objects with no typed reader: 36 B.

   Each is described above and checked by `verify.py`. If any of them should not count, drop it and rerun
   `discover.py`. The rest is selected by batch-1 rules (in-unit pointers to the code-entry cells depend on the
   first rule).
2. **Pointers to already-owned AnsiString literals** (about 620 B of cells, for example register-name tables
   `'ES'`, `'CS'`, `'MMX0'`… and `'1234567890ABCDEF'`). The literals are owned by the string routes or lie
   inside CODE replay chunks. A typed constant `array[...] of AnsiString = (...)` would make dcc32 emit its own
   copies. Owning the cells would need either a content binding (the compiled literal equals the owned native
   literal at the cell's target) or a CODE chunk rewrite.
3. **BSS targets without a name binding** (160 B unpatched, plus targets patched by layers without
   bindings.json). Could a layer's MAP symbol at the patch's `compiled_target` serve as the name binding?
