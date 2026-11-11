# Asset resource increment 88

Editable Pascal for DXT decoding, DDS CPU buffers, animation-cycle selection,
bitmap conversion, octree queries, resource fades, definition readers, particle
script bindings, shader texture application, cliff margins, material resources
and movement profiles. The installed functions are inventoried in
`../../experiments/asset-resources-88/api.json`; `project.json` installs only
their proved complete bodies. Export anchors and boundary declarations are not
installed or counted. This is an increment in a mixed executable, not a complete
asset subsystem or an independent engine.

| Unit | Installed complete bodies |
| --- | ---: |
| AnimationCatalog88 | 39 |
| BitmapAssets88 | 6 |
| CliffMeshResources88 | 1 |
| DDSBuffers88 | 9 |
| DXTC88 | 4 |
| MaterialDefinitions88 | 8 |
| MaterialResourceCache88 | 33 |
| MovementResources88 | 29 |
| OctreeGeometry88 | 25 |
| ResourceFade88 | 7 |
| ScriptResourceAPI88 | 15 |
| ShaderTextureBindings88 | 12 |
| TextureDefinitions88 | 1 |
| WaterDefinitions88 | 1 |

## Ownership and ABI

All image/object/list views borrow the native allocation. Do not construct,
copy, finalize or free a view as if it were an owning replacement. Class-reference
bindings retain native VMTs and factories: the source VMT is never installed.
The explicit factory calls inside resource methods still invoke the original
owning allocator; they do not make partial view allocation generally safe.

- DXT takes original caller-owned input/output buffers. DecodeColor565 and all
  three decoders are source. DXT1 omits the upstream transparency output; its
  native ABI and local declaration order are preserved.
- DDS image prefix is 160 bytes, file header 128, surface descriptor 124. Shared
  buffer policy/reallocation/release use source and native RTL boundaries.
  DDS stream decoding, native allocation internals and GL upload remain native.
- Animation views: Cycle56, Cycles84, Catalog20, Controller80, Actor288/Motion84.
  Managed names borrow their owning native object's lifetime. Native animation,
  audio, resource resolution and weighted selection remain boundaries.
- Octree56/node60, vertices40/data36 use native shared result scratch storage.
  Queries do not allocate a replacement tree or claim ownership of results.
  The original general triangle routine reads uninitialized interval values in
  its coplanar path: use the separate coplanar API for defined coplanar results.
  Face-only box containment and other legacy algorithm choices are preserved.
- Fade612 uses native stream/XML/render dependencies. Material definitions use
  the native **76-byte** surface; the older 80-byte fixture adapter is not used
  as its owning layout. Water collection40/definition252 use retained factories.
- Particle context80/client84/profile140, entry20, fire112/perlin260 and vector44
  retain native registry and particle managers. Fire vector getters with a
  different compiled register allocation are explicitly deferred.
- Shader binding item48, render context104 and texture224 retain GL/state and
  native image lifetimes. The render context is a `var` record, not a value
  pointer; that ABI distinction is checked without normalizing instructions.
- Cliff margin edits operate on a native 268-byte object and existing mesh;
  fields Model164 and Margins256/260/264 are checked. Copy/instance factories
  remain native, including the original vector read from the library object.
- Material resource72, item28, material132, library84, texture prefix56 and
  surface76 retain native request lists, image factories, reference counting,
  callbacks and GL handles. Clearing a shared owner always clears the file name
  and notifies, even when already unshared. Replacing an exclusive owner destroys
  its three nonnil owned stores; shared stores are detached instead. Keep these
  native ownership preconditions. Invalid material-index and registry-item results preserve the
  original undefined result; callers must supply a valid index.
- Texture definition224 reads brightness/gamma, image/DDS state, cube faces,
  alpha/filter/format/wrap/mapping and mipmap controls. A nil node disables the
  texture and returns False; a present node returns True even when a missing
  ordinary image file disables it. Cube face names update even when the file
  does not exist; only the face IO call is conditional. The full retained
  mapping default is (1,1,1,0), not a guessed zero vector.
- Material registry24 supports typed lookup, two-name resolution, checked Add,
  stream definitions, file loading, unloading and release. Name arguments to
  Find/Resolve are managed strings passed by value. Its native item class is
  TXMaterialLibraryInterfaceItem28, and Add retains the original runtime cast.
  File wrappers own and free their opened stream in finally; stream readers
  borrow the caller's stream. The underlying resource definition reader870BDC
  remains native: its TStream ABI is known but its816-vs808 register allocation
  was not reproduced. It is not a file-name API and earns no source credit.
- Movement info100, preset104 and library12 retain native factories/owning lists
  and animation lookup. These are not the camera preset views of117/120 bytes.
  Sort preserves the original selection/exchange order and the +Infinity bound;
  ReadNode sorts only inside its nonnil-node branch. Cardinal index comparisons
  against signed native counts preserve D7's widening rather than adding casts.

## Build, supported edit and observed behavior

From the repository root with its pinned environment:

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/asset-resources-88/verify.py
python decomp/experiments/asset-resources-88/edit_demo.py
```

The checked edit changes the DXT low-component mask31 to15 in `DXTC88.pas`.
The complete baseline EXE is byte-identical; the edited EXE differs at exactly
one byte. Both execute actual mapped decoder and geometry code on owned buffers,
and actual particle lookup/enum bindings on an owned raw graph. No game entry,
installed assets, Steam, function patch, IAT replacement or callback model runs.
Proof and edit reports pin the exact scope and source inputs.

The particle fixture temporarily supplies five **data** cells and restores them;
it uses caller-owned managed strings. It does not cover the immutable-string
copy path through the uninitialized native allocator. Particle creation/emission,
owning constructors/destructors, IO failures, native renderer/GL context, all
resource sharing transitions and natural game frames are not behavior-tested.
Source/ABI byte proof for those methods does not imply those scenarios passed.
Factories, runtime tables, native code boundaries and original image data remain
dependencies. No new removal of original binary data is claimed by this stage.

Additional ports and verified deferrals are recorded in the experiment's
`provenance.json` and `deferred.json`. Old accepted modules/checkers are reused
unchanged. The snapshot's GLScene authorship is retained in source headers.
