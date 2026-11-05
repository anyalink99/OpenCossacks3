# LWO graph/mesh import and OBJ/MTL lexical front end

This installed increment contains108 complete Pascal bodies:11,666 native bytes,
9,920 indexed bytes and1,746 independently owned outside-index bytes. The fixed
2,997,258-byte denominator is unchanged. Existing code/checkers/reports are unchanged.

`C3LWObjects` reads LWO2 FORM/layer/point/polygon/tag/surface/clip/UV chunks,
owns the chunk graph and managed polygon/point arrays, resolves tags/material names
and calculates polygon and smoothing normals. A `TLWObjectFile` owns its root list;
an owning `TLWChunkList` frees its children. Parent/owner/root links and pointers
returned by parameter lookup are borrowed. They expire when their graph is cleared
or freed. Dynamic-array elements must follow their declared managed Delphi types.

`C3LWOImport.TLWOVectorFile` transfers layers, points, UV maps and2/3/4-corner
polygons into native meshes. Per-corner UV indices reproduce the game's correction
to the historical GLScene source. Mesh/face-group lists own their created children.
Its `AddSurf` material/texture operation remains native. The source implementation
of that boundary accepts only an explicitly supplied CPU fixture callback.

`C3OBJText.TOBJVectorFile.ReadLine` implements buffered OBJ text reading, tab and
line-ending handling, EOF and line-number errors. The native OBJ graph loader,
missing-normal generation, exporter and renderer remain native.
`TMTLFile.Prepare`, `MaterialStringProperty` and `MaterialVectorProperty` expose
material-line normalization, bounded material-property lookup and vector/default
extraction. `Prepare` uppercases lines and replaces the first tab. Vector lookup receives an
explicit default vector when the property is absent.

Only the manifest's named108 bodies are installed. Other reference helpers,
compiler initialization, models, source VMTs and metadata earn no credit.
`C3ModelMeshABI` supplies complete borrowed48/96/44-byte native views and explicit
owned CPU allocation/vector/face-group models. The40-byte index-capacity adapter
is a CPU-only subclass; it never replaces a native class or grants ownership of
engine allocations. Endian conversion, FPATAN, file factories/VFS existence lookup, numeric conversion,
material services and other listed boundaries remain native in the full EXE.
The explicit CPU models reproduce only the scenarios stated in the proof.

Reproduce from a configured task checkout, following sync/claim/run in CONTRIBUTING:

```powershell
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/model-formats-53/verify.py
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/model-formats-53/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

The strict proof covers MAP ownership, complete CFG/SEH, relocation-aware equality,
23 class/managed-layout contracts,74 selected native virtual bindings and504
negative cases. The4,506 CPU checks cover64 synthetic LWO2 graphs and full mesh
imports, ownership, normals, corrected per-corner UVs, MTL lookup/defaults and OBJ
buffer-boundary/error behavior. The edit demonstration builds the complete baseline
EXE, edits LWO `ToDosPath` to preserve forward slashes, changes one immediate byte
in the complete edited EXE and runs revised fixtures. The existing builder rejects
changing MTL's protected read-only option pool; that limitation is preserved.

This is an editable installed increment, not completion of both file formats or a
malformed-input safety claim. No natural asset, engine lifetime, allocation-failure,
GPU/rendered-output or texture loading scenario is claimed. Source edits must retain
the native layouts/ABIs and satisfy the fixed-slot builder's constraints.

Evidence: [proof](../../experiments/model-formats-53/proof.json),
[source edit](../../experiments/model-formats-53/edit-demo.json),
[historical source provenance](../../experiments/model-formats-53/provenance.json).
