# 3DS support increment

This increment installs **45 complete Pascal bodies / 8,853 full native bytes**:
8,451 bytes inside the fixed index and 402 independently owned case-table and
finally-continuation bytes. All 45 candidates from the support pack are proved.
The actual lazy payload decoder, OSW vector-file importer, native utilities and
four native destructors remain boundaries. This does not close the 3DS format,
model import, rendering, or the save/replay subsystem.

## API and ownership

`C3File3DS` exposes the native-used part of the historical GLScene reader:

- `TFile3DS.Create`, `CreateFromFile`, `LoadFromStream`, `InitDatabase`,
  `CreateDatabase`, `ClearLists`, `ReleaseDatabase`, `ReleaseStream`;
- `InitChunkData`, `ReadChildren`, `ReadXDataEntryChildren`, `SeekChild`;
- byte/short/word/cardinal/integer/single/raw/string/header/point/track/key reads;
- node-list construction, ID lookup/renumbering and parent-instance names;
- lazy material/mesh pointer caches and object/motion-list clearing.

The complete installed list is in [proof.json](../../experiments/3ds-support-47/proof.json).
The x86 reader occupies 64 bytes: node-list pointer 4, 20-byte database 8,
stream 28, ownership byte 32, materials/objects/keyframer 36/40/44,
managed filename 48 and method callback 56/60. Material/object/keyframer helpers
occupy 12/24/28 bytes. Managed material/mesh/node records occupy 2020/240/20 bytes;
their recursive string/record/static-array descriptors match native metadata.
The 24-byte chunk has tag/size/position/data/sibling/children at 0/4/8/12/16/20.
Other historical `C3Types3DS` declarations support the native call signatures
and allocator case. Matching widths/managed descriptors does not independently
identify every unused scalar field or prove its payload wire format. Only
fields consumed by the proved bodies and stated fixtures have that evidence.

Native factories, VMTs, managed descriptors and destructors stay original.
Source declarations are ABI views. Do not allocate, copy or finalize an engine
object using carrier classes or guessed record extents. Use existing native
factories. CPU fixtures allocate only their own source objects and records.
`C3Utils3DS` implementations and `TFile3DS.ReadChunkData` are explicit uninstalled
fixture models/boundary declarations. Source destructor methods are also
uninstalled and receive no source credit.

`LoadFromStream` borrows its stream, clears old lists and filename, initializes
the database and reads its structure. The stream must remain usable for later
lazy payload access. Cached material/mesh pointers belong to their lists and
must not be freed by callers. `ClearLists` releases payloads through original
native services. The material-list destructor itself does not clear its cache;
call the appropriate native clear operation when required by the owning API.

`ReleaseStream` frees a stream only when `FOwnStream` is true, then clears both
fields. The original `CreateFromFile` does not set this flag; its factory stream
continues under the native factory's external lifetime policy. This increment
does not invent or validate that policy. The factory's third Boolean argument
is passed as false and its implementation remains native.

## Wire behavior and limits

The reader consumes little-endian 6-byte chunk headers. A point has 12 wire
bytes, a track header 14 wire bytes / 16 ABI bytes, and a key header has a
6-byte fixed prefix plus optional single-precision fields selected by five bits.
`InitChunkData` preserves typed zero-filled allocations, dataless groups and
the unknown-tag fallback `Size - 6` only for sizes greater than 6.
`SeekChild` preserves fixed prefixes, variable strings and face counts.

Node IDs can be renumbered for the whole list when any ID is missing. Parent
names include the parent's instance suffix. The start progress callback receives
`(0, stream size)`; subsequent child notifications receive `(position, 0)`.

The original bounded-string routine has a 256-byte stack buffer and uses raw
stream reads. Fixtures cover terminated strings of length 0 through 255, not
oversized/unterminated strings or hostile files. Malformed sizes, cycles,
arithmetic overflow, unknown native callback behavior, allocation failures and
transactional rollback are not validated. No input hardening has been added.

## Editing and reproduction

Installed bodies can be edited within the existing fixed-slot linker's proven
instruction/reference shape. Class layouts, virtual slots, native boundary
signatures and imported constants/managed descriptors must remain compatible.
Changing `C3Utils3DS`, the boundary codec model, source destructors or fixture
VMTs cannot change those native implementations in the full EXE.

The demonstration changes `MatListDirty := True` to `False` in `InitDatabase`,
rebuilds complete baseline and edited EXEs, requires exactly one immediate byte
at `0054B716`, and runs 67,294 revised real-source CPU assertions. This proves
that an editable database policy reaches the EXE; it is not a proposed default.

With pinned setup and a current owned claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-support-47/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-support-47/edit_demo.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

The CPU fixtures cover all 65,536 tag values, primitive/short reads, all 32 key
flag combinations, managed caches, release dispatch, node/parent-name graphs,
synthetic nested/XDATA streams, progress and stream lifetime. Utility, payload,
file-factory and destructor implementations are explicit models. No game,
natural 3DS asset, actual native factory lifetime or rendered frame is tested.

## Provenance

This source adapts GLScene File3DS/Types3DS/Const3DS by Mike Lischke, Igor T. and
other GLScene contributors. Historical source/archive hashes and adaptation
scope are recorded in [provenance.json](../../experiments/3ds-support-47/provenance.json).
The cached 2003 snapshot is a reference, not proof of the game's exact revision.
