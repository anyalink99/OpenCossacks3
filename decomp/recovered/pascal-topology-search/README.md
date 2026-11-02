# Weighted graph search, hop search and center routes

Five complete bodies /2,858 indexed bytes are installed in the main project:
four public methods and the bounded center-step helper. There are zero new
outside-index bytes; the full-body ceiling is 10,000 bytes. The existing storage
and path modules, their array descriptors and native class metadata are reused
unchanged. The large native planner and its separate closures remain native.

## Methods and retained behavior

`WeightedSearch(Start, FirstTarget)` consumes the current Flag02D target set.
It uses Euclidean edge length multiplied by the destination zone's multiplier,
stores distance in Field024, predecessor in Field028 and selected state in Flag02E.
It returns the first selected target index or -1, and can stop at the first target.
Routes that it builds run from start to target and assign only point X/Y. Existing
non-target routes are retained. A target at the start is consumed by clearing its
target flag; an immediate return leaves its distance at the original sentinel.

`FindTarget(Start, Target)` replaces the target flags and calls weighted search
in first-target mode. The owned fixture checks invalid starts/targets with a
non-empty zone set. The native scalar bounds routine remains the call boundary.

`HopSearch(Start, ExpandPortals)` uses unit graph distances, Visited at zone+2F,
and the same predecessor/distance fields. Equal-hop ties prefer the predecessor
whose last edge is shorter, using the original rounded Single intermediates.
Routes run backwards from target to start; point+08 contains a zone index and
Enabled is true. With expansion enabled, non-ready edges insert the complete
portal path from the previously recovered BuildTrack into Route/Alternative.

The native Boolean result is overwritten for every zone in the final loop, so
it reflects the last zone's target/reachability state. A valid earlier route can
exist with a false return. This behavior is preserved and tested. The method
retains its start-index precondition; it is not a new validated search API.

`ToCenter(X, Y, ZoneIndex, Points)` clears the output on a zone mismatch. Otherwise
it follows decreasing cell distances in the same eight-direction priority used
by path construction, then appends the zone center. It writes only X/Y, not Enabled
or a marker. Missing gradient steps repeat the current coordinates. The helper's
third argument remains unused; its captured distance controls the comparison.

Weighted tests cover finite positive multipliers. Negative/non-finite weights,
malformed graphs/indices, allocation failures and exceptional partial updates are
not established by these fixtures. No input guards or native error behavior were
silently changed.

## Ownership and scalar views

`TSearchTopology` is a method view of the existing 84-byte topology object, adding
no fields. Native VMTs, construction/destruction and ownership stay with the engine.
The owned CPU fixture explicitly frees its zone objects before releasing arrays.

`TZoneCostView` is only a 56-byte borrowed prefix exposing the Single word at +34
of the actual 100-byte zone. Never allocate, copy or finalize a native zone as this
prefix class. The older storage declaration's Integer spelling of Field034 is a
raw layout view, not a conversion; this algorithm reads its bits as Single.
Route arrays always use the already proven original TTrackPoints descriptor.
The prior raw marker view at point+08 remains a borrowed view without a new
allocation/finalization descriptor. No fixture VMT or model initialization is
installed into the game EXE.

Scalar bounds and float-to-integer conversion are explicit CPU models guarded
by SearchModels. In the game they remain the original bound native services.

## Verification and supported edit

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-23/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-23/edit_demo.py --storage OWNED_SHORT_STORAGE
```

The verifier first regenerates the complete unchanged batch22 proof and its
batch21/batch20 prerequisites, then proves all five new full MAP/native/CFG bodies.
The old metadata parser and all eight metadata/allocator negatives run unchanged
against the new carrier, along with fifteen new replay mutations. No checker is
extended or relaxed.

13,319 owned CPU assertions compare weighted/unit distances against independent
repeated-relaxation oracles on connected/disconnected graphs of size 3..10 with
every start index. They check route edges and costs, forward/reverse orientation,
target consumption, early returns, incoming multipliers, tied predecessors, all
eight center gradients, cached flag/marker semantics and real portal insertion
through the accepted BuildTrack source. Natural game/save/replay execution and
real geometry interactions remain unverified.

The owned edit changes only the negative unreached hop-distance sentinel from -1
to -2. The complete EXE must differ by two expected literal bytes and revised
fixtures must accept that sentinel while distances, route choices and portal
insertion retain their results. This demonstrates an installed source edit;
compatibility of another sentinel with natural game callers is not asserted.
