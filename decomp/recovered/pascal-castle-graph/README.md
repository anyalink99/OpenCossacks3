# Castle/wall object graph: batch 01

This increment installs 60 complete Pascal bodies in `recovered/project.json`:
6,881 indexed bytes plus 328 independently bounded finally/continuation bytes.
It covers the castle/wall graph serialized by `TXWallConstructor`, not the entire
saved game. Geometry, terrain, sprites, players and asset import remain native.

## API and ownership

`TXCastleCollection` owns `TXCastleItem` objects. Each castle owns its
`TXMainWallBlockCollection`; every block owns its recursive `Children` collection
and its `BlockVariations` collection. Destroying an item removes it from its
owning Delphi `TCollection`. Collection assignment grows the destination without
truncating existing trailing items. `FindRecursive` searches nested children.
Variation and ordinary block `Find` return the last exact match; castle/main-block
lookups return the first exact match. Context `FindBlock` compares names without
case. Index helpers return nil for negative or out-of-range indices.

`Castle`, `PreviousBlock`, `NextBlock`, `CurrentVariation`, wall `BaseBlock` and
context selection fields are borrowed references. Cycles through previous/next
links do not own objects and must never trigger recursive freeing. The variation
item owns its `TList`, whose entries are borrowed blocks.

`CastleContextTypes.inc` contains borrowed engine views. Never allocate, managed-
copy, or free real engine objects through these partial declarations. The owned
fixture creates isolated synthetic instances only. Native class VMTs are retained;
compiler-created VMTs, initialization and all fixture facades are never installed.
The native instance sizes, parents and managed fields are archived in the proof;
compiled methods independently establish the field offsets they access.

`WriteToStream` prunes absent players, race mismatches and missing game objects.
`ReadFromStream` clears the graph, reads castles/blocks and restores owner links.
`RestoreReferences` resolves variations and previous/next names after native
variation preparation. A preset castle is required by the original routine.
Missing block names become nil. No new validation or malformed-file handling is
inferred: the native stream code does not consistently verify short reads.

Preserved wire details include duplicate serialization of `Extra4C`, repeated
child-collection IO in `ReadMain`/`WriteMain`, the `EXT.0` wall extension and its
version guard. `Extra44` preserves the native castle-lookup cast when loading;
its common name field is used at +0C. Treat it as an opaque borrowed selection,
not an owning main-block object. Legacy behavior is preserved for matching.

## Retained native boundaries

Unaccepted item constructors/destructors/Assign methods are compiler fixture
implementations only. Compiled class references bind to the original native VMTs,
so they do not install those fixture implementations. `ReadPresets` (0074A658),
`ReadVariations` (0074AC4C), wall geometry `Rebuild` (0074B1A8), variation preparation,
player/object resolution, persistent wall-list operations and existing map IO
helpers remain explicit native calls. All static retained calls used by accepted
bodies have pinned entry evidence and zero source credit in `proof.json`.
The wall-list `Clean` virtual slot is +4C; its Count field is +0C, unlike TList.
Fixture calls across these boundaries require an explicit hook and fail when absent.

## Editing and verification

From the repository root, inside the claimed task worktree:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-01/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-01/edit_demo.py --project .local/my-castle-edit
```

The edit demo changes the initial default name from `Castle0` to `Castle2` in an
owned copy, builds the full EXE, confines the difference to `AddCastle` and runs
the revised golden fixture. Layout-preserving naming, lookup and selection policy
edits are exposed as Pascal; each edit still needs full proof/build and an owned
behavior check. Structural layout changes or a new wire format need a separate
native integration design.

The fixtures cover nested ownership, roundtrip bytes, owner and cyclic links,
missing references, search case/duplicate rules, pruning, nil/index bounds and
native layouts. Nonempty wall extensions resolve BaseBlock and preserve endpoints;
Rebuild is an explicit callback, with no native geometry executed. These are synthetic CPU/callback checks, not an engine save/load,
natural frame, rendered output or proof that the whole subsystem is complete.
