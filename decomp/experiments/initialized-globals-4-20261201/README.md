# Initialized DATA globals, batch 4: pointers to owned resourcestring descriptors

Batch 4 of [initialized-globals-3-20261201](../initialized-globals-3-20261201/README.md) (and batches 1 and 2). It
takes the DATA pointer cells that batch 3 leaves under `pointer_target_undeclared:owned:CODE`: cells whose target is
a Delphi `TResStringRec` descriptor in CODE (module pointer + string resource identifier) that
[linked-resource-descriptors-20261128](../linked-resource-descriptors-20261128/README.md) already owns. The objects
are writable typed constants `G<VA>: Pointer = @Unit.SName;` in
[InitializedGlobals4.pas](../../recovered/source-initialized-data/InitializedGlobals4.pas); the mixed build takes their
bytes from fixed-address NASM chunks `initialized_globals_4_01/globals_<va>.asm`, which `verify.py` generates from
the freshly compiled DLL, never from the native image.

| Unit of the named resourcestrings | Objects | Bytes |
|---|---:|---:|
| `SysConst` (month and day names, file/OS error messages, ...) | 56 | 224 |
| `Consts` (message-dialog captions and buttons, menu shortcut key names) | 21 | 84 |
| **Total** (scratch proof `.local/wave8/RSTR/evidence/ig4-proof-scratch.json`) | **77** | **308** |

The cells look like the native tables of SysUtils (`DefShortMonthNames` etc.), Dialogs (`Captions`, `ButtonCaptions`)
and Menus (`MenuKeyCaps`) (not verified); only native code reads them (type `Pointer` by the relocation rule, as in batches 2-3).

## Binding rule (content binding of resourcestring descriptors; owner question)

The rule DATAR proposed (MAP public at the compiled target of accepted patches, extended to CODE descriptors)
reaches **none** of these cells: no accepted, installed body has an absolute patch whose `native_target` is any of
the 84 descriptors (every layer manifest was searched; the only equal integers are compiled-layout coincidences
in `compiled_target` / `dependency.va`). Batch 4 therefore uses the content binding that the owner approved for
AnsiString literals (batch 3, 2026-12-01), applied to the descriptor object:

1. **native object**: the cell target `t` is in CODE, relocated at `t` and not at `t+4`; `[t]` points into
   DATA/BSS (the module variable) and `[t+4]` is the identifier of a native `RT_STRING` resource. Every byte of
   `[t, t+8)` is owned source in the guarded inventory (owner records with their evidence proof are written into
   selection.json, re-checked by `verify.py --inventory INV` at install; the evidence proofs are pinned inputs).
2. **name**: the resource text is unique in the native string table and is declared exactly once (unit, name) as
   an interface `resourcestring` of a pinned Delphi 7 source (`decomp/reference/delphi7/Source`, read as the
   Win32 compile reads it: `{$IFDEF}` evaluated with MSWINDOWS/WIN32/VER150) whose unit is linked into the game
   (named in a Win32 uses clause of a recovered layer source), has a pinned DCU in
   `decomp/recovered/tools/Delphi7/lib` and is not compiled from a recovered layer source. The reference source
   and the DCU are pinned inputs.
3. **witness compile** (`compile.py`, fresh DCC32 each run): the compiled cell is relocated and holds exactly
   `@Unit.SName` (the witness `Targets` table); the compiled `TResStringRec` at that address has a relocated module
   pointer and an identifier of a DLL string resource whose text equals the native descriptor's text. Only then the
   emitted dword is the native descriptor `t`.
4. **demonstration edit**: the first object is re-pointed to another selected resourcestring of unique text; the
   compiled cell binds by content to that one's owned descriptor and exactly the 2 differing bytes of that object
   change in the mixed build (`94ad` -> `ecab`, G008FB9F8 `SShortMonthNameApr` -> `STooManyOpenFiles`).

## What remains

`remaining.json`: 3,763 B of the 4,071-B pool on the scratch base; `batch3_rules` (472 B) are batch 3's selection.
Refused descriptors (`summary.json` `resstr_refused`):

| Cells | Reason | Next route |
|---:|---|---|
| 6 (24 B) | Indy `IdResourceStrings` is compiled from a recovered layer source (`pascal-network-indy-20261115`), so the stock-DCU rule does not apply; `Connected.`/`Disconnected.` would also be ambiguous (RSLog*/RSStatus*) | bind through the layer's own compile (MAP segment 0001 public at the compiled descriptor) |
| 1 (4 B) | `Confirm` is declared by `Consts.SMsgDlgConfirm` and `VDBConsts.SConfirmCaption` (TntDBLogDlg uses VDBConsts) | owner decision on name choice |
| 24 descriptors | descriptor bytes not owned yet (outside linked-resource-descriptors) | owners first |

Runtime behaviour of an edited game is not tested; full EXE checkpoint pending.
