# Terrain preparation and geometry96

Eleven complete Pascal methods / 2801 indexed bytes are installed in the mixed
project. These methods replace their original code bodies; the subsystem still
uses native objects, services, data, VMT and metadata. It is not independently
allocatable, a complete terrain renderer, or a closed GLScene subsystem.

| Native VA | Source API | Bytes |
| --- | --- | ---: |
| 0080C274 | TTerrainPreparation96.RaiseLayerFloor | 250 |
| 0080C370 | TTerrainPreparation96.MaximumHeight | 137 |
| 0080C3FC | TTerrainPreparation96.SetAllHeights | 111 |
| 0081118C | TTerrainTriangles96.PatternHeightAt | 244 |
| 00811284 | TTerrainTriangles96.NormalAt | 474 |
| 008114B8 | TTerrainTriangles96.BoundaryTriangle | 1211 |
| 00812AE0 | THeightFieldEvents96.SetFaceQuery | 49 |
| 00817DF4 | THeightFieldLinks96.SetData | 56 |
| 008186E4 | THeightFieldEvents96.SetHeightQuery | 33 |
| 0081AE94 | TBuildPreparation96.SetBounds | 22 |
| 0081AEAC | TBuildPreparation96.Prepare | 214 |

## API, data and ownership

All class declarations are borrowed views of existing native objects. Do not
Create, NewInstance, copy, finalize, destroy or free them from these declarations.
Source VMT, RTTI and exception-raising compiler boundaries are never installed or
counted as recovered bodies. A boundary marked body_installed=false in this
module's proof means it is not installed by this module; some targets are already
recovered by other modules (notably cache release from stage93).

The layer view is28 bytes with SourceOwner at8 and two lists at14/18. Height is
a Single at1C; the bound maximum at78 is a signed Integer. MaximumHeight has a
zero floor and strict comparisons. SetAllHeights sets every entry and notifies
each list once. RaiseLayerFloor takes the maximum of zero and owner bounds and
raises lower entries in both lists. List access, point setters and notifications
remain explicit native services; callers retain their lifetime obligations.

TTerrainTriangles96 is a236-byte prefix of native TXTerrain240. Cells C8, Field CC,
Width D4, Height D8 and Borders E8 are retained native references. BorderTiles200
borrows TXTerrainBorders352; grid12 borrows TXTerrainDataLite40. These sizes do not
grant allocation rights. The local vectors are12/8/16-byte unmanaged records; the
height pattern is packed13 bytes, with four signed heights and four raw byte marks.
NormalAt produces an unnormalized cross product and orients it by its Y sign.
PatternHeightAt sets x87 rounding to nearest and intentionally does not restore
the prior mode, matching native behavior. Its masked path uses the minimum of the
four signed pattern heights and adds0.5, not1.0. MinimumPattern96 is a named native
boundary. BoundaryTriangle requires a point outside the central width/height
rectangle and valid neighbor dimensions for the chosen border; output vectors
should be distinct. The original central-point path is not made safe by this view.

TBuildPreparation96 borrows native context460 and reuses stage94's exact vertex44,
quad80 and managed bucket16 types. Prepare resets counts, updates bounds/options,
grows the existing bucket array as needed and initializes Material/Count only.
The native managed row field at+4 is opaque: even though InstanceSize is460,
source allocation, finalization and whole-object copying remain forbidden.
The same two managed type slots are checked against TBuildContext94 without
extending the old metadata checker. Native owner/library/material references must
be valid. Native dynamic array helpers and original metadata remain dependencies.

The callback view has Boolean C8 and a204-byte aligned extent inside native TXHeightField420.
Face/height events are8-byte Code/Data methods at B0/B8; setters take method values
on the stack. Face Assigned preserves Delphi7's original high-word test. Height
setter invokes the actual object's virtual Changed slot A0. Protected reserved
virtual declarations specify spacing only: their prototypes are unknown, they
must never be called or overridden and their source VMT is not installed.
The face descriptor4 from stage94 is only a borrowed prefix, not a capacity proof.

SetData requires an actual native heightfield with its owning cache, not a raw
168-byte prefix buffer: ReleaseCache accesses state beyond this view. Same-data
assignment is a no-op; otherwise it releases caches, stores the pointer, and
installs two nonowning method references in the data object's38/40 slots. It does
not detach old callbacks; callers must preserve the original lifetime contract.
DataEvents72 is only a prefix of native TXTerrainData104.

## Supported edit and checks

From the repository root, through the pinned environment and a valid claim:

```
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/terrain-preparation-96/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/terrain-preparation-96/edit_demo.py
```

The demonstration edits SetAllHeights to notify listB in place of listA, rebuilds
the complete5768048-byte EXE and checks exactly one changed code byte. The baseline
is byte-identical to the pinned EXE. The mapped CPU fixture executes the actual
installed MaximumHeight and SetAllHeights bodies from both full images:64 list
combinations/height cases,128 calls per image, empty/mixed lists, negative heights,
guard bytes, stack/FS/nonvolatile registers and unchanged mapped-image contents.
Four retained native services are explicit models. This is a fixture test, not
a game/PE-entry/rendered-frame test. The other nine methods have complete byte/CFG
proof and source ABI tests but have not had native engine behavior exercised here.
Engine allocation, callbacks invoked by real frames, object destruction, x87 state
interaction with the game and OpenGL remain untested by this increment.

Deferred without credit: central Triangle0081197C (1260 bytes), CanJoin0080E26C
(2186), library setter00817DBC (56). Their source variants failed strict matching
within the attempt limit. Renderer00818920 remains native. Sphere work was not
started and its candidate claim was released at the user's request.
Next work should address the deferred methods only with new independent ABI or
compiler facts, then connect natural-frame behavior and retained native services.
