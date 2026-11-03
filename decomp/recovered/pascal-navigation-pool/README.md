# Map navigation-pool updates

Two complete native entries are installed as editable Pascal in the recovered EXE:
`TPool.Cleanup(Map)` at `007D816C` (2,213 indexed/full bytes), and
`TPool.Update(Map)` at `007D8A14` (2,383 indexed, 2,397 full bytes).
The additional 14 bytes belong to the registered managed-string finally handler
and epilogue. They are proved, but excluded from indexed coverage.

This increment updates the navigation grid after map terrain changes. It does
not read or write a save/replay format. Cleanup bridges diagonal labels, removes
isolated/spur labels and applies the original corridor rules. Update queries
terrain corner heights, constructs two triangle normals, resolves slope labels,
then fills remaining zero cells from four terrain material identifiers. It runs
Cleanup and the retained block-cache refresh, then marks the pool dirty.

## API and ownership

`TPool` extends the existing borrowed `C3TopologyGrid.TWorld` prefix without adding
fields. `Cells` is at native offset `0C`; its existing `Height` field at cell `1C`
holds an integer navigation label here, separately from sampled floating terrain
height. Zero is unassigned, one is reserved/protected, and values greater than one
are interpreted by the native slope/material classifiers. Dirty is at pool `64`.

Map, data, terrain, renderer, material and resolver classes are borrowed prefixes.
Never allocate/free native instances using these sizes, copy them as owning
records or finalize their managed fields. Only isolated CPU fixtures construct
synthetic instances. Materials retain engine-owned names; Update takes a local
AnsiString reference and releases it on normal completion and exceptions. No
ownership transfer occurs. Native object/class inheritance stays in the engine.

`MapClass` binds the original indirect class reference at `00738A20`. The source
`is` test therefore uses the engine's original VMT rather than a fixture class.
Renderer sampling is an eight-byte method code/data pair at `B8/BC`. Two Single
coordinates and output pointers follow the original Delphi register/stack ABI.
The 16-byte normal output and an unread scratch pointer are passed through. The
scratch is represented by a 10-byte Extended in the original 12-byte aligned
caller slot; its numerical interpretation and the natural callback implementation
are not established by this caller proof. The 24-byte terrain record is returned
through the compiler-generated result pointer. All such buffers are call-local.

Only Cleanup and Update are installed from this carrier. Map queries, sampling,
material/slope resolvers, neighbour summary, math and block-cache refresh retain
native implementations, or reuse independently accepted source where available.
`PoolModels` defaults to False. CPU tests explicitly supply `PoolHook` and enable
the existing grid models; no facade, identity or fixture VMT earns source credit.
The reserved unused Cleanup frame word remains uninitialized and emits no filler.

## Verification and supported edits

NavigationProbe is a compile-only MAP host and is never loaded. NavigationChecks
is an owned CPU executable. Run from a configured checkout under the current claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-32/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-32/edit_demo.py --storage C:/cossacks-deep/w
```

The verifier freshly reproduces the entire unchanged batch31 chain. It uses the
original graph_link/prove_body checkers without extensions: independent index/MAP
bounds, complete reachable CFG and managed finally, every non-address byte,
explicit address bindings, exact native service/data preimages, unchanged frozen
proof hashes and negative tests. No old checker or frozen report is modified.

74 owned CPU scenarios contain 34,637 assertions and 25,338 model calls. Independent
golden grids cover isolated labels, diagonal bridges, spurs, protected values,
empty/nil/wrong maps, dimensions 1..4, shallow/steep planes and material corners.
They check all eight sample coordinates/order per tile, four slope lookups,
refresh/dirty state, opt-in guards and sampler/resolver failures. The live string
reference count is checked before raising in the resolver and after unwinding.

The owned edit demo changes Cleanup's dirty flag from True to False while leaving
Update's final dirty flag True. It rebuilds the complete EXE, requires exactly one
changed EXE byte and runs revised CPU goldens. This is a reproducible supported
invalidation-policy edit, not evidence for arbitrary edits to dimensions, native
layouts or callback ownership. Baseline changes must repeat the strict proof.

Natural gameplay, rendering, the native sampler, native allocation/lifetime,
malformed grids/NaNs, and actual map/save/replay loading remain unverified. Broader
topology/movement/persistence is open. A useful next increment is the neighbouring
block-cache/collision updates and neighbour summary, so more of this path can run
from editable source rather than retained native boundaries.
