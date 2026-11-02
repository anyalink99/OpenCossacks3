# Connectivity labels and incremental cell-neighbor lookup

Two complete bodies, 553 indexed/full bytes and zero outside-index bytes, are
installed in the main recovered project. The full-body cap is 10,000 bytes.

`TConnectivityTopology.FinishBuild` at `007DC710` (362 bytes) resets Component
and Visited on every zone, then visits eligible roots in ascending index order.
Roots require positive Count and an unassigned component. Traversal follows the
directed Neighbours array, including entries whose Ready flag is false, in reverse
array order. Reached zero-count zones are included. Duplicates and self-edges cannot
queue a visited zone twice. Component numbers start at zero. The work queue is
cleared between roots and cleared/released after the pass. Isolated ineligible
zones retain Component=-1 and Visited=False.

`FindCell` at `007DE200` (191 bytes) is the nested helper of the still-native
incremental-region update `007DE2C0`. It searches the clipped eight-neighbor region
for an exact signed ZoneIndex/PathIndex pair. The center cell is excluded. The first
match in ascending X, then ascending Y order wins. Failure preserves both outputs.
`FindNeighbourCell` is a CPU-only host for exercising this helper with the same
captured Self offset; that wrapper is not installed or counted. The native parent
continues to call the installed helper using its unchanged frame and argument ABI.
The complete native host is pinned as context evidence, without source credit.

The topology view adds no fields to the existing 84-byte object. Zones and all
managed arrays use the unchanged, fully owning batch20 types. Existing native
construction, VMTs and object lifetime remain with the engine. Neighbor indices
and allocated map bounds must be valid; native preconditions are retained.
Malformed graphs, out-of-memory failures and exceptional partial updates are not
covered by these fixtures. No new defensive checks or rollback are introduced.

`TQueue` is only a borrowed 12-byte prefix exposing Count at +08 and the native
capacity method at VMT+40. The actual native integer list is 40 bytes, with a
36-byte parent. Never allocate, copy or destroy a native queue as this prefix.
The fixture allocates its own subclass with independent array storage, verifies
the capacity override slot and tests both clear-with-release and clear-with-retention
models. Clear/Add/Get and native allocation remain named native services; all
prefix/model bodies, CPU subclass VMTs and startup are uninstalled and uncredited.
The historical GLScene source has a different virtual layout and is not substituted.

Verification preserves the entire batch24 proof chain and its unchanged metadata
and allocator tests. The new carrier has 42,947 CPU assertions, six replay-negative
tests, eight original metadata negatives and four new native-ABI/context negatives.
Graph expectations use independent transitive closure; grid expectations scan the
whole owned grid and filter the neighbor region. Allocation and queue services
remain explicit CPU models. There is no natural game/save/replay execution claim.

From the repository root, under the current claim:

```text
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-25/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-25/edit_demo.py --storage <owned-short-storage>
```

The supported edit changes root eligibility from `Count>0` to `Count>=0` inside
FinishBuild. The owned-copy demonstration rebuilds the full EXE, requires exactly
one changed conditional-branch byte and verifies the revised component policy
against independent reachability. All other EXE bytes must match the baseline.
This is a usable labeling/helper increment; the larger incremental update and
route-planning parents remain native, and topology restoration is not complete.
