# Typed script-state persistence

1 November 2026. This increment installs **32 complete bodies / 6,908 full native
bytes: 6,638 indexed + 270 outside-index** into the main recovered project.
The full baseline EXE stays SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
This is an integrated persistence increment, not completion of save/replay support.

## API and wire behavior

`C3TypedState.TContext` exposes native type lookup/collection, binary type-document
iteration, `ValueSize`, `WriteValue`, `ReadValue`/`ReadSerialized`, tree value export
and import, selected variable export, member-data lookup and callback registration.
`TCallbackTable.FindName/FindType` and their nullable lookup wrappers are recovered.
The root reader `0070B54C` is complete: **1,461 bytes**, including all three dense
case tables and the managed-string finally continuation. The registry
`0070DB4C` is complete: **2,113 bytes** including diagnostics and cleanup.

The binary value path handles primitive bits, strings, fixed/nested arrays and
class fields. Strings use the retained game string reader/writer. Kind 1 is
written as raw bytes but skipped when read; it must not be treated as restored
pointer ownership. Classes serialize declared members rather than record padding.
Changed classes resolve fields by name and consume unknown source fields. Changed
arrays preserve the original range checks and element-type behavior. The native
algorithm compares a zero-based loop counter with destination Low/High and does
not rebase the destination offset: arbitrary nonzero lower bounds are not a new
safe conversion API. Stream lengths, object graphs and type descriptors must
satisfy the original caller contracts; these bodies add no new input validation.

The callback registry resolves each type and its serialize, unserialize, size,
post and seek handlers, then six before/after/final handlers. Parent lookup and
diagnostics preserve native behavior. Invalid argument counts are logged without
necessarily clearing the resolved function pointer. A seek handler must have an
accessible first argument for the original kind check. The actual script
interpreter and dynamic callback invocation remain native boundaries.

The OSW node view retains the earlier names: `Name` at +0x10 is text payload;
`Value` at +0x14 is the key. `SaveValueNode` takes ExpandArrays then MakeChild;
`SaveNodes` takes ExpandArrays, SkipFiltered then MakeChild. Node allocation,
lookup, conversions and wire parsing remain explicit native services.

## Layout and ownership

All engine inputs are borrowed views. Keep native VMTs, factories, allocation,
managed-field copying and finalization. Do not construct, clone or free engine
objects through the facade classes. `TContext` has the same 256-byte width as
TXDMScript but opaque areas include native managed fields; width equality is not
an owning contract. `TTypeView` is a prefix/variant view: Low/High/Element are for
array types, not permission to access that suffix on every primitive type.

TXSerialProcInfo is 60 bytes, with managed strings at +8/+0x10/+0x14/+0x18/+0x1C/
+0x20, handler references at +0x24..+0x34 and SkipFields at +0x38. Callback name
arguments are pointers to borrowed string slots for the duration of the call.
Direct/converted read modes reference the native True/False constants. The
28-byte native callback list is retained; the source list view names only its
borrowed data/count prefix. The compiled fixture subclasses own separate Delphi
allocations and are never installed in the engine.

ClassFlags, read flags and DocumentClass are native imports. Carrier variables
are placeholders for binding and fixtures; changing them alone is not an engine
configuration or native-data edit. All native/model facades, helper identities,
compiler startup and uninstalled methods earn no source credit.

## Build, prove and edit

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-16/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-16/edit_demo.py --storage C:/cossacks-deep/w
```

Use owned initialized short storage as described by the validation driver. The
five small carriers reuse the pinned compiler and existing source dependencies.
The versioned `fixed_image_cases.py` adds a single explicit case-profile route;
the legacy builder and four original checkers keep their exact hashes. AST checks
prove all legacy build paths unchanged. The separate dense-case profile proves
the unsigned bound guard, matching index register, relocated table cells, every
internal target and complete nonoverlapping code/data coverage. No bytes are
masked, omitted or accepted as a guessed instruction. The original finally
checker is retained; this is not a general SEH or table parser.

The reproducible edit switches nested class-field callbacks off in all three
size/write/read methods. The complete EXE changes only bytes at `0070B382`,
`0070B4EF`, `0070B7D4`; revised fixtures verify the wire remains consistent.
Arrays and unrelated fields retain their existing policy. Fixed-slot edits must
keep the proven layout and reference set; new/growing bodies require new proof.

## Evidence and limits

14,839 owned CPU checks cover bit patterns, managed strings, nested arrays,
changed schemas, skips, callback modes, type/name tables, text nodes, binary
parser-boundary iteration and diagnostic branches. 148 negative checks cover
body/profile mutations and corrupted table guards/cells. Real Delphi offsets
and widths are checked against the native class contracts. Native services are
opt-in models in those fixtures, and fail closed when models are disabled.

The edit demo exercises source -> complete EXE and source -> revised owned
behavior separately. It does not execute the edited game EXE. Natural save/load,
replay frames, native script callbacks and malformed external files are untested.
PrepareTypes, the dedicated LoadKnown fast path, CopyValue and LoadNodes stay
native; their unmatched semantic drafts are outside Git. The hard user cap is
30,000 full native bytes; only the 6,908 completely proved bytes are credited.

[Complete proof and reproduction](../../experiments/save-replay-16/README.md).
