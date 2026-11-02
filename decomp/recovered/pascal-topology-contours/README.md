# Routes through cached cell chains

`TContourTopology.BuildContourRoute(Points,SX,SY,EX,EY)` and its five nested
helpers are installed as six complete bodies /4,402 indexed and full bytes.
There are zero outside-index bytes; the full-body cap is 10,000 bytes. Names
describe the recovered API; the original geometry predicate remains a native
boundary, so these CPU tests do not establish its natural game interpretation.

The method clears the output, checks finite world bounds and converts endpoints
using `Floor(Value*2)+Dimension div2`. It looks for cached cell-chain entries near
the endpoints. Missing entries can allocate a new CurrentZone label and trace a
chain through the original context predicate. Cached chain indices then guide
forward/reverse traversal, including wraparound. A second direction is tried when
the first fails or exceeds the direct index difference. Direction changes produce
intermediate cell centers; exact endpoint records are retained, including native
duplicates. A false result can still return the two endpoint records.

AppendPoint uses the original owning TTrackPoints descriptor. Each new record
receives X/Y, raw marker bits -1 at +08 and Enabled=True at +0C. The raw marker
is accessed through the already accepted borrowed TTrackViews type, never through
Integer-to-Single conversion. Old array records survive append. No replacement
allocation/finalization descriptor or raw-view ownership is introduced.

HasExit tests the clipped intersection of two adjacent neighborhoods. CachedPoint
can adopt the root's label even when its distance is negative, then selects the
first matching neighbor in ascending XY order. WalkSegment prefers continuation
of the previous direction, otherwise the last matching XY candidate, and retains
the original endpoint-pair fallback on failure or return to the start.

Trace preserves several important behaviors: an already cached root succeeds
without walking; a boundary stop can succeed with a retained root; an interior
stop rolls back by distance. Rollback intentionally ignores chain labels and
updates its search center after each match. An adjacent foreign entry with the
same distance can therefore change which prefix remains. This is tested and not
silently repaired. Invalid Trace root coordinates produce a false result with
unspecified output coordinates, matching the original uninitialized-output path.

Native preconditions remain: a live matching parent/context, coherent map sizes,
valid converted endpoint indices and consistent cached chain data. The inclusive
world checks alone do not guarantee valid converted indices at every edge or odd
dimension. Those unsafe edge cases, malformed cache cycles, nonfinite values and
allocation failures are not promised by the fixtures. No new input guards or
transactional rollback are added.

The topology view adds no fields to the existing 84-byte object. TContourParent
is only an 88-byte borrowed prefix exposing Width/Height and Context at +54;
never allocate, copy or destroy native objects through that prefix. The complete
12-byte vector is an unmanaged value. The prior 107-byte CellToWorld body is
re-proved with its equivalent record-return ABI without duplicate coverage.
Native VMTs, object lifetime, geometry and scalar services remain installed.

For independent CPU access, C3ContourFixtures supplies an uninstalled host of the
same shared `ContourHelpers.inc`. Every host helper is separately re-proved as
identical native code with the same captured frame. These five aliases add no
coverage and are not installed. The test host owns its fixture objects/arrays;
the original context/mode predicate is modeled by an explicit opt-in boolean grid.
Scalar fixtures cover finite ordered integer bounds, normalized float bounds and
zero/positive vector distance; they do not execute native game geometry.

The verifier reproduces the complete unchanged batch26 chain, original metadata
and allocator checks. New evidence includes 227,577 CPU assertions, 36 replay
mutations across production/helper/coordinate bodies, eight unchanged metadata
negatives and four native-service mutations. Oracles use exhaustive nine-cell
grids, independent cache search, arithmetic cycle distance and direction-change
compression, plus explicit fresh-trace and rollback cases.

From the repository root, under the current claim:

```text
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-27/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-27/edit_demo.py --storage <owned-short-storage>
```

The demonstrated edit changes `Marker:=-1` to `Marker:=-2` in the shared helper
source. An owned project copy is rebuilt into the full EXE; exactly one immediate
byte may change. Revised CPU fixtures require raw marker -2 while preserving all
coordinates, enabled flags, cache updates and route/rollback behavior. All other
EXE bytes must match the baseline. Downstream marker interpretation and natural
game/save/replay execution remain unverified; this increment does not complete
the topology or persistence subsystem.
