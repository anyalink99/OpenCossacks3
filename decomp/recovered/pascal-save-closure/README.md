# Save/replay closure increment

This increment installs thirteen complete Pascal bodies. It adds3,391 unique indexed
bytes and100 separately owned exception/finally/table bytes,3,491 full bytes.
It is a partial save/replay/map increment. The full formats are not closed.

| Native VA | API | Full bytes |
| --- | --- | ---: |
|005B4368|TPacketTail.LoadStreamTail|239|
|00520CE4|TFunctionTail.FindTail|67|
|007B03FC|DecodeGroupTail|159|
|0078F2F0|TPlayerSave.SaveTail|795|
|00790D10|TPlayersGraph.ResolveTail|383|
|008658DC|TValuesSave.SaveTail|334|
|0078E4C0|TPlayer.Create|567|
|0080FC44|TArchiveTail.AttachWaterTail|112|
|00895D70|TNode.FullKeyTail|126|
|005B3E84|TPacketTail.ReadBytesTail|84|
|0070A708|TContextTail.LoadNodesTail|229|
|00898178|TNodeTail.WriteSetTail|247|
|008505D0|TDefinitionLibraryTail.GetPatternTail|149|

## API and ownership

Packet loading incrementally fills the14-byte header and payload, resets a
previously complete packet, clamps a negative header length to zero and catches
read exceptions. Failure is not transactional: already read bytes/state may
remain. Raw reading checks the cursor and payload boundary, copies bytes backward
and advances the cursor only on success. The caller owns the destination and must
provide enough writable storage; the native routine does not validate that pointer.
Packet storage is a managed dynamic
Byte array; the packet/header views reuse the existing24-byte native contract.

Descriptor lookup first searches arguments for categories0/4 and otherwise uses
the retained base lookup. Encoded group handles use two SmallInts with bit15
markers, clear those markers and resolve through retained player/group services;
exceptions produce nil. Deferred reference resolution covers seven reference
kinds, clears each destination before resolution and clears the queue afterward.
Failures from uncaught retained services can leave a partially resolved queue.

Player writing emits the original tags, scalar fields, scripts, object payloads,
command groups and extra-list calls. Native child factories and serializers remain
explicit bindings. Value writing packs count/parser/globals flags, writes each
serialized value and kind, and optionally delegates parser/globals payloads.
OSW full names omit the outer root key. Water attachment preserves the virtual
attach callback, original batch factory/callback pair, default100 and target link.

Node loading selects a named node or visits children, skips filtered names and
delegates value conversion to the previously recovered context loader. The
four-byte name handle borrows an AnsiString data pointer represented as an Integer;
the caller must keep that string alive throughout the call. Set writing accepts
storage of at most8 bytes with enough bits for all names, visits names in reverse
order and emits each bit through the retained OSW Boolean writer. Its managed
open-array element is independently checked against the original String RTTI.

Terrain pattern retrieval checks the pattern index/count, reduces the variant
modulo the count, tries lookup then creation and increments UseCount for a nonempty
shape. The borrowed library prefix is1,100 bytes; it is never an engine factory.
Its original imported global at008FBD00 points to the independently checked16-byte
zero vector. Source vector storage and carrier VMTs are not installed. Context and
OSW borrowed source prefixes are256 and24 bytes; they do not authorize allocating,
copying or destroying engine objects as source-owned objects.

Explicit eliminated local snapshots preserve D7 register allocation in several
bodies. They contain no ASM or emitted padding. Removing them requires a fresh
complete byte proof even though the Pascal-level result appears unchanged.

The player constructor has a complete128-byte owning native layout. Its five
managed AnsiStrings at+12,+88,+92,+96,+100, native allocation envelope, one
managed finally frame and original factory slots are checked independently.
Referenced child ownership/destruction still belongs to the original native
classes. Native factory instance sizes are28,68,44,36,28,20 bytes; their source
call facades are borrowed prefixes, not owning allocation/copy/finalization types.
The engine allocates its original full classes through the original VMT slots.
Source carrier VMTs, facade bodies, initialization and fixture stand-ins are never
installed or credited. Do not allocate/copy/free native engine objects using
borrowed source view instance sizes. CPU fixtures allocate only their own stand-ins.

## Build and supported edit

From the repository root, use the pinned Python environment:

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/save-replay-38/verify.py
python decomp/experiments/save-replay-38/edit_demo.py
python decomp/experiments/save-replay-38/closure_audit.py
```

Run expensive commands through `tools/recovery.py run --claim YOUR_CLAIM -- ...`
when doing recovery work. The complete original EXE must match SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
The isolated edit demo copies the project, changes the water batch default100 to101,
builds two complete EXEs and requires exactly one changed native immediate byte.
Its397 CPU checks then observe101. It launches no game and touches no installed
assets or user configuration. This is a supported fixed-size edit; grown bodies,
new dependencies and changed native layouts require a fresh placement/ABI proof.

The compile-only carrier has a separate versioned `-$C-` profile. It suppresses
compiler-generated source-path literals in uninstalled assertion helpers, making
MAP placement reproducible across checkout paths. Installed functions still match
all original bytes and address operands. The full game retains its original
assertion helper. Earlier builders/checkers/compiler defaults remain immutable;
AST checks verify unchanged old paths and the single new carrier flag. Historical
verifiers are freshly run in exact Git tree `c5fcac9e9527137a302dcfd1b2a224147b8c7e4c`.
Current historical source inputs, layers and accepted entries must preserve that tree;
the current full build then proves old and new layers together.

## Evidence limits and remaining work

397 owned CPU checks cover20 packet short-read limits, exact header/payload bytes,
reset and read errors, golden value bytes and writer/parser failures, OSW paths,
descriptor hits/fallback failure, deferred queue clearing, invalid group handles,
player nil-save/constructor-failure boundaries and water nil/success/model failure.
They also exercise raw packet partial/complete/empty/rejected reads, named and
filtered node loading, golden OSW bit values/storage limits/ensure failure and
invalid/missing/existing terrain patterns with empty/nonempty shapes.
State/library/render services use explicit source stand-ins. Native packet assertion-failure behavior is not exercised by the carrier fixture. Successful complete
player construction/writing, resolved native group objects, natural rendering and
representative game save/replay/map round trips are not established by these tests.

Six candidates /2,524 indexed bytes of the earlier19-function tail remain unmatched.
The bounded audit decodes250 roots, including five table-bearing functions; it
finds35 retained direct serialization boundaries /17,237 indexed bytes,65
unclassified direct targets and1,310 indirect sites. Indirect sites are not distinct
missing functions. The serializer inventory is a lower bound within the declared
root set, not a complete remaining-size estimate. Review receiver/VMT targets,
format ownership, version dispatch, callbacks and malformed/truncated inputs before
claiming complete formats. See the frozen closure audit and remaining inventory in
`../../experiments/save-replay-38/`.

Frozen dependency labels and the frozen closure audit use the exact C5 baseline
plus these thirteen freshly proved bodies. This keeps historical evidence stable when
later source batches are accepted. `closure_audit.py` computes a live inventory;
`--check-snapshot` freshly decodes the pinned epoch and checks the frozen audit.
