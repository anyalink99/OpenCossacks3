# Typed value lifetime and descriptor storage

1 November 2026. Batch17 installs **62 complete Pascal bodies / 3,385 full native
bytes: 3,357 indexed + 28 outside-index** in the main recovered project. The
30,000-byte limit is a ceiling; unmatched bodies do not contribute. The original
EXE remains SHA256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

## API and original behavior

`C3TypedLifecycle.TContext.InitializeValue` and `FinalizeValue` walk class fields
and flatten nested fixed arrays to their base element, invoking the resolved
script initializer/finalizer when present. A class callback runs before its
eligible members. A scalar with no handler is left untouched. Kind predicates
check both the descriptor category and value kind; an array suffix must only be
read for an array. Array sizes, strides and element sizes must be valid: these
original bodies are not malformed-descriptor validators.

`AllocateValue(Context, Type, var Data, Zero, Initialize)` uses the retained game
allocator, optionally zeroes the block, then optionally initializes it. A nil
type leaves Data unchanged. `ReleaseValue` optionally finalizes, frees a nonnil
block through the game allocator and clears the caller's pointer. Allocation or
callback exceptions retain original propagation behavior. No rollback or owning
copy of an arbitrary engine object is added.

`PrepareTypes` visits tracked types in reverse order and completes those whose
flag 2 is clear. `TDescriptor.CompleteMembers` marks a schema complete before
visiting constants, types, functions and symbols, each in reverse order.
`TFunctionView.CompleteArguments` visits its arguments and return type. These
functions retain the original virtual completion slots and native factories.

`C3TypeDescriptors` supplies 22 nullable category/value predicates, descriptor
list indexing and replacement, first name-index lookup, latest name lookup with
optional owner filtering, parent/category lookup, initializer/finalizer selection,
and table add/remove adapters. Category 0 searches symbols, constants and types;
category 3 searches the symbol bucket, 5 constants, 6 types. A separate function
list is used for initializer/finalizer selection. `FindAny` passes category 0
and LocalOnly=True; `FindLocal` passes category 0 and LocalOnly=False. Names follow
the retained native case-insensitive comparison. A failed local search may still
consult the builtin-type resolver according to `FindParent`'s category contract.

`C3TypedCallbacks.TCallback` implements WriteData, ReadData, Measure and SkipData.
The original exclusive argument limits are 6, 8, 6 and 5; a missing handler or
missing code pointer suppresses invocation. ReadData independently queues an
eligible post handler with fewer than four arguments. Measure returns zero when
its handler is ineligible. Dynamic stack invocation and post-object allocation
remain native, including `0070EA30`, whose assembly is not credited as Pascal.

## Borrowed views and ownership

Every engine descriptor, context, callback and list passed through these APIs is
borrowed. Keep its original VMT, factory, managed-field operations and allocator.
Do not construct, clone, zero, copy or free an engine object as one of these view
classes. `AllocateValue` owns a typed **payload block**, not a descriptor or a
class instance. The caller must use the matching type and allocator on release.

`TDescriptor` names alternative fields in a common native prefix. Its +0x18 slot
is a symbol table for a scope and a value-type reference for variable/constant
predicates. Kind at +0x2C and function kind at +0x40 are accessed only in their
stated descriptor variants. This wide view is not the allocation size of every
native descriptor. The original TDSBaseObject is 24 bytes, TDSTypeBase 52,
TDSFunction 68 and TDSTypeCompileBase 96. `TFunctionView` is a 64-byte borrowed
prefix of TDSFunction, with arguments at +0x38 and return type at +0x3C.

The list view has data at +8, count at +0x0C and owner at +0x20; its 36-byte width
matches TDSBaseObjectList but does not provide an owning implementation. Names,
context opaque fields and callback fields retain the previous module's managed
ownership contract. Callback Name parameters point to live borrowed AnsiString
slots, valid only during the call. Queued post handling stays behind its original
native boundary.

Initializer/finalizer temporary arrays are unmanaged arrays of pointer-sized
elements. The proof independently checks both native and compiled dynamic-array
RTTI: relocated typeinfo slot, kind 17, anonymous name, four-byte element width,
nil managed type references, variant type -1 and the owning unit string. Metadata
receives no source credit. The compiler's finally cleanup is proved in full,
including 14 outside-index bytes for each of these two bodies.

## Reproduce and edit

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-17/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-17/edit_demo.py --storage C:/cossacks-deep/w
```

Initialize owned short storage with the existing guarded validation driver.
The three carriers compile current source with the pinned Delphi toolchain.
Only the exact production whitelist is installed; fixture hooks, native facades,
stock runtime identities and already accepted aliases receive no new credit.
In particular `00520F94` reuses the existing accepted field-chain getter.

The owned edit changes Measure's exclusive argument limit from 6 to 5. A complete
EXE rebuild changes exactly one non-address byte; revised fixtures verify that
five-argument measure callbacks return zero without invoking the handler. Read,
write, skip, lifecycle and descriptor behavior remain covered. Fixed-slot edits
must preserve the proved reference set and CFG; growing bodies need new proof.

## Evidence and remaining boundaries

5,120 CPU checks include real Delphi offsets/widths, exhaustive predicates,
lookup/ownership cases, child-schema completion, nested array/class payloads,
managed strings, zero/init allocation flags, nil guards, callback exceptions,
argument order/count thresholds and post-queue data. They use explicit opt-in
models for retained native parser/interpreter/storage/allocation services.
The edit checks source -> complete EXE and source -> revised fixture behavior
separately. It does not execute the edited game EXE or prove a natural match
save/load/replay scenario.

CopyValue `0070D4D4`, LoadKnown `0070BB04`, LoadNodes `0070A708` and the argument
getter `00520F58` remain native; their unmatched drafts are ignored. The fast
loader's dense-table prefix is not bounded by the existing strict finally
profile. No checker was weakened and no frozen earlier report was changed.
Array/class schema creation, remaining callback/post lifecycle and native script
execution are useful next boundaries; this increment does not complete the
entire save/replay subsystem.

[Full proofs and fresh reproduction](../../experiments/save-replay-17/README.md).
