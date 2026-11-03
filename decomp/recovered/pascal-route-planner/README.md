# Route relocation and captured helpers

This increment installs four complete Pascal bodies (1,083 indexed/full bytes):

| Native entry | Source | Bytes |
| --- | --- | ---: |
| `007DE030` | `TPlanner.RelocateObjects` | 462 |
| `007DB764` | nested `NextEnabled` | 68 |
| `007DB7A8` | nested `Advance` | 539 |
| `007E0D7C` | `TPlanner.PlanDefault` | 14 |

`RelocateObjects(Mode)` visits the borrowed object list in `WorkA`. It uses explicit
movement position when present and graphic position otherwise. NaN length skips
an object; a zero vector does not. The native cell predicate decides whether a
move is needed. Snap receives `MaskMode`; its failure falls back to the first
nearest zone under a strict distance comparison. Clipping supplies the far
endpoint even when the native clip function returns False. A successful move
updates movement position and enables the explicit-position flag.

`PlanDefault` forwards `OtherIndex`, `OtherValue` and flag6 to the retained native
planner. Flag policy and relocation policy are supported source edits, subject to
the native entry ABI and existing fixed-span linker constraints.

`NextEnabled` and `Advance` are genuine nested Pascal functions. They receive the
caller's frame on the stack, with caller cleanup. Captured slots are points
reference -4, scratch coordinates -8/-12, Self -16, mode -20 and high bound -24.
`Advance` crosses enabled points while blocked, queries clipped coordinates and
compacts the complete unmanaged16-byte point records only after reaching a clear
cell. `HelperHost` supplies this frame for compilation and CPU tests; the host
itself is **not installed or credited**. The original native smoothing caller is
pinned and retained. Do not call either helper as an ordinary global function.

The topology base has its previously proved84-byte instance layout. Context,
parent, graphic, worker, list and movement types are borrowed prefixes. They do
not describe full native allocation sizes or authorize construction, copying,
finalization or destruction of native objects. Synthetic CPU fixture allocations
have their own Pascal VMTs; those VMTs and all opt-in model facades are excluded
from the production whitelist. Point arrays use the previously verified owning
array descriptor and allocator protocol. Parent dimension conversion in the
helpers uses `floor(2*coordinate+dimension/2)`; native WorldToGrid uses
`floor(2*coordinate)+dimension div2`, which differs for odd dimensions.

The verifier freshly reproduces the entire previous batch28 proof and its
prerequisites, checks full MAP/CFG/link ownership, unchanged metadata/allocator
contracts, source mutation rejection, retained native spans and captured-frame
ABI. RouteChecks compares exhaustive enabled-point masks, starting indices and
bounded stop sequences against a separate expectation algorithm, including raw
record preservation and real managed array resizing. Relocation tests use explicit
callbacks for native geometry/list/grid/snap services and fixture movement state.
These are CPU fixtures, not natural gameplay or native lifetime tests.

Run through a current matching shared claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-29/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-29/edit_demo.py --storage C:/cossacks-deep/w
```

The edit demo uses marked, owned short storage initialized by the guarded
validation driver. In an isolated source/project copy it changes flag6 to4,
builds the full EXE, requires exactly one changed immediate byte, and runs revised
CPU expectations through the actual edited Pascal wrapper. It never launches the
game or changes installed assets/profile.

The larger task remains open: smoothing `007DB9C8` (2,996 indexed/3,013 full
bytes) and full object planning `007E0D8C` (10,044 indexed bytes) are still native.
Their unmatched research drafts earn no coverage. Natural routes, saves/replays,
native geometry errors, malformed objects and game execution remain unverified.


Current boundary update: the smoothing entry is now complete source in
[batch30](../pascal-route-smoothing/README.md). The frozen batch29 proof above
records its earlier native-boundary stage and remains unchanged. `Plan 007E0D8C`
is still native and unmatched.


Current boundary update: complete Plan007E0D8C is now installed from
[batch31](../pascal-route-planning/README.md). The earlier frozen proof and its
historical native-boundary statement above remain unchanged. Hard endpoint and
natural game/save/replay behavior still need separate validation.
