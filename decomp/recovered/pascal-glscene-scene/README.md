# GLScene: Scene, Containers, and Rendering Boundaries

Installed into the main build: **93 complete Pascal bodies / 3,939 new indexed bytes**.
All 127 candidates of the agreed stage were checked: 93 accepted, 22 rejected by the
full proof checker, and 12 excluded during source/ownership verification. Full original
GLScene is not recovered. List of installed overloads: [API.md](API.md).

Breakdown: `GLScene` 29, `VectorLists` 16, `GLTexture` 35, `GLState` 7, `GLSilhouette` 6.
The previously accepted 23 scene/coordinates bodies and 43 math bodies remain in their
own layers and are not double-counted. The earlier rejected child getter `004C9D70` is
now proved by a full historical Pascal method with a genuine list call.

## API and Types

* Scene: children/`Count`/`Index`/`HasParent`, absolute position/direction/up, local
  matrix and its borrowed address, roll/turn, notifications, scene association,
  deleting children, `BeginUpdate`, and callbacks of the nonvisual viewer.
* Containers: capacity/flush, item address, affine get/index/normalize/translate,
  vector `Add`/`AddPoint`, integer get/put, byte put, writer wrapper, and paired sort.
* Textures: color initialization, shader users/destructor, image properties,
  filtering/wrap/mode/enabled, S/T mapping, material/library helpers, and texture matrix.
* GLState: polygon mode, material colors/alpha, texture matrix reset, and front-face cache.
* Silhouette/connectivity: flush/clear/destructor, vertex reuse, indexed edges/faces.

This uses the Win32 Delphi register ABI. An affine vector is 12 bytes, a homogeneous
vector is 16, and a matrix is 64; matrices use homogeneous W and columns just like
original GLScene. Methods taking `Single`, managed strings, and method pointers retain
their original prototypes. A callback is a `Code`/`Data` pair (8 bytes), not a single
function pointer. Full source line/prototype ownership and callee/global bindings are
recorded in the proofs.

## Ownership and Native Boundaries

Historical `TGL...` classes are compiler views for the selected bodies. They are NOT
universal owning types for native `TOSW...` objects: full layout and inheritance may
differ. Do not allocate, `memcpy`-copy, destroy native objects, or alter their VMTs
through historical classes. Selected destructors/`DeleteChildren` preserve existing
native release logic and are valid only within their original ownership context; having
the source body does not permit freeing a borrowed object.

Matrices, coordinate objects, child lists, raw item buffers, materials, and shaders
belong to the engine. A borrowed pointer is valid only while its owner is alive and
capacity/structure have not changed. Indices must be in bounds; an empty allocated list
does not authorize reading element 0. The graph must be acyclic and must not be mutated
during traversal. Paired sorting requires equal lengths and matching associations. List
methods preserve native virtual slots, allocators, and caller ownership.

All native callees, OpenGL entry points, and globals remain at their original addresses.
DLL/carrier startup, most constructors, unselected helpers, and inline ASM are not
installed into the EXE and earn no source credit. Editing those helpers in a carrier
does not affect the game. Global values/pointer cells belong to the engine.
Class-reference cells are verified by self VMT, `ClassName`, `InstanceSize`, and
independent native RTTI; aliasing `TGL`→`TOSW` does not assert identity of the full
class.

## Adaptations and Proofs

Sources: GLScene 0.9.1, late-2003 / June-2004 SVN snapshots, and 1.0.0.0714. Original
notices are preserved. Separate carriers maintain compiler retention and overload
ownership; duplicate dependency files do not represent additional coverage. `{$C-}` on
the unit line removes path-dependent assertions in uninstalled helpers. Selected active
bodies contain no `Assert`; `IFOPT R+` blocks are inactive under pinned `R-`.
`Include ../GLScene.inc` is adapted to a flat carrier without altering source lines.
The sole algorithmic adaptation is `GetMappingTCoordinates`: `XHmgVector`→`YHmgVector`.
All 16 bytes of the native Y vector and all caller bytes are proved; original X was
rejected.

Every body has a complete native index interval, independent MAP/CFG bounds, source
line ownership, strict verification of every non-address byte, and explicit references.
The core checker is unchanged. The full EXE must match the pinned baseline.

## Verification and Edits

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-scene-batch-20261025/verify.py
python tools/recovery.py ledger --check
```

For edits, create your own working copy:
```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-scene
python decomp/decomp.py mixed build --project .local/my-scene --allow-changes
```

Edit an installed overload from `API.md`. This is a fixed-slot path: ABI, compiler
roots, instruction sizes/boundaries, and verified references must be preserved.
Constant/condition edits are possible only within these constraints; growing/relocating
functions, adding methods, and extending native layouts require a separate
backend/proof.

CPU fixtures run 44,820 checks: lists/sorting, parent/child hierarchy, local/world
translation, direction/up, borrowed matrix, angles, and adapted S/T coordinates.
Fixtures own historical objects and call historical helpers; this is neither a native
helper proof nor a renderer test. GLState/OpenGL, in-engine lifetime, shader execution,
context loss, script loading, and arbitrary edits were not tested. The game was not
launched. Scope stage: recovered and integrated; the full subsystem is not declared
complete or engine-verified.

The subsequent [lifecycle stage](../pascal-glscene-lifecycle/README.md) recovered all
22 earlier full-proof rejections in separate carriers. This initial 93-body whitelist
and its frozen proofs remain unchanged; the 12 selection/identity exclusions are not
reclassified as recovered.
