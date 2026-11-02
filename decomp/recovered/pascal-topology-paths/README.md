# Zone-gradient paths and track simplification

The production whitelist installs five complete native bodies /2,025 indexed
bytes: three public methods plus their two independently bounded nested helpers.
There are zero outside-index bytes; the full-body ceiling is 10,000 bytes.
`C3TopologyStorage` is reused unchanged, including its original managed-array
descriptors. No existing checker or metadata parser is extended.

## API and behavior

`BuildTrack(FromZone, ToZone, Points)` clears the output when there is no neighbour
edge. An existing cached path is copied record by record into the output. Otherwise
the method joins the two portal-to-center distance gradients in route order.
The nested `Step` accepts a cell only when it is inside the grid and has both the
required distance and zone ID. Priority is left, right, up, down, then the four
diagonals. If no gradient step matches, native behavior repeats the current cell;
this method does not introduce an error result or repaired grid.

`Simplify` performs one reverse pass and removes only an intermediate point whose
two successive X/Y differences are exactly equal. Unequal collinear steps remain.
It ignores Enabled/marker when deciding, preserves complete surviving records,
and is not a fixed-point simplifier: another call can remove more points.

`FilterVisible(Points, Mode, Compact)` uses the original native visibility boundary
through the inherited `TTopology.CanConnect` facade. It skips disabled points and
selects the last visible point before a failed query. Mask mode only clears
intermediate Enabled flags. Compact mode shifts complete 16-byte records and
resizes the physical array; disabled prefix/suffix points can remain. These modes
have the same active waypoint sequence in the owned test scenarios.

The low-level visibility/clipping implementation and larger route processing stay
native with zero source credit. Native world/topology lifetime, VMTs, assets and
the real geometry service remain engine-owned. Array/grid/index preconditions,
allocation failures and original exceptional behavior are retained.

## Types and ownership

`TPathTopology` adds methods to the existing 84-byte borrowed topology view and
adds no fields. It does not authorize constructing or finalizing a native topology
through a fixture class. The installed methods retain the original native VMT.
Owned CPU stand-ins explicitly free their zones before releasing their arrays.

Output `TTrackPoints` use the previously proven original array descriptor and
can be edited/allocated through that descriptor. Cached output is a record copy,
not a new reference to the cached array. Existing aliasing preconditions still
apply. Padding bytes are copied with cached/compacted records and are not assigned
when a new point is constructed in reused storage.

The 16-byte record's first two words are X/Y Singles; the third is a raw 32-bit
payload at +08 and Enabled is at +0C. The old stream view calls the third word
`Z: Single`, but this builder writes integer marker `-1` there. `TTrackBits` and
`TTrackViews` express that use without floating conversion. The latter is only a
borrowed bit view: never allocate/resize/finalize through a newly invented array
descriptor. The accepted body calls SetLength only on the original TTrackPoints.

## Verification and an editable policy

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-22/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-22/edit_demo.py --storage OWNED_SHORT_STORAGE
```

The verifier regenerates the entire unchanged batch21 proof and its batch20
prerequisite, then proves all five new complete MAP/native/CFG bodies. The existing
batch20 array/class layout parser and all eight metadata/allocator negatives run
unchanged against the new carrier. Fifteen new replay mutations check truncation,
opcodes and address bindings. No stubs, duplicate inherited methods, metadata,
model hooks or startup routines earn source credit or enter the game image.

12,395 owned CPU assertions cover paths of length 0..24 in four visibility modes,
analytic simplification cases, raw records/padding, all eight gradient directions,
ties, missing/wrong-zone gradients, joined routes, missing edges and cached copies.
Visibility is an explicit opt-in model inherited from the accepted storage module;
natural geometry/game/save/replay execution and malformed/non-finite inputs are
not verified by these fixtures.

The owned edit changes the constructed-point marker from -1 to -2 in both halves
of BuildTrack. The complete EXE must differ by exactly two expected bytes; revised
fixtures must accept that marker while cached records, coordinates, Enabled flags
and route selection retain their earlier results. This is a demonstrated source
edit, not a claim that another sentinel is compatible with natural game behavior.
