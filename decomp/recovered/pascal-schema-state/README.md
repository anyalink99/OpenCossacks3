# Array schema creation and queued post callbacks

2 November 2026. Batch18 installs **15 complete Pascal bodies /1,775 full native
bytes: 1,727 indexed +48 outside-index** in `recovered/project.json`. The
30,000-byte cap is a ceiling, not source credit for unmatched candidates.

## API and ownership

`C3SchemaState.TContext.GetOrCreateArray` resolves a base type through the original
builtin resolver/type table, recursively creates nested arrays, normalizes their
names, reuses existing descriptors and calls the original virtual array factory
when missing. Missing element types return nil. Factory failure logs the original
diagnostic. `ArraySymbolName` generates internal identifiers; `ArrayTypeText`
generates bracket notation. For example, nested Int arrays produce `Int_3__2_`
and `Int[3][2]`. Nonzero lower bounds use `dd` internally and `..` in display text.
`NormalizeName` replaces brackets, dots, commas and spaces using the original
rules. These functions preserve input AnsiString ownership/copy-on-write.
`ArraySize` computes element size times range length; it is not an overflow or
malformed-descriptor validator. `TFunctionInfo.ArgumentAt` returns nil outside
the argument list bounds and otherwise returns the borrowed descriptor.

`C3PostState.TCallback.QueuePost` allocates an original PostInfo and copies the
managed field name while borrowing Data and Owner pointers. The caller must keep
the pointed-to payload/owner alive through queued invocation. `ReleasePost`
checks the index, handler, code pointer and exclusive argument-count limit 4;
it passes Data, a pointer to the live Name slot, Owner, then four nil arguments.
`FinishPost` calls native virtual Clean. Context helpers create/reuse, clear and
release callback lists. Clear explicitly cleans stored items even though the
lists have OwnsObjects=False; this matches the original Clean path. The native
stack invocation at `0070EA30` remains unchanged and receives no Pascal credit.

All engine contexts, descriptors and list views are borrowed. Native allocation,
VMTs, virtual cleanup and managed-field finalization remain original. Do not
instantiate, clone or free an engine descriptor through a borrowed view. The
schema function view only exposes its argument-list prefix at +0x38. Array
factory slot +0x3C is an original native virtual boundary. The original parser's
equal-bound encoding represents a count; explicit lower/upper bounds use their
original range adapters. No general parser implementation is claimed here.

The post factories bind **original class-reference slots**, not the fixture's
VMTs: PostInfo size16/string+8, Callback size60/strings+8,+10,+14,+18,+1C,+20,
and the two lists size28. Independent native/compiled VMT and managed-init-table
checks establish these layouts. The fixture explicitly initializes separate
factory variables. Its list models/destructors and metadata carrier are never
installed in the game and receive no source credit.

## Reproduce and edit

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-18/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-18/edit_demo.py --storage C:/cossacks-deep/w
```

Initialize owned short storage with the existing guarded validation driver.
The exact source whitelist is compiled with the pinned Delphi toolchain. Runtime
identities, native/model facades, metadata and unmatched drafts are excluded.
The controlled edit reduces ReleasePost's exclusive arity limit from4 to3.
It changes one byte in a complete EXE and revised CPU fixtures verify suppression
of three-argument callbacks. Fixed-slot edits preserve the reference set and CFG;
growing bodies require new ownership/proof, not checker exceptions.

## Evidence and remaining work

2,420 owned CPU checks /1,645 modeled calls cover nested schema names/cache,
factory failure, offsets and widths, managed input names, callback argument order,
arity/nil/code guards, queue disposal and list lifetime. Mutated bodies/bindings
and wrong factory slots, instance widths, managed offsets and BSS contracts are
rejected. Models are explicit opt-in, fail closed and are not native execution.
The edit independently checks source -> full EXE and source -> revised fixtures;
the game EXE, natural saves/replays and live script callbacks are not executed.

Five kernels remain native with zero source credit: LoadClass `0070BFE8`,
LoadArray `0070C374`, CopyValue `0070D4D4`, LoadNodes `0070A708`, and LoadKnown
`0070BB04`. Their complete-body drafts do not match or cannot be bounded by the
existing strict grammar; no checker was weakened. The corrected LoadClass ABI
uses a Point(0,0) argument after a nil data pointer, not a Variant conversion.
Further work must finish these bodies and validate real callback/save scenarios
on an owned snapshot. This increment does not complete the persistence subsystem.

The batch17 compatibility verifier preserves its original dependency provenance:
newly accepted QueuePost/argument-getter source does not turn historical native
facades into different frozen report rows. `verify17_compat.py` pins the original
verifier and input inventory, runs the original complete producer and compares
the full old proof unchanged. Native-prefix/runtime/body/installation checks
remain active. Batch18 also freezes its prior-source dependency snapshot so
future ledger growth cannot change this descriptive classification.
