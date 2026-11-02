# Topology geometry, queries and state streams

This increment installs twelve complete Pascal bodies: 4,492 full bytes,
4,471 indexed bytes and 21 outside-index bytes owned by the strict finally/CFG
proofs. The 50,000-byte ceiling is a maximum, not additional source credit.
Two previously accepted coordinate conversions are independently re-proved
without a second installation or coverage increase. The large 10,044-byte object
planner and its geometric smoother remain separate unfinished work.

`TGeometryTopology` extends the accepted path view without adding instance data.
`CanConnect` constructs two planar vectors and calls the original segment query.
`Clip` additionally returns the near/far X/Z coordinates, including the original
assignment of outputs when the query returns false. The segment callee takes
both vector inputs by value; changing these to const references breaks the exact
compiler proof. The unmanaged vector value is twelve bytes.

`GraphDistance` computes hop distance with an optional depth limit, resetting zone
cost/predecessor/visited fields. Equal indices return zero before range validation.
`RouteDistance` combines accepted hop search and visibility with original native
smoothing, including endpoint distances. It modifies zone caches and search flags.
The alternate mode restores context state on normal return; a smoothing exception
leaves that state changed, as in the original. `ClearRoutes` releases only the two
managed point arrays per zone, preserving other zone state.

`ClearPosition` and `AdjustToComponent` preserve original defects. The former
repeats an `(IY,IY)` query and reads an uninitialized Boolean at a grid corner.
The latter discards clamp results and reads an uninitialized distance on three
ring edges. CPU tests cover defined noncorner branches, bounded misses and a
defined top-edge selection. These APIs do not promise deterministic behavior for
the retained undefined branches. Fixing them is a separate behavior change.

`Save`/`Load` borrow a caller-owned stream. They transfer eleven scalar slots,
object identities, player/name slots, three grids, existing zone payloads and a
version slot. Owner and name slots are native four-byte values; the managed-name
slot requires the original stream/resolver ownership protocol. The CPU stream
explicitly supplies the owned string reference. This evidence does not establish
a portable string encoding or compatibility with natural save files.

`Load` resizes a nonowning array of zone references and loads existing objects.
It does not construct missing zones. The native caller must supply the required
live zone objects and resolver state. Seven array descriptors and both class contracts
are checked using the unchanged metadata parser, including the zone-pointer
array's four-byte elements and complete 100-byte zone class schema.

`SaveToFile` and `LoadFromFile` own the stream returned by the original file-open
boundary. Missing files skip loading. The original load wrapper establishes its
finally region before opening; if opening throws, its stream local is undefined.
Tests cover successful opening followed by read/write failures and cleanup,
without claiming that the open-failure case is safe.

Parent, context, game, player, worker and list declarations are borrowed prefixes.
They confer no right to allocate, copy, finalize or free native objects through
these views. Native VMTs, clear-slot ownership behavior and class lifetime remain
unchanged. CPU-only fixture subclasses model their own objects and nonowning
lists; they are never installed in the game. List virtual clear remains slot $48.

The module is integrated in `recovered/project.json`. Build and verify through a
fresh owned claim using the normal repository workflow:

```powershell
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/save-replay-28/verify.py
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/decomp.py mixed build
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/save-replay-28/edit_demo.py --storage OWNED_SHORT_STORAGE
```

The edit demonstration requests clipping mode from `CanConnect`, rebuilds the
complete EXE, requires exactly one changed flag byte and runs revised CPU checks
against the actual edited source. This demonstrates the source/EXE/fixture path;
native geometry, natural frames, installed assets and real saves/replays are not
executed. Full evidence is in [batch28](../../experiments/save-replay-28/README.md).

The production carrier imports only storage and path units to keep the pinned
compiler working in the validated checkout layout. Hop search is an explicit
facade bound to its already accepted entry; the CPU callback executes the same
unchanged accepted search source from a short fixture carrier. Twelve whitelist
entries are installed. Value/scalar helpers and boundary models do not receive
additional source credit or replace existing services.

WorkA identity access and WorkB name access are separate borrowed interpretations;
this view does not assert that both lists contain the same owning native class.
The combined CPU fixture layout is a model and must not be used as a native
allocation/finalization schema.
