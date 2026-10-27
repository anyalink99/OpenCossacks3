# Replay, save and map IO: first integrated increment

The main `recovered/project.json` installs **60 complete Pascal bodies** from
66 fixed candidates: **4,543 indexed bytes + 172 independently owned handler
bytes**. This is an increment of the subsystem, not a complete save-game format
implementation. The other six bodies remain native.

| Installed group | Bodies |
| --- | ---: |
| RecordCustom contexts, primitive/buffer/string API and package sizes | 35 |
| TXPackage/TXPackageWriter primitives, including PackedFloat | 11 |
| Profile save/load API and saved-map index | 9 |
| Map/replay/custom path resolvers | 3 |
| File-save wrapper and record-container writer | 2 |

[Exact installed entries and remaining work](API.md),
[packet and file-format evidence](FORMAT.md),
[complete proofs and reproduction](../../experiments/save-replay-01/README.md).

## Files and native boundaries

`C3ReplayPackages.pas` contains the package prefix and the recovered writer.
`C3ReplayAPI.pas` contains the stdcall script API. `C3ReplayNative.pas` contains
borrowed prefixes, selected recovered methods and named compiler call facades.
Only the exact manifest whitelist is installed. Compiler-only helper bodies,
fixture callbacks, class VMTs, initialization, stock RTL identities and deferred
functions are never copied to the EXE or counted as source.

The native `TXPackage` and `TXPackageWriter` have 24-byte instances. The view
exposes a dynamic byte-array pointer at +8, position at +12 and bit accumulator
and mask at +20/+21. The position prefix is a non-owning alias of the same +12
field, used to reproduce the original D7 expression evaluation. A packet's
first four buffer bytes hold its payload length; its header is 14 bytes.

All game objects reached through these declarations are **borrowed**. Keep the
original native VMT, allocator, managed fields and destructor. Do not construct,
copy, resize as a record, or free a game root, submanager, manager, profile,
GUI, map holder, state machine or collection through these partial views.
Native profile instances are 36 bytes; the profile view exposes only the name
at +4. Manager and root views also describe only the fields used here.
The fixture process can allocate and free its own complete compiler classes;
that does not establish ownership of any game instance.

The script API obtains the root through the retained native singleton getter.
`UserProfileLoadMap/Replay/Custom` schedules a load by assigning the native
managed filename and setting the load-needed flag. The actual object-graph
loader remains native. AnsiString results and fields keep their Delphi ownership
rules; primitive `ReadShortString` also returns AnsiString at the outer API.
The underlying reader/string encoding implementations remain native.

`RecordCustomWriteBuffer` borrows the address of `Data` for `Count` bytes.
For an array, pass `Buffer[0]` with its byte count; for an existing data pointer,
pass the pointed-to storage. Passing the pointer variable itself supplies the
bytes of that variable. No buffer ownership is transferred.

`SaveReplayToFile` keeps the native UI/worker suspend order and cleanup. Its
open operation precedes the try/finally block. The callback tests preserve that
failure behavior rather than introducing an unproved change to native control
flow. They perform no real file save and do not exercise engine threads.

## What can be edited and reproduced

From the repository root, using the configured pinned environment:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-01/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-01/edit_demo.py --project .local/OWNED_FRESH_EDIT
```

The baseline reproduces the entire 5,768,048-byte EXE, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
The edit demo changes only the byte-count argument of WriteInt24 from 3 to 2
in an owned project copy, builds a full EXE and checks that all other bytes are
unchanged. An owned fixture verifies the resulting two-byte output. This is an
intentional wire-format edit for demonstration, not a compatible game-save change.

The current fixed-slot path supports edits preserving the proved instruction
layout and native call set. New calls, changed ABI/layouts, larger/smaller bodies
and complete new formats require additional proof and placement support. Edits
to deferred/facade routines do not replace their native game implementations.

## Validation and remaining scope

The fresh verifier recompiles the original source and derives independent
compiler MAP and complete CFG bounds. Ordinary bodies retain the existing
unchanged address/graph checkers. Five profile saves use the separate versioned
`d7-empty-except-managed-finally-v1` profile in `nested_save_link.py`; the main
builder dispatches only those explicit proofs to it. It requires exactly two
relocated registrations, all six expected FS accesses, the normal exception skip,
the precise DoneExcept call and three-string cleanup, and complete CFG coverage.
Its only extra CFG entry is handler+5, justified by the uniquely identified named
stock HandleAnyException span and its explicit `add ebx,5; ...; jmp ebx` ABI.
External runtime references are ABI identities, not recovered helper source.
Every source-body non-address byte and every linked operand still matches.

The verifier independently checks the Trim/SameText/CompareText/ExtractFilePath call
identities; CompareText is a stock DCU identity and earns no Pascal credit.
Three complete profile path methods include 14-byte native finally tails each,
bounded by their original registration, handler, continuation and next indexed
entry. The five save methods own another 130 bytes of inline exception/finally
handlers; all 172 outside-index bytes are excluded from the fixed percentage.

**27,436 owned CPU/callback checks** cover packet golden bytes, bit order and
partial-byte flush, Int24 truncation, Single and bounded PackedFloat, growth,
header length, nil-package paths, managed empty string results, context dispatch,
profile paths and scheduled loads, container field order and 96-byte padding,
and save callback cleanup under injected errors, including actual Delphi catch
and managed cleanup in the owned process. Fourteen negative proof checks reject
changed operands, missing tails, wrong runtimes, skips, string cleanup counts,
resume offsets, unknown profiles and new replay call targets.
Real map loading, natural recording/playback, compression, game-state serializers,
network synchronization and rendered/game behavior are not tested here.

The six remaining candidates are one context body with byte differences
and five file/map graph serializers/loaders without recovered complete source.
They remain native; neither partial matches nor identities increase coverage.
