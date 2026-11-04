# Object graph writer and camera collection streams

Three complete production Pascal bodies are installed:3,356 indexed
bytes plus14 ordinary-finally continuation bytes,3,370 full native bytes.

| API | Native entry | Scope |
| --- | --- | --- |
| TCameraCollection.Save(Stream,Fast) | 00768E94 | Count and ordered item writers; full Integer32 Fast forwarded unchanged |
| TCameraCollection.Load(Stream,Fast) | 00768EF4 | Stock TCollection.Clear, count, original Add factory, named item local and item readers |
| TObjectWriter.Save(Stream) | 007C965C | Complete object graph payload, reference forms, properties, optional streams, filtered nested children and attachments |

The object writer pairs the previously installed full object reader. Its owned
CPU evidence uses an independent typed wire decoder; it does not execute the
reader's native factories, restore queue or post-load lifecycle.

Object references encode u+positive stable index, i+player/object indices,
TXGameObject+four identifying strings, g+group index, p+player index, or an empty
string for nil/unrecognized references. The actual imported seven-label table
also retains the two legacy labels used by readers. A verified linker import
slot binds the existing C3GraphNames table to the original engine slot.

The payload includes a Double8 time difference, fixed scalar/vector fields,
model bounds/slot checks, a three-state optional selector, child streams and
all19 state getter values. When the state property is absent, the real Delphi
prologue initializes those local fields to zero. Two historical placeholder
bytes repeat the earlier mode byte; they are not silently converted to canonical
Booleans. Scalar names without established semantics remain physical offset names.

The writer counts and writes only children that are game-object instances and
whose Parameters.Flags.Flag25 is false. It writes three identifying strings
before each recursive payload. SkipChildren is serialized; it is not an extra
writer-side filter. Each attachment is present only when enabled by the native
load-config property and has positive retained filer count. Stream ownership
remains with the caller. Native I/O errors propagate with partial output.

All engine-facing declarations are **borrowed views**. The object prefix is428
bytes versus440 native, group4 versus432, player4 versus128, and render4 versus128.
Never allocate, copy, destroy or finalize an engine object using these types.
Native constructors, VMT/init tables, class reference slots, globals, parser/
model services and callback/filer implementations remain original. The source
metadata, hooks, carrier startup and helper bodies are never installed or credited.
WriterProbe.dll is compile-only and must never be loaded.

The source collection inherits actual stock TCollection (24-byte base and
inherited managed string at20). Owned fixtures use real collection storage and
owning proxy items for test payloads, making clear/destructor behavior observable.
This is separate from ownership of the engine's collection and items. Native
ClassIs checks bind original class reference slots, not fixture VMTs.

From the repository root, with a current shared claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-42/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-42/edit_demo.py
```

Fresh proof recompiles real sources, verifies full independent native/MAP/CFG/
SEH bounds, non-address bytes, declared relocations and complete used stock ABI
spans. It checks borrowed extents, inherited managed layout, class/global slots
and original tag data, rejects25 evidence corruptions and three Python -O runs,
and executes3,860 owned CPU assertions. All three methods, six reference forms,
model/selector/property gates, nested child filtering, optional streams and
injected I/O/child exceptions are covered. A fresh camera_contract.py additionally
runs105 real-source layout/API checks with no extra source credit. Retained
services are explicit models; this is not a natural-file or native lifecycle test.

The controlled source edit changes the object's stream version tag4 to5. Full
baseline/edited EXEs must differ at exactly one MOV immediate byte. The independent
CPU decoder observes tag5 in root and nested streams, with all3,860 assertions.
This demonstrates source control of the tag only. Compatibility of a new version
with native readers or natural files is not established by this experiment.

This increment exhausts the earlier **named direct-child list**, not the entire
save/replay/map subsystem. Six original difficult functions remain (2,524 indexed
bytes), as do unresolved virtual target families, native factories/lifetime,
post-load actions and a representative versioned natural-file corpus. The
frontier keeps these limitations; no global format-completeness claim is made.
