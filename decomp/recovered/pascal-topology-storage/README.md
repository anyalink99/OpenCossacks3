# Topology storage and graph links

The production whitelist installs 23 full Pascal bodies /5,265 native indexed
bytes: zone construction/destruction, exact binary save/load, neighbour lookup and
portal selection, grid access and resize, owner/mask settings, graph connections
and breadth-first hop tables. This is one increment within the 10,000-byte cap;
pathfinding/ray tests and native topology construction/destruction remain native.

## Binary format

The stream has no padding from the Pascal records. A path point writes three
32-bit words and one Boolean (13 wire bytes, 16 memory bytes). The old borrowed
record spells the third word `Z: Single`; this spelling does not establish its
universal meaning. The recovered path builder writes the integer marker `-1`
there. Use the explicit bit view in `pascal-topology-paths` for that payload;
the unchanged stream routines preserve all four raw bytes without conversion.
A neighbour has a target, Boolean, four grid coordinates and a point array. Hop
entries contain two signed 32-bit integers. Four counted arrays precede a version
marker and the optional Component tail. Empty-zone wire size is 79 bytes.
The +04 field is written twice; the later copy wins on load. Version0 leaves the
Component untouched and consumes no tail; every version>=1 reads it. Bounds,
Topology and mask contents are not serialized. Auxiliary scalar names/types beyond
the established offsets are provisional; do not infer their game meaning.
The weighted graph search uses zone+34 as a Single destination multiplier via
the borrowed scalar view in `pascal-topology-search`. The unchanged older
`Field034: Integer` declaration retains the raw word rather than defining its
meaning in every algorithm.

Save/Load retain TStream.Read/Write semantics rather than adding ReadBuffer or
validation. Truncation, malicious counts, allocation failure and natural game
save compatibility are not asserted by the CPU fixtures. Loading with nil/zero-mask
owner preserves the original assignment to nil; callers must manage any prior raw
mask allocation accordingly. These original behaviors were not silently repaired.

## Types and ownership

TZone is the complete 100-byte layout. Its four managed arrays at +54,+58,+5C,+60
match native InitTable schemas, including the nested array at neighbour+18.
Its raw Masks allocation uses the original native allocator and is released by
the recovered destructor. Native class VMTs, RTTI and heap services stay installed;
no fixture VMT, unit startup, hook or placeholder function enters the game EXE.

TTopology is an 84-byte native view with four matched managed-array layouts.
Native construction, destruction, parent objects, queues and geometry/pathfinding
remain engine-owned. Merely knowing its full width does not authorize allocating
an owning native object with TObject.Create or freeing its Zones through array
finalization: the array holds unmanaged class references. CPU fixtures own their
stand-ins and explicitly free their zone objects before freeing the topology.

Native facades are AllocateMasks, Parent.Changed, InRange, Walkable, CanConnect
and BuildTrack. CPU models are opt-in through StorageModels/StorageHook and fail
closed when not enabled. The 45-byte native allocation ABI is pinned separately;
it receives no compiled-stock identity or source credit.

## Supported edits and checks

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-20/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-20/edit_demo.py --storage OWNED_SHORT_STORAGE
```

The verifier recompiles actual Pascal, checks complete independent MAP/native
bounds, CFG/ABI and every non-address byte, proves RTTI structures and runs owned
CPU fixtures. Existing checkers and earlier frozen reports are unchanged. Full
matched parents and nested helpers jointly prove their static-link ABI.

793 checks cover an independent golden wire layout, nested arrays, duplicated
field and version behavior, roundtrip, minimum-cost portal selection, neighbour
deduplication, hop distances/radius, masks, parent callbacks and layout/ownership.
Geometry and detailed pathfinding are explicit models. No game, rendering, assets,
profile or natural save/replay flow is exercised.

The controlled edit changes only Save's version marker1 to2 in an owned project
copy. The full EXE must differ in one expected byte, while revised golden-wire and
roundtrip fixtures accept version2. This demonstrates an editable installed body;
it does not introduce a new game format or claim game-level compatibility.
