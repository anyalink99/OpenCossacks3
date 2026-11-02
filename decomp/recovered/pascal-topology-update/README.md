# Incremental topology-region update

`TUpdateTopology.UpdateRegion(X0,Y0,X1,Y1)` at `007DE2C0` is installed as one
complete 2,237-byte body. Indexed and full bytes are equal; there are no new
outside-index bytes. The full-body cap is 10,000 bytes. The already accepted
191-byte FindCell helper is re-proved with this exact captured frame and receives
no duplicate coverage or second installation.

The update clamps the inclusive input rectangle, skips inverted rectangles,
switches the parent's context to Owner and requests a pending parent rebuild.
It marks touched zones, clears their map cells and invalid zone indices, merges
the saved zone/neighbor bounds and invokes the existing classification, graph and
distance phases. Connection and hop invalidation then use distinct dependency
rules. Connections referencing invalidated zones are removed with managed record
copy/shrink. The native code temporarily writes the neighbor-array length into
zone Count during removal; this observable side effect is preserved.

After rebuilding links and partially finalizing zones, the context word becomes
OtherValue. The expanded input rectangle seeds cleanup of matching cell chains
through the existing nested neighbor search. Finally, the saved union bounds and
component labels are recomputed and the original context is restored. Exceptions
do not run a finally restoration: earlier mutations and the switched context can
remain. The fixture deliberately verifies that native partial-state behavior.

The method adds no fields to the 84-byte topology. Zones and managed arrays reuse
the unchanged batch20 owning types. TNeighbour has 28 bytes with its sole managed
path field at +24. The existing strict metadata parser is reused unchanged to bind
the original record descriptor for CopyRecord; no replacement RTTI is installed.
The native constructor, destructor, VMTs, allocations and queue lifetime remain
engine-owned. Neighbor/map indices must satisfy the existing native preconditions;
there is no new validation, rollback or allocation-failure guarantee.

TUpdateParent is a borrowed prefix exposing Context at +54 and NeedsUpdate at +64;
TActiveContext exposes only the raw current-context word at +14. Their fixture
instances and source VMTs are uninstalled. Never allocate, copy or destroy native
objects as these prefix declarations. The CPU fixture owns its separate stand-ins
and releases zones and nested arrays explicitly.

Child phases and map setters have named bindings to already accepted native/source
entries. Standalone phase callbacks require UpdateModels and an assigned hook;
their model bodies are neither installed nor counted. The integer clamp remains
native with its complete signed register-ABI body pinned. Geometry, native parent
rebuild and natural gameplay/save/replay execution are outside these CPU tests.

The new fixture has 36,683 assertions: independent touched-zone/map invalidation,
neighbor filtering and hop invalidation, nested path values after copy/shrink,
saved/rebuilt rectangles, appended zones, dirty-parent handling, context transitions,
clipped/inverted rectangles, independent chain intersection and two callback errors.
Six replay mutations, eight original metadata negatives and three additional managed
record mutations supplement the complete unchanged batch25 verification chain.

From the repository root, under the current claim:

```text
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-26/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-26/edit_demo.py --storage <owned-short-storage>
```

The demonstrated source edit changes the secondary context assignment from
`Current:=Pointer(OtherValue)` to `Current:=Owner`. An owned project copy is rebuilt
into the complete EXE; exactly one native field-offset byte may differ. Revised
CPU expectations verify the changed context during the final bounds/component
callbacks while preserving all invalidation and chain checks. All other EXE bytes
must equal the baseline. This establishes that bounded edit path, not a completed
topology/persistence subsystem or verified natural-engine behavior.
