# Initialized DATA globals, batch 3: owned AnsiString literals and MAP-bound variables

Batch 3 of [initialized-globals-20261130](../initialized-globals-20261130/README.md) and
[initialized-globals-2-20261130](../initialized-globals-2-20261130/README.md). It applies two binding rules that
the owner approved on 2026-12-01 (questions 2 and 3 of batch 2's README) to the pointer cells that batch 2 left
under `pointer_target_undeclared`. Everything else (type rules, extent rule, compiler oracle, ownership checks,
mixed-build challenge) is batch 2's code, copied and versioned here.

The objects are writable typed constants in
[InitializedGlobals3.pas](../../recovered/source-initialized-data/InitializedGlobals3.pas). The mixed build takes
their bytes from fixed-address NASM chunks `initialized_globals_3_01/globals_<va>.asm`, which `verify.py`
generates from the freshly compiled DLL, never from the native image.

| Rule | Objects | Bytes |
|---|---:|---:|
| content binding: `AnsiString` / `array of AnsiString` typed constants whose native literals are owned | 12 | 284 |
| MAP symbol at the compiled target of accepted patches (`Pointer = @Unit.Ident` / `@@Unit.Ident`) | 25 | 100 |
| **Total** (scratch, `proof.json` preview in `.local/wave8/DATAR/evidence/ig3-proof-scratch.json`) | **37** | **384** |

## What batch 3 adds

1. **Content binding of AnsiString literals** (`discover.literal_bindings`, `literal_type`). An object that batch 2
   types as `Pointer` / `array[0..N-1] of Pointer` (reader instruction or relocation rule), whose every relocated
   cell points at the characters of a native AnsiString literal (refcount -1, length n, n characters, NUL) and
   whose other dwords are nil, is declared `AnsiString` / `array[0..N-1] of AnsiString` with those literals as
   values (`''` for nil). Conditions:
   * every byte of the native literal `[t-8, t+n+1)` is owned source in the guarded inventory
     (`source_owned_data` / `accepted_pascal` / `source_owned_code`); the owner records (kind, symbol, evidence
     proof) are written into selection.json, re-checked by `verify.py --inventory INV` at install, and the
     evidence proofs are pinned proof inputs;
   * the fresh DCC32 compile emits each literal itself; the compiled literal bytes (header, characters, NUL)
     must equal the native literal of the cell (content binding). Only then the emitted dword is that native
     literal's VA. The chunk carries the compiled cell whose target is identified by equal content;
   * demonstration edit: two literals of one array whose contents are unique in the selection swap places;
     each edited cell binds to the other owned literal by content and exactly those bytes change (2 file
     offsets on the scratch). A literal that equals no owned literal of the selection, or one with two native
     copies, is refused.
2. **MAP symbol at a patch's compiled target** (`discover.map_bindings`). A cell whose target is a DATA/BSS
   variable without a name binding is written `@Unit.Ident` (`@@` for procedural variables) when:
   * accepted, installed bodies reach the target through absolute link_proof patches (`native_target` = the
     cell's target, `compiled_target` = C in that layer's compile);
   * a fresh compile of every such layer (accepted carrier compiler `tools/recovery_carriers.compile_workspace`,
     profiles None and d7-save-closure-no-carrier-assert-literals-v1) has a detailed MAP whose segment-0002 public
     at C is `Ident`, inside the DATA/BSS segment of module `Unit` (one name per address, one address per qualified
     name); every reaching layer must give the same `Unit.Ident` (a disagreement such as
     `Classes.GlobalNameSpace` vs `GB0042A928_V1.GlobalNameSpace` is refused);
   * `Unit` is a Pascal source of that layer, the layer has no include files (the witness stages `.pas` units
     only), and `Ident` is declared once in the unit's interface;
   * the IG3 witness compile then proves that the cell holds exactly `@Unit.Ident`; the emitted dword is the
     patch's native target. `verify.py` recompiles every binding layer afresh (no cache).

`procedural()` also recognises initialized variables (`X: T = nil;`) and type aliases (`T = TA;`), so `@@` is
written where DCC32 requires it (with `@` it stops with "Constant expression expected").

## What remains (`remaining.json`, 3,687 B of the 4,071-B pool on the scratch base)

| Bytes | Reason | Next route |
|---:|---|---|
| 1,110 + 135 | only native code reads the object / unreferenced | accept reader bodies |
| 856 + 456 | pointer target undeclared: resourcestring records in CODE (`PResStringRec` cells, owned by linked-resource-descriptors, about 336 B), unowned CODE and unowned AnsiString literals, methods of template units (`GB…TX.sub_…`), layers with include files | rule candidate for resourcestrings; owners of the literals first |
| 704 | accepted code takes the address without a typed access | declared record types |
| 431 | extent / declaration / reader disagreements, unexpressible values | more evidence |

Runtime behaviour of an edited game is not tested; full EXE checkpoint pending.
