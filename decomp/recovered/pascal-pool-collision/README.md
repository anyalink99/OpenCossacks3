# Collision masks and navigation-pool storage

Eleven complete Pascal bodies /3,195 indexed and full native bytes are installed
in the recovered EXE. No outside-index bytes are added. CollisionProbe is a
compile-only MAP host and is never loaded; CollisionChecks is an owned CPU EXE.

| Entry | API | Indexed bytes |
| --- | --- | ---: |
| 007D715C | TCell.Create | 62 |
| 007D719C | TPool.Create(H,W) | 542 |
| 007D7640 | Clear | 137 |
| 007D76CC | ResetLabels | 66 |
| 007D7710 | Blocked(blockRow,blockColumn) | 97 |
| 007D7774 | Refresh | 72 |
| 007D77BC | SetLabel(row,column,value) | 206 |
| 007D788C | ApplyMask(mask,centerX,centerY,angle,value) | 932 |
| 007D7C30 | RefreshRect(firstRow,lastRow,firstColumn,lastColumn) | 120 |
| 007D7CA8 | GetBlocked(cellRow,cellColumn) | 36 |
| 007D7CCC | Resize(H,W) | 925 |

These are navigation occupancy/collision-mask operations, not the entire physics
system or a save/replay codec. They continue the terrain update increment in
[batch32](../pascal-navigation-pool/README.md): the retained call to 007D7774 now
reaches this installed editable Refresh implementation.

## Types and ownership

Pool storage is108 bytes. Its complete managed layout is checked against native
RTTI: Cells at0C, Paths at10, two-byte block flags at20, profiles at68. Cells are
32 bytes with the native28-byte list prefix; count is at0C, ownership flag at18,
navigation label at1C. Native factories retain their original class self-reference
slots, VMTs and full allocation sizes. No fixture VMT or compiler metadata is
installed into the engine. The original native pool destructor remains in use.

Cells are owned instances: Resize explicitly destroys old cells before allocating
new ones. Their contained engine-object references remain borrowed: TCell.Create
clears the native list ownership flag. Virtual list Clear remains a retained
service. Other collection, mask and collision classes describe native boundaries;
never allocate, copy or finalize engine objects through a synthetic ABI view.
CPU fixtures alone construct synthetic objects and explicitly model destruction.

A path record is12 bytes: two signed16-bit coordinates, integer cost, closed and
direction bytes, then padding. Block flags are Changed/Blocked bytes. A profile
is12 bytes; its only managed field is the three-dimensional integer array at8.
Array element widths, variants, nested descriptors and every pool managed offset
are matched structurally between compiler output and the original image.

Resize resets old node contents, destroys cells, creates the cell/path/block
matrices and border coordinates, invokes retained path initialization, constructs
new cells, clears storage, optionally resizes topology, then builds dyadic profile
levels. Profile limit/mode settings survive. This is a destructive operation,
without transactional rollback. Failure during an existing pool's rebuild is not
verified as safe; do not infer rollback from the constructor failure fixtures.

The supported fixture invariants use Scale=1, positive TileSize, nonnegative
sizes fitting the16-bit path coordinates, and whole tile-sized blocks. The native
default TileSize is16. Changing Scale or these layout/dimension invariants requires
additional analysis and behavior checks. Native globals provide zero block values
and the constructor options byte; editing facade initializers does not change
these retained native data values.

## Behavior and boundaries

Blocked considers labels greater than one obstructing. A nonempty cell also
obstructs unless its label is the reserved value one. SetLabel updates the profile
service before writing the label. Value one restores path cost7FFF and refreshes
the block; a value greater than one marks it blocked. Nonpositive values refresh
only a block already marked blocked. Consequently, changing1 to0 can leave a clear
cache until Refresh. This original behavior is deliberately preserved.

Clear removes cell contents/labels and resets block flags. ResetLabels preserves
contents, recalculates blocks and sets NeedsUpdate. ApplyMask preserves the original
coordinate order, rotated bounds, clipping and nearest-integer conversion. Angle
is radians. Native RoundValue uses the current x87 rounding mode; fixtures require
nearest-even. Invalid dimensions, NaNs and alternate FPU modes are not established.

PoolModels defaults to False. Retained factories, virtual collection operations,
mask reads, geometry/math, topology/profile callbacks and destructor behavior have
explicit opt-in CPU models. Only the eleven complete bodies are installed and
credited. Model facades, virtual-slot placeholders, data/VMT identities and reused
helpers earn no duplicate source credit.

## Proof and editing workflow

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-33/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-33/edit_demo.py --storage C:/cossacks-deep/w
```

The edit demo uses storage already marked as owned by the repository's guarded
short-path validation driver. It copies the project, changes ResetLabels dirty
notification from True to False, rebuilds a complete EXE, requires exactly one
changed EXE byte and runs revised CPU goldens. Resize retains its dirty flag.
This demonstrates a supported notification-policy edit; native layouts/factories
and facade data initializers are outside that edit contract.

The verifier freshly reproduces the entire unchanged batch32 chain. Original
address/CFG/SEH checkers and old frozen reports stay unchanged. A separate narrow
pool-constructor bounder admits exactly the eight-byte frame, parameter homes,
one pinned ClassCreate/AfterConstruction pair, guarded FS unlink and RET4. Its
full output still passes the original address/CFG proof. Structural array/factory
contracts, complete native preimages and negative tests cover managed storage.

72 owned CPU scenarios /5,558 assertions /10,350 model calls cover layout/defaults,
15 occupancy/label combinations, cached versus explicit refresh, profile callback
ordering, rectangles,25 zero/nonzero dimension pairs, independent profile-size
oracles, node clearing and cell replacement, non-square full/point masks at zero
and quarter-turn angles, clipping, rounding,22 factory failures and one service
failure. Model live allocations return to zero. These are explicit model lifetime
fixtures, not natural native destructor/allocation-failure tests.

Natural game/map/save/replay execution, rendering, native threaded requests and
native failure recovery remain unverified. Larger movement/physics/persistence
subsystems remain open; this increment does not claim they are complete.
