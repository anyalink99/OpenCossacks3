# 3DS mesh extraction and packet ownership

Batch51 installs32 complete Pascal bodies:6,522 full native bytes,6,410 inside
the fixed index and112 independently owned table/finally bytes outside it.
The exact installation is the `3ds-mesh-51` layer in
[project.json](../project.json); [fresh proof](../../experiments/3ds-mesh-51/proof.json).
Existing source and checkers from batches47–50 remain unchanged.

`C3MeshPacket.GetMeshCount`, `GetMeshMatCount`, `GetMeshEntryChunk` and
`GetMeshByIndex` extract meshes from a borrowed `TFile3DS`/database. The240-byte
`TMesh3DS` record reuses the checked original types: vertices,8-byte faces,
UV coordinates, vertex flags, smoothing masks, material face groups, local
matrix, box-map names, texture mapping, procedural data and object flags.
`GetMaterialCount`/`GetMaterialByIndex` connect the existing material reader;
the list updates, chunk ordering/search/allocation/release and exact error
helpers are installed too. Out-of-range positive mesh indices yield an empty
record; material indices raise the original E3DSError. Negative material list
indices are not a safe API: the original helper checks only the upper bound.

`InitMeshObj` initializes a fresh result and owns its allocated fields. Do not
overwrite a live managed result with this initializer. **InitMeshObjField has
an incoming-result ABI**: EAX contains flags and EDX points to an existing
240-byte mesh. Direct assignment from this aggregate-return function can make
Delphi create a new temporary and lose the intended input. The owned fixture
uses an explicit typed procedure adapter to pass the existing result in EDX;
the complete helper and caller prefixes are independently checked. This adapter
is not installed. Use InitMeshObj for the supported fresh-allocation API.

Result strings and arrays belong to the extracted mesh; the file, database and
chunk nodes remain borrowed. `ReleaseMeshObj`/`RelMeshObjField` release the
original raw arrays and procedural buffer. Their historical policy does not
finalize material-name strings inside the raw MatArray. Existing raw chunk
payload release also leaves some managed names unfinalized. The fixture explicitly
adopts these observed stranded references outside the proved routines; it does
not repair production lifetime behavior. `ReleaseMaterial` handles its original
15 procedural map/mask buffers and omits Reflect.Map.Data; callers must not infer
an arbitrary16-buffer cleanup contract. The light, camera and five motion
release functions preserve their original pointer/string/list ownership.
ReleaseLight requires a valid initialized light. No hostile-input or allocation-
failure guarantee follows from exact recompilation.

The source-edit demonstration changes the mesh map-scale default from1 to0.5.
The full baseline EXE matches all5,768,048 original bytes. The edited EXE differs
by exactly one immediate byte at00549EF7 (128 to0) and passes all67,936 revised
owned CPU assertions. Fixed-slot bodies cannot grow or shrink. Other changes
require their own source/native and behavior proof.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/3ds-mesh-51/verify.py
python decomp/experiments/3ds-mesh-51/edit_demo.py
```

Use the configured core interpreter and guarded run/validate workflow from
CONTRIBUTING. Fixtures enumerate all65,536 tags, use a synthetic little-endian
3DS stream through the existing reader/decoder into the new extraction routines,
and observe allocation/reallocation/free through an owned memory manager.
Old reader structural callbacks remain explicit uninstalled models. No natural
game assets, rendering, game process, installed profile or Steam is exercised.
Model loading/render integration and animation extraction remain separate work.
