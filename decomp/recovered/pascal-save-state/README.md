# Player state, terrain, OSW utilities and PAK increment

This increment installs 54 complete Pascal bodies: 12,040 frozen-index bytes
and 432 independently bounded outside-index bytes (12,472 full native bytes).
The complete PAK stream Read at `0089CBE0` contributes 152 outside-index bytes;
its independent owner is the original TOSWPakFileStream Read VMT slot +0C.
The empty original SetSize override is explicitly excluded from source credit.
See `../../experiments/save-replay-13/retained-native.json` for all 16 deferred
candidates. This increment does not finish the complete save/replay subsystem.

## Editable interfaces

- `C3PlayerGraph`: player payload Load/CreateObject, object/player lookup,
  runtime service access and command-list loading. Existing recursive object
  loading is reused. Reference finalization's indirect case table remains native.
- `C3MachineIO`: bounded-length text input, cached state index lookup,
  state construction and value/parser/global-state loading. `FindIndex` returns
  an integer index; it is not an owning state pointer.
- `C3DecalIO`: complete decal payload loading through retained material,
  position and reload services.
- `C3TerrainTypes`, `C3TerrainState`: 13-byte cells, 24-byte tiles, 12-byte
  dirty blocks, Single height grids, legacy/current loading, bounded cell
  access and all 56 boundary scale/position updates. ExtraA/ExtraB are grids of
  borrowed TXCliffProxy/TXWaterProxy references. Mesh/normal/material rebuilding
  remains native. The geometry's added half unit is the original Single 0.5.
- `C3OSWUtilities`: text/line I/O, real conversion, character ranges, hex and
  color conversion. Native string/path/vector/rounding services are explicit
  boundaries; fixture models do not establish their equivalence.
- `C3PakTypes`, `C3PakFiles`: table parsing, XOR, path normalization, lookup,
  listing, archive collection operations, cached/uncached stream creation,
  size, read and 32/64-bit seek. `Seek32`/`Seek64` have unique MAP names;
  the source-only TStream overload wrappers are fixture glue and earn no credit.

All installed entry points and complete compiler/native CFGs are enumerated in
`../../experiments/save-replay-13/proof.json`. Native facades, class pointer
slots, imported runtime descriptors, fixture models and draft implementations
earn no additional source credit. Several path helpers differ from the pinned
stock RTL and therefore call explicit retained native facades.

## Ownership

Production uses original native instances, VMTs, strings, dynamic-array runtime
descriptors and allocation/destruction services. The partial player, machine,
decal and terrain declarations are borrowed views: do not instantiate, clone,
copy or free native objects through them as owning Pascal classes. In particular,
the cliff/water declarations describe pointer elements, not allocatable native
objects. Runtime descriptor checks establish element sizes, managed fields,
scalar kinds and borrowed class-reference kinds; they do not assert complete
native class layouts.

Archive entry streams borrow the shared backing stream unless explicitly cached.
The original native destructors retain responsibility for cache and archive
lifetime. Do not close the backing stream from a borrowed entry stream. Fixture
stand-ins are isolated owned Delphi objects and memory streams; opt-in models
default to disabled and are not installed in the full EXE.

## PAK format and engine use

This is the OSWPak resource-container layer, separate from the save/replay file
formats. Its header is 24 bytes: four-byte `PACK`/`PACZ` magic, Int32 mode,
Int64 table offset and Int64 entry count. Each disk entry is 24 bytes: Int64
payload offset and size, Int32 name length and flags, followed by name bytes.
The in-memory entry is a 32-byte managed record with one AnsiString at offset 0.
Mode > 0 XORs table/name bytes with a 16-byte repeating key; entry flag bit 0
XORs payload bytes using the logical stream position. This recovered read path
does not establish a decompression algorithm merely from the `PACZ` spelling.

The original engine has concrete call paths:

- common file open `004C32FC` -> application FileIO `004C398C` -> collection
  `0089CE80`, before falling back to ordinary disk-file handling;
- existence query `004C39A8` -> `0089CEE4`;
- archive-list loading `004C39CC` -> `0089CDF4`;
- file listing `004C3CF8` -> `0089CF24`.

TOSWApplicationFileIO also exposes PakCollect in its native metadata. These
edges demonstrate engine integration, not proof that a particular installation
mounts an archive. No .pak files or direct PAK calls in the inspected script and
configuration text were found in the supplied local game copy. A direct public
game-script PAK API and actual archive mounting in that copy remain unconfirmed.

## Reproduction and supported changes

Run through an authenticated shared claim, using the pinned environment:

```
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-13/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-13/edit_demo.py --storage C:/cossacks-deep/w
```

The controlled edit changes only terrain Update's final flagF0 from False to
True in an owned source copy. The complete edited EXE must differ at exactly
`0077B3E3`; revised owned fixtures must pass. This demonstrates the edit/build
path without asserting a new gameplay meaning for that flag.

The unedited source passes 10,250 owned fixture checks: synthetic PACK/PACZ,
table/name XOR, cached/uncached payloads, chunk positions, seek limits, lookup
and listing, both terrain layouts, dirty flags, geometry callbacks and utilities.
Natural saves/replays, native rendering, active state-machine execution and
equivalence of retained native services are not behavior-tested here.
