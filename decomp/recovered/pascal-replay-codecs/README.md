# Packet codecs and save-state sections

`save-replay-04` installs **100 complete Pascal bodies / 4,296 indexed bytes**:
50 packet/header/codec/constructor methods and 50 replay-state, collection and
section operations. No outside-index bytes are added. Installation is the
explicit whitelist in `../project.json`, not everything compiled by this unit.

The complete proofs are in
[`../../experiments/save-replay-04/proof.json`](../../experiments/save-replay-04/proof.json).
The two byte-writing bodies already accepted in `pascal-save-replay` and five
previously accepted count getters are reused and independently checked without
new coverage credit. Compiler-only facades,
callbacks, initialization, stock RTL and VMT metadata are not installed.

## Wire format and API

`TPacketWire` represents the 24-byte native `TXPackage`; `TPacketWriter`
represents `TXPackageWriter`. Their parent chain, instance size, managed field
at +8 and dynamic Byte-array element metadata are checked independently.
The recovered constructor allocates 14 header bytes, sets write position to 14
and read position to zero. Its original native VMT and allocator remain bound.

The buffer header is packed:

| Buffer offset | Width | Observed value |
| --- | ---: | --- |
| +0 | 4 | Payload length, excluding the 14-byte header |
| +4 | 2 | Packet kind |
| +6 | 4 | Header value exposed as `RouteA`; full meaning remains unresolved |
| +10 | 4 | Header value exposed as `RouteB`; full meaning remains unresolved |

The object has a separate four-byte tag at +4. Replay append stores a **Single**
timestamp in that slot; record serialization copies its four raw bytes.
It must not be confused with the two-byte packet kind in the buffer.

The source exposes typed scalar/string/vector wrappers, bit reading, header
access, position setting, packet copy, write-at-position, stream writing and
payload-only append. Strings use two-byte or one-byte lengths and clamp writes
to 65,535 or 255 bytes respectively. Read-into-string uses the retained native
unique-string-buffer ABI; the fixture explicitly checks shared-string lifetime.
Bit reading consumes the least significant bit first.

Native behavior is preserved, including unusual cases: a nonempty
`SaveToStream` writes `payload + 14` bytes but compares the returned write count
with the payload length. A normal successful complete write therefore returns
False. An empty packet writes nothing and returns True. `SetReadPosition` may
accept negative positions and ignores a requested position equal to payload
length. These routines are not hardened parsers.

`TReplayState.Load` reads metadata, an eight-byte timestamp, version and two
Single range values, skips 96 reserved bytes, reads the packet count, then
each four-byte tag and its packet. Recorded range defaults, record-kind 2 time
handling, reset/finish flags, pool reuse and timestamp append are recovered.
The retained metadata serializer and raw packet loader remain native.

`C3SaveReaders` also supplies paired section writers/readers and their direct
collection helpers for water, track-node lists, decals, triggers, ambient sound,
camera state and scalar/index state. Child payload implementations are native.
The decal writer omits parented objects and writes the filtered count. The sound
writer writes its unfiltered count but omits transient objects; that original
behavior is preserved rather than silently corrected.

## Ownership and retained boundaries

The `TSave*`, `TMap*`, section and replay-state declarations are partial borrowed
ABI views. Do not use their fixture instance sizes to allocate, copy, finalize
or free native engine objects. Native collection access, constructors, child
destructors, script/metadata payloads and vector conversion retain their original
entry points. The pool transfers packet ownership according to the recovered
native acquire/release path; raw pointers passed to write methods are borrowed
for the call. Packet copies have independent dynamic byte buffers.

Five bodies remain explicit compiler/fixture facades, with zero source credit:

| Native VA | Boundary |
| --- | --- |
| `005B3E84` | Raw packet reader |
| `005B4368` | Incremental stream-to-packet loader and exception behavior |
| `007E5FB4` | Outer track-list collection reader |
| `0080CA1C` | Decal collection reader |
| `00736774` | Replay package-by-index accessor |

`PacketFixtureHook` and `SaveFixtureHook` are for owned fixtures only. Missing
hooks fail closed; they are never installed in the game. Tests use an explicit
raw-reader model and a complete-input packet-load model. Child serializers and
collection operations are explicit callbacks. These do not establish native
partial-read, EOF, exception or full child-payload behavior.

The larger map/scene/player/script/stored-data serializers and the replay command
dispatcher remain separate recovery work. This increment does not complete the
save/replay subsystem or claim natural game loading/playback.

## Reproducible checks and edits

From the repository root, under the contributor's shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-04/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-04/edit_demo.py --project .local/sr4-new-edit
```

The verifier compiles fresh DLL/MAP output, checks all complete native/compiler
CFGs, 13 complete stock ABI spans, the dynamic array and native class contracts,
200 negative proof mutations and 1,427 Delphi fixture checks. Generated compiler
artifacts remain local.

The owned edit demonstration changes the short-string writer limit from 255 to
254, builds the complete EXE, restricts all differences to two operand bytes in
`005B47F4`, and executes the fixtures with revised expectations. Supported edits
are within these typed packet and section algorithms, respecting retained native
ownership and ABI contracts. Changing object layouts, child payload formats or
engine lifecycle requires additional proof. No game process, installed assets,
mods or profile are used by these checks.
