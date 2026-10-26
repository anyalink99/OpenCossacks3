# GLScene data objects — batch 01

27 October 2026. The first authorized batch audits exactly **50 native entries**:
**38 complete Pascal bodies / 1,968 indexed bytes** are installed in project.json.
The other 12 entries remain rejected, with reasons in the full proof report.
Batch 02 requires the user's confirmation.

See [installed API](API.md) and [proofs and reproduction](../../experiments/glscene-data-01/README.md).
This is an integrated increment with owned CPU fixtures, not completion of GLScene
or a native renderer/game-lifetime validation.

## Editable source and native boundaries

The five small carrier DPRs reuse the existing pinned pascal-glscene-scene sources
through explicit project-local unit/include/resource paths. Source files and
resources are not copied into another library tree. Each layer pins all inputs.

`common/PersistentClasses.pas` is the notice-preserving 2003 historical unit with
11 dynamic declarations changed to virtual, in original declaration order.
Method bodies and source line counts are unchanged. Native TPersistentObject has
16 ordinary slots; TBaseList.SetCapacity is at +64, versus +28 in the unmodified
historical compiler view. The fresh proof checks the named native class, complete
instance width and exact native/compiled slot for each installed virtual body.
This change applies only to the new carriers; earlier accepted sources stay frozen.

`common/NativeDataLists.pas` supplies small native TMatrixList/TPtrList views and
three recovered methods. Constructor/SetCapacity patterns derive from GLScene's
VectorLists (MPL-1.1 notices in the reused original). Both views have a checked
40-byte instance size and a pointer at +36. TPtrList uses 4-byte items and growth
16; TMatrixList's original engine constructor remains native. The original native
VMT, allocator and object lifetime remain authoritative. Do not allocate native
engine objects by invoking a compiler-view class constructor.

TPersistentObjectList is still a partial historical layout: compiled size 24,
native size 28. Its full native allocation/copy/destruction is not supported by
this view. CPU reference-list fixtures allocate only the complete compiler class.

Coordinates, nodes, splines and typed lists retain native callers and helpers.
Streaming callbacks are proved in full only as identities; callback bodies,
Boolean lookup data, retained class exports, runtime helpers and unused source
receive no recovery credit and are not installed as extra code.

## Build, verify and edit

From the repository root, after setup/sync and your own claim:

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-data-01/verify.py
python tools/recovery.py ledger --check
```

For edits create an owned project copy:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-data01
python decomp/decomp.py mixed build --project .local/my-data01 --allow-changes
```

The tested edit is TPtrList.GrowthDelta 16 -> 32. The reproducible edit_demo.py
builds the entire edited EXE, requires exactly one changed byte inside 004AAB54,
and tests the edited constructor default on owned compiler objects. The full EXE
is checked bytewise and is not executed by this test.

Only fixed-slot edits preserving ABI, instruction layout and proved dependencies
are supported. Changing a shared canonical Pascal file affects its other layers;
do not change earlier frozen input pins to suppress a refusal. Growing bodies,
new dependencies, native allocations through borrowed views, native streaming
compatibility, OOM/unwind lifetime, rendered frames and arbitrary engine edits
need separate proofs and tests.

Fixtures cover coordinate initialization/setters, node creation/update, linear
spline interpolation, integer/single/vector/byte/quaternion containers, explicit
reference ownership, Boolean streams and native view widths/buffer aliases.
These execute historical helper implementations, not engine helper bodies.
