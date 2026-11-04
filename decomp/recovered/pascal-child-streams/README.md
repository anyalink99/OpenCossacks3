# Child state streams

The main project installs sixteen complete Pascal methods, 3,433 native bytes:
3,391 indexed bytes plus 42 independently owned ordinary-finally tail bytes.
The two units expose the following stream operations:

| Source API | Native entries | Supported wire scope |
| --- | --- | --- |
| `C3ChildStreams.TMovement.Load/Save` | `007C258C/007C2708` | Eleven scalar fields, row-major object-ID grid, `-1` for nil, reader bounds/cache reset |
| `TBinaryFormation.Load/Save` | `0084A298/0084A348` | Row/column counts, Boolean cells, enabled byte |
| `TFormation.Load/Save` | `0084DC1C/0084DE08` | Three scalar fields, eight individual set bits, three trailing bytes |
| `C3ChildValues.TSkyItem.Load/Save` | `0058B17C/0058B234` | Four color scalars followed by three scalars; the native size contract uses `TXStar` |
| `TBinaryItem.Load/Save` | `0085FFEC/0085FF94` | Two strings, two flags and two native child streams |
| `TCache.Load` | `00859004` | Clear, count, native item factory and item readers |
| `TTrackNode.Load/Save` | `007E4794/007E487C` | Names, vector, saved vector, value, string-list entries and reserved bytes |
| `TWaterItem.Save` | `0073B6BC` | Name, two values, coordinates in Y/X/Z order |
| `TExtraItem.Load/Save` | `00789E44/00789DB4` | Army name, named member references, command child, 48+12 raw bytes and reserved bytes |

The old frontier's names are retained for navigation. Names such as
`TFormation.Rotation/Translation/Scale` are provisional labels for flag bytes at
`$24/$25/$26`; tests prove their bit encoding and preservation of other bits,
not a full gameplay interpretation. Unnamed scalar fields remain offset labels.
The track reader appends names to its existing list. The extra reader clears its
member list, ignores names missing from the owner lookup, and updates found
members' extra index. The movement reader clears first, resizes managed rows,
then resolves IDs through the original owner. These side effects are preserved.

All classes are borrowed native views. In particular, the movement prefix is
92 bytes versus the native 100, the track prefix is 92 versus 104, the water
prefix is 172 versus 176, and the army prefix is 164 versus 168. Never allocate,
copy or free an engine object using these source views. Only owned CPU stand-ins
are constructed by the fixture. The nested array contains borrowed object
pointers; resizing manages row storage and does not own or free the objects.
VMT/init tables, globals, carrier startup, service hooks and helper bodies are
not installed into the game. `ChildProbe.dll` is compile-only and must not run.

`ChildHook`, `ValuesHook` and the existing `C3StateWire` fixture models are enabled
only by owned tests. Production calls bind original native clear/find/index,
resize/cell, factory, string, command and child-stream implementations. Only the
sixteen whitelisted methods receive source credit. Retained boundaries and full
stock-runtime identities are recorded separately in the proof.

The original codecs use ordinary `TStream.Read/Write` in most places and do not
add transfer-count checks. Track vector I/O uses `ReadBuffer/WriteBuffer`.
Negative dimensions, hostile counts, arbitrary engine lifetime and truncated
natural files are not made safe by this recovery. Fixture hooks bound their own
allocations; this is not an extra engine input-validation claim. Nil behavior
also follows the original: movement has no nil gate, while cache clears even
with a nil stream. Other installed methods guard nil streams.

Reproduce from the repository root with an active shared claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-40/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-40/edit_demo.py
```

Fresh verification recompiles production Pascal, proves complete independent
native/MAP/CFG boundaries and address bindings, verifies borrowed widths,
managed fields, nested-array RTTI and seven full stock ABI spans. It rejects 93
corruptions and runs 4,414 owned CPU assertions, including all 256 flag
combinations, wire-order checks, empty/nil cases, round trips, missing member
references and injected I/O exceptions. String helpers and unrecovered child
services are explicit models; native factories and natural game files are not
executed.

The supported editing demonstration changes the first flag selector from axisX to axisY in the
actual `TFormation.Save` source. It builds complete baseline and edited EXEs,
requires exactly one TEST mask immediate change from 1 to 2, and executes all 4,414
CPU assertions with the changed first-flag expectation. Other bits, fields and codecs
remain covered. No installed game/assets/mods/profile or game process is used.

This is a shipped source increment, not completion of saves, replays or maps.
The bounded frontier still retains 22 previously named child serializers,
11,036 indexed bytes, the six original difficult candidates, unresolved virtual
target families and native factories/post-load callbacks. This is a lower bound,
not a complete remaining-size estimate. A representative versioned natural-file
corpus and engine lifecycle validation remain separate work.
