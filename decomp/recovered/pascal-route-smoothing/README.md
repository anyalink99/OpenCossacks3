# Route smoothing

This increment installs `TPlanner.Smooth` at `007DB9C8`: **3,013 complete Pascal
bytes**, including2,996 indexed bytes and17 separately owned finally bytes. The
two nested helpers (68/539 bytes) are freshly reproved aliases of batch29 source;
they are neither installed again nor counted again.

`Smooth(var Points: TTrackPoints; Mode: Integer): Boolean` walks enabled route
points, delegates visibility/clearance and contour construction to existing
geometry entries, adjusts contour endpoints at cell boundaries, removes skipped
points and inserts complete contour records. A failed contour build can still
provide a partial array: the function inserts that array and returns False.
Equal endpoint coordinates take the original direct path without clipping.

The caller owns `Points` and supplies the borrowed topology/parent context. The
local contour array is owned by the method and finalized on normal return and
exceptions. Point records are16 unmanaged bytes; the marker word, enabled byte
and padding survive complete-record moves. Ordinary element writes can affect
other references to a shared dynamic array; resizing does not make all prior
writes transactional. There is no new native object allocation or destruction.

The topology prefix is84 bytes, with parent at+0x14. Parent width/height/context
are borrowed fields at+0x04/+0x08/+0x54. Synthetic fixture classes have their own VMTs
and allocations; those VMTs and model facades are never installed. Partial native
views do not authorize allocating, copying or freeing native instances as owning
objects.

The natural method frame reserves180 bytes. Captured helper slots remain points
reference -0x04, scratch coordinates -0x08/-0x0c, Self -0x10, mode -0x14 and compaction bound
-0x18. The word at -0x24..-0x20 has no direct access or nearby escaped
address in the pinned native body. `NativeReserved024` preserves this observed
frame constraint without initializing or reading it. The strict frame contract
checks the allocation, field accesses, escaped addresses and eight helper calls
with caller cleanup. It does not relax the existing body/SEH proof.

For the far-end cell conversion, native code caches an index in eight-byte
addressing units. The readonly `TPointLane` view contains exactly two Singles;
`Next * (SizeOf(TTrackPoint) div SizeOf(TPointLane))` selects the XY head of the
owning16-byte point. This is a borrowed addressing view, not a second owning
array. The descriptor, allocation, resizing and complete-record copies remain
those of `TTrackPoints`. `Next` and `Total` describe different index/length phases.
The insertion block chooses exactly one advancement path through an early exit.

The verifier reproduces the entire unchanged batch29 chain and its prerequisites.
It uses the existing pinned batch13 Boolean-result/finally bounds analyzer, strict
MAP/CFG/address proof, unchanged metadata/allocator checks, native service spans
and targeted frame/lane rejection cases. Geometry and scalar model functions earn
no source credit. Only the complete Smooth body enters the production whitelist.

26,975 CPU assertions execute the actual method and its natural captured helpers:
enabled-point masks with valid endpoints, equal/direct segments, disabled-point
compaction, zero-to-five contour points, cell equality and both intersection
choices, partial False results, blocked-point advancement, zero direction and
candidate equality, complete marker/padding preservation, model guards and
exception cleanup. Owned observer references verify temporary-array release.
Visibility, clearance, contour, grid and intersection services are explicit
callbacks. This is not natural game/save/replay validation.

Some native hazards are deliberately retained. Missing following enabled points
can produce an invalid -1 index; callers must supply a valid enabled endpoint.
Unused Y components of clipped temporary vectors are not initialized. The owned
CPU harness masks floating exceptions and checks finite X/Z paths; malformed,
NaN, concurrency and uninitialized-Y exception behavior remain unverified.

Run with a fresh matching shared claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-30/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-30/edit_demo.py --storage C:/cossacks-deep/w
```

The edit demo uses marked owned short storage initialized by the guarded
validation driver. It changes the candidate probe step cap from1.0 to0.5 in an
isolated source/project copy, builds the complete EXE, requires exactly one
changed immediate byte and runs revised CPU expectations against the actual
changed candidate displacement. Other insertion and cleanup expectations remain
active. Carrier DLLs are parsed for code/metadata; their probe initialization is
not a game API and must not be executed through LoadLibrary.

The demonstrated edit is the step-cap policy. ABI, record-width, ownership and
larger-body changes require their own fresh verification and linker-span audit.
`Plan 007E0D8C` (10,044 indexed bytes) remains native and unmatched; this increment
does not close the planner or the save/replay subsystem.


Current boundary update: complete Plan007E0D8C is now installed from
[batch31](../pascal-route-planning/README.md). The earlier frozen proof and its
historical native-boundary statement above remain unchanged. Hard endpoint and
natural game/save/replay behavior still need separate validation.
