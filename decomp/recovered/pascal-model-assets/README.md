# OBJ model geometry and actor state55

The main mixed EXE installs55 complete Pascal bodies:31 OBJ bodies /6,986 full
bytes,24 actor-state bodies /2,076 bytes. Total9,062 full /7,943 indexed bytes.
The original OBJ LoadFromStream and SaveToStream VMT entries contribute991
previously unindexed bytes; complete finally continuations contribute128 more.
No CPU service model, stub, VMT, ASM or DCU receives source credit.

## API and boundaries

`C3OBJModel.TOBJModelFile` exposes stream import/export and missing-normal
generation. `TOBJGroup` exposes polygon counts, index triples, triangle
extraction and the native polygon/strip renderer. Field layouts and the
CreateOwned/BuildList/AddToTriangles/TriangleCount slots match the game.
The extra native data-file virtual slot36 is retained; SaveToStream is slot40.
The existing C3OBJText lexer and MTL source are reused without modification.

`C3ActorState.TActor` exposes frame bounds/current frame, blend progression,
events, synchronization, options, material selection and bone transforms.
`TActorAnimation` and `TActorAnimations` expose descriptors and name/ID lookup.
The collection has its original managed resource-name string at offset24 in
addition to TCollection's own string at20. BonePosition returns a four-component
vector with W=0. The scene ancestor is an explicitly flattened220-byte ABI;
its string at164 and inherited component name are checked independently.

Scene/material/skeleton services, the already accepted NextFrameIndex and
the nested OBJ GetOrAllocateMaterial remain named native boundaries.
The material/library declarations are borrowed prefixes, not owning types:
do not construct, assign or free engine objects using those prefix declarations.
The source VMTs and service bodies in C3OBJModelABI/C3ActorStateABI are never
installed. Their implementations are explicit owned CPU fixture models.

Mesh/group buffers belong to their native owners. Full object fields and
managed strings are checked before installation; opaque scene prefix bytes
remain untouched by recovered state methods. CPU fixtures explicitly release
the polygon-count list before their model owner frees its groups; this does
not claim or change native destructor behavior. Do not use fixture allocation
models as replacements for engine ownership or service implementations.

## Reproduce and edit

Use the setup/sync/shared-claim workflow from CONTRIBUTING.md, then:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/model-assets-55/verify.py
python tools/recovery.py run --claim CLAIM -- python tools/recovery_fast.py build --cache .local/validation-cache --output .local/models55.exe
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/model-assets-55/edit_demo.py --cache .local/validation-cache
```

The original default mixed builder also supports this layer. The optional
ignored recovery-config `validation_cache` setting shares a local cache.
The edit demo uses a separately marked, locked, stable owned workspace and the
cached builder directly. It changes SetAnimations' inactive blend sentinel
from-1 to-2, verifies exactly one changed immediate byte at00551B4C in the full
EXE and runs revised CPU goldens. All other EXE bytes remain identical.
Edits must still satisfy the fixed-address builder's size/CFG/ABI constraints;
automatic growth or arbitrary native layout changes are not supported.

## Validation and remaining work

16 complete class/managed-layout contracts,10 selected virtual bindings,
283 corruption-rejection cases and1,948 owned CPU assertions are reproducible.
Fixtures cover generated polygon OBJ streams, negative-relative indices,
normals, triangulation, export/roundtrip, GL call recording, locale restoration,
frame modes/events, blend steps, collections, synchronization and bone matrices.
Frame advancement uses an injected native-service callback. These tests do
not claim natural assets, real GPU output, engine lifetime or material import.

OSM decoding, the large actor deformation/render paths, LOD/pooled models and
their XML I/O remain native. This is a usable increment, not completion of all
model formats or animation. The198-entry /40,015-indexed-byte candidate pool
is an inventory, not recovered coverage.
