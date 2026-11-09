# Group contact distance: batch75

`ContactGeometry75.Distance(A,B: GroupGeometry.PGroup): Single` installs the
complete514-byte native body at `007BEB40`. It reuses the existing
`pascal-script-numeric/GroupGeometry.pas` types and four accepted232-byte corners;
these dependencies earn no new source credit and are not installed twice.

Both arguments are non-nil borrowed native group views. `TGroup` is only a
332-byte observed prefix of native `TXGroup` (432 bytes, VMT `007AF634`), not an
allocation/copy/destruction type. The formation view is76 bytes; the caller/native
owner must retain valid formation storage and group lifetime. Do not allocate,
copy, initialize or free game objects through these views. Owned raw buffers in
the test are fixtures, not constructors for native groups. Native calls may
update bounds; the API is not generally pure or thread-safe.

Distance first calls native bounds update for both receivers, then obtains four
ordered corners. If either first corner is classified as inside the other's XZ
quadrilateral (class1), it returns0; otherwise it takes the minimum of16 native
3D edge distances. This preserves the original XZ-shortcut/3D-edge distinction:
overlapping projections at different heights can return0. It preserves original
call order, Single rounding, signed modulo lowering and the3.4e38 initial minimum.
Class2 (a matching corner) does not trigger the class1 shortcut. No nil/default
behavior has been added.

The three new carrier facades raise an explicit uninstalled-boundary exception.
They are never installed or credited. Exact ABI bindings are in
[`targets.json`](../../experiments/contact-geometry-75/targets.json):
`UpdateBounds`→007B3C28, `PointClass`→0050EF78, `SegmentDistance`→004A5D98.
Existing `GroupGeometry` math facades bind to real native entries. Source-only
execution requires an appropriate bridge; main mixed-EXE linking uses the
unchanged strict linker. There is no fallback that fabricates a geometry result.

The executable fixture compiles the real borrowed types and checks all observed
offsets/widths, guards and no-write behavior for its chosen profile. It executes
fresh Pascal distance/corners through eight source-facade jumps to real scalar
native callees in an owned image. The full-EXE fixture instead calls the installed
distance and real callees directly, with no function-entry patches, result models
or clock-cell redirection. Each distance call checks stack, FS and four preserved
registers. The fixed owned formation field at offset12 is0, so bounds update takes
the existing precomputed/zero-grid branch. Active grid recomputation is excluded.

There are970 finite fixture scenarios: an11×11 displacement grid across four
cardinal headings and primary/fallback direction modes, both argument orders,
and two altitude cases. The independent planar oracle uses the analytic distance
between axis-aligned squares; comparisons allow1e-4 for Single pi/2 rounding.
This tolerance applies only to numeric expectations; complete code proofs remain
byte-exact. No nonfinite/degenerate inputs, owning lifetime, native exception
unwinding, natural simulation frames, rendered output, PE entry or installed
game/Steam/mod/profile behavior is established. Old contact-producer tests still
declare their own geometry models; this increment does not silently upgrade them.

Supported editing example: change `InsideRegionClass=1` to `-1` in an owned copy.
Both projected-overlap shortcuts become unreachable for the native classifier's
0/1/2 domain. A complete EXE changes exactly two bytes at007BEC96/007BECC1; the
altitude-overlap case changes0→5 while ordinary finite planar distances retain
their expectations. This is an explicit example edit, not a correction to baseline.

Run via the current local sealed launcher and live claim, as specified by root
NEXT_CHAT and the recovery skill:

```
python decomp/experiments/contact-geometry-75/verify.py
python decomp/experiments/contact-geometry-75/edit_demo.py --cache <certified-local-cache>
```

The first command recompiles full Pascal/MAP/CFG/SEH/HIGHLOW proofs, corrupt-input
controls and CPU fixtures. The second builds byte-exact baseline and edited full
EXEs, then executes both owned images. Binaries, launcher profiles and logs stay
local. Full exact clean-HEAD guarded validation remains mandatory for acceptance.
This delivers distance, not the entire geometry subsystem. Quarter007BF904 and
plane00510414 were deferred for strict local-stack mismatches and earn no credit.
