# Zone classification and distance propagation

`TComponentTopology.Classify(X0,Y0,X1,Y1)` is installed at native `007DCDF0`:
one complete body, 928 indexed/full bytes, zero outside-index bytes. It restores
regular zone seeds inside an inclusive rectangle, creates unoccupied grid seeds,
and assigns walkable cells to zones by eight-neighbor distance layers.

The original nested `TryAdjacent` at `007DCD68` is already accepted in batch19.
Its complete 135-byte body is freshly proved with this carrier and captured local
frame, but adds no coverage and is not installed a second time. Neighbor priority
is left, right, down, up, then four diagonals in the original order. A cell adopts
the first neighbor from the current distance layer. The source retains the native
first propagation pass when MaxRadius is zero, and stops after exceeding MaxRadius.

Inputs retain native preconditions: positive ZoneSize, a rectangle inside the
allocated maps, valid existing zone indices, a live Parent/context and a matching
native topology instance. No new input validation or transactional rollback is
introduced. Malformed inputs, allocation failure and exceptional partial updates
are not covered by the CPU fixtures.

`TComponentTopology` adds methods only to the existing 84-byte topology layout.
The full 100-byte owning zone and all managed arrays come from the unchanged
batch20 storage unit. Native constructors, VMTs, ownership and destruction remain
with the engine. `TGridSizeView` is a borrowed 16-byte prefix used to preserve the
independent native field read; never allocate, copy or finalize a native topology
as that view. FrameReserve locals preserve Delphi's native captured-frame offsets;
they are unused and are never read.

SetZone/SetPath call previously accepted native entries. NewZone and walkability
remain native boundaries. Their standalone CPU implementations require explicit
ComponentModels/StorageModels opt-in; their bodies, globals, fixture startup and
VMTs are not installed or counted. CPU-owned zones are explicitly freed before
releasing their arrays. The neighboring component-group finalizer, coordinate
adjustment and incremental-region update remain native.

From the repository root, under the current claim:

```text
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-24/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-24/edit_demo.py --storage <owned-short-storage>
```

The verifier reproduces the entire previous batch23 proof chain, including all
original metadata and allocator checks. The new fixture has 48,035 assertions:
independent shortest distances, predecessor chains belonging to the selected zone,
obstacles, disconnected areas, radius truncation, subrectangles, regular reseeding,
and ignored nonregular seeds. Walkability and native allocation are explicit models.

The supported source edit changes `Distance>MaxRadius` to `Distance>=MaxRadius`.
The owned-copy demonstration rebuilds the full EXE, requires exactly one changed
conditional-branch byte, and verifies revised radius expectations in CPU fixtures.
All other EXE bytes must match the baseline. This establishes an editable bound
policy through the actual build; natural save loading, gameplay and replay behavior
remain untested. This increment does not complete topology restoration as a subsystem.
