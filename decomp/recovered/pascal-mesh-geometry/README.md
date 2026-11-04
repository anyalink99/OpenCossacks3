# Mesh geometry increment

This increment installs **56 complete Pascal bodies /9,862 full native bytes**:
9,822 bytes in the fixed index and40 separately owned inline case-table bytes.
The original59-candidate survey was provisional. Three bodies/400 indexed bytes
remain native: Translate004F7544, captured normal helper004F7554 and list triangle
extraction004FB3F0. Unmatched prototypes stay ignored; they earn no source credit.

The API covers base/mesh constructors and destructors, primitive archive state,
cached extents, barycenter contribution, normals, indexed triangle/channel reads,
triangle scatter accumulation, tangent/binormal generation, extra UV channels,
mesh-list bounds/count/translation, morph/skin dispatch and morph-count caching,
array/lightmap state declaration and a specialized first-mesh morph draw path.
The actual general mesh renderer and native child codecs remain boundaries.
This does not close model formats, rendering, saves/replays or mesh lifetime.

## Types and ownership

The compiler/native contract checks the real8-byte persistent parent,28-byte
persistent list,36-byte base list,40-byte vector-list classes,48-byte base mesh,
96-byte mesh and44-byte mesh list. The base's managed AnsiString is at8;
vertices/normals are pointers at12/16; cached affine bounds are at24/36.
The mesh adds owner48, UV52, lightmap56, colors60, facegroups64, byte mode68,
byte options69, flags70/71, lightmap index72, owned extra-UV TList76,
primary/secondary UV indices80/84, mapping cache88 and native flag92.

Native object creation/destruction, interface slot4 and virtual dispatch retain
the original VMTs. **No source VMT is installed.** The source class declarations
are ABI views; do not allocate/copy/finalize an engine object as a source record,
or substitute a carrier class/interface for the native implementation.
Use the engine's existing owning factories. Recovered native constructors create
the original list objects, and the destructor removes the mesh from its owner.
ExtraTexCoords returns a borrowed child owned by the mesh; do not free it.
ExtractTriangles on an individual mesh returns a new caller-owned vector list.
The separate mesh-list extraction function remains native and is not exposed here.

Render-context fields are borrowed: material library76, draw-state byte96 and
ignore-materials byte258. This259-byte prefix is not a complete native context.
Morph/skin/face-group views likewise give no native allocation authority.
The external skeleton class-registration slot008F20B8 is initially nil; its
implementation, dynamic registration and natural ownership-repair path are not
recovered. The original live slot and native preparation method remain in use.

## Supported source changes

Installed methods are listed exactly in [proof.json](../../experiments/mesh-geometry-46/proof.json).
Geometry/state calculations and policy constants in those bodies are editable
within the existing fixed-layout linker's supported instruction/reference shape.
Changing layout, virtual slots or native boundary signatures is unsupported.
C3MeshNative, C3MeshGL and C3MeshDerived contain **uninstalled fixture models and
native boundary declarations**, not recovered child implementations.
The small Translate implementation and nested TranslateNewNormal model in
C3MeshGeometry are also uninstalled. Editing them cannot change the full EXE.
The latter's104-byte native body and captured parent EBP slots-4/-8/-12 stay
pinned; every recovered parent call retains that exact static-link ABI.
SortVertexData and its972-byte tangent-space parent are both fully recovered.

The native changes relative to historical GLScene include cached bounds,
archive version2 and extra UV state, affine-sized tangent channels, final
tangent/binormal normalization, draw-state guards and cached morph counts.
ExtraTexCoords preserves an unusual allocation rule: extending to index N
creates N+2 children, rather than N+1. Out-of-range/negative geometry indices,
zero-area/NaN numerical edge cases, malformed native child payloads, constructor
allocation failure and external callbacks outside the fixtures are not validated.
Native exception paths are not transactional. For example, a failed GL boundary
can leave state/buffers already changed; no rollback has been added.

## Reproduce and validate

From an owned task checkout with pinned setup and a current shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/mesh-geometry-46/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/mesh-geometry-46/edit_demo.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

The edit demo changes the default primary UV index2 to3 in the real constructor.
It rebuilds the complete baseline and edited EXEs, requires exactly one changed
immediate byte at004F8F49, then executes7,951 revised real-source CPU assertions.
The test program uses owned objects and explicit vector/filer/morph/skin/GL models.
It checks planar normals/shared indices, five face-group modes, triangle scatter,
tangent-plane expectations, bounds, primitive versions and child dispatch/faults,
UV over-allocation, owner repair and render-call/vertex-buffer traces.
There is no game, installed asset/profile, natural file or rendered-frame run.

## Source provenance

C3MeshGeometry adapts GLScene GLVectorFileObjects by Eric Grange, SG, MRQZZZ,
Mathx and other GLScene contributors, with native-binary-driven modifications.
The cached2003 and2005 snapshots are starting references, not an identification
of the game's exact upstream revision. Archive/source hashes and adaptation scope
are recorded in [provenance.json](../../experiments/mesh-geometry-46/provenance.json).
