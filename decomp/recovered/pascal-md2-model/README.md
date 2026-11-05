# MD2 frame import and morph ownership

Batch52 installs23 complete Pascal bodies:2,299 full native bytes,1,439 inside
the fixed index and860 independently bounded bytes outside it. Eight complete
entries were absent from that index; the reader also owns its14-byte finally
continuation. The denominator remains2,997,258. Exact installation and fresh
proof: [project.json](../project.json), [proof](../../experiments/md2-model-52/proof.json).

`TFileMD2.LoadFromStream` reads a68-byte header, skin records, signed16-bit UV
coordinates,12-byte triangles and compressed frame vertices. It reverses each
triangle, divides UV by skin dimensions and expands each byte coordinate as
`value*scale+translation`. Sections are consumed sequentially: header offsets
are ignored. The MD2 normal-index byte and skin paths are not used for importing
normals/textures. `TMD2VectorFile.LoadFromStream` creates a morph mesh, one face
group and one target per frame, rebuilds normals and selects pose0 when present.
Target names are decimal indices (`0`, `1`, ...). The historical FrameNames list
and actor animation-name ranges are absent from the proved game code.

The reader owns a single allocation containing36-byte triangle indices,
4-byte frame pointers and12-byte decoded vertices. `m_index_list` and
`m_frame_list` borrow regions of `BufferOwner`; never free them separately.
`FreeLists` frees only BufferOwner and sets it nil. It preserves stale alias
pointers and counts, which must not be dereferenced until a successful reload.
Reload frees the old buffer first. An injected read exception leaves the new
allocation owned by the reader and releasable by its destructor; this is not a
transactional load API. Native ClassCreate zeroes fresh objects; the recovered
constructor deliberately omits the empty inherited Object.Create call.

The52-byte morph target owns its name/geometry and belongs to a32-byte target
list; the100-byte morph mesh owns that list. Target destruction removes it from
its owner. List Clear clears each child's owner before freeing children, and
ReadFromFiler repairs owners after its parent reader succeeds. MorphTo copies
nonempty vertex/normal channels and accepts pose0 on an empty list.
Constructor order follows the game: initialize the inherited mesh, then create
the target list. Primitive parent serializers come from the earlier mesh source;
native child codecs remain boundaries.

**Interpolation entry004FB88C remains native.** Its154-byte source equivalent
did not reproduce the exact register allocation in this bounded investigation.
It earns no new credit and is not installed. The explicit Lerp boundary in
C3MorphFrames raises in standalone source use; editing that boundary cannot
change the full EXE. Failed matching prototypes remain ignored locally.
Renderer, actor frame scheduling and natural model loading remain unverified.

C3MD2MeshABI and the old imported service units declare checked native layouts
and explicit owned CPU models. No source VMT, parent adapter, vector/face-group
model or stock RTL body is installed or counted. Native class references and
factories remain in the EXE. These views do not authorize allocation/copy/free
of engine objects through a replacement source VMT. Two complete stock spans
(CvtInt and the29-byte IntToStr(Integer) overload) prove the importer name ABI
without receiving source credit.

The native reader has no magic/version/count validation, uses Read rather than
ReadBuffer and has fixed stack scratch arrays (262,145 frame bytes and16,384
UV entries). Only valid bounded owned fixtures are tested. Malformed files,
short reads, negative indices, overflow and allocation failure have no safety
guarantee. Do not infer a hardened general-purpose MD2 parser from exact bytes.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/md2-model-52/verify.py
python decomp/experiments/md2-model-52/edit_demo.py
```

Use the configured core interpreter and guarded recovery workflow. The supported
demonstration changes all three UV corners from V=-T to V=Abs(T), builds complete
baseline/edited EXEs and checks exactly three FCHS-to-FABS opcode-byte changes.
All5,771 revised owned CPU assertions pass. Tests cover reader allocation/alias
layout, reload/free/read fault,24-frame decoding,12-frame mesh import, independent
normal direction, all poses, managed-name freeing, parent serialization and
owner repair/clear. Child codec and native service models remain explicit.
No game, installed asset, profile, Steam or GPU process is exercised.

The [bounded3DS frontier audit](../../experiments/md2-model-52/3ds-frontier.json)
accounts for all38 indexed utility entries, their full bodies and referenced
inline literal pools in00547A94–0054A88E. It finds no new indexed high-level
light/camera/keyframer reader there. Raw light/camera/track decoding is already
part of batch48. This is not a global completeness or index audit of the EXE.
