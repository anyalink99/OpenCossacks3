# Source revision: 0x4A225C is GLScene Geometry's SetVector

No byte credit. The accepted row 0x4A225C (30 B) was installed by save-replay-15 (pascal-terrain-osw) as the
recovery-named `C3TerrainDeps.MakeHeights(X, Y, Z, W: Single; var Value: TVector4)`, written over the invented record
`TVector4 = record X, Y, Z, W: Single end`. The same 30 bytes are GLScene 0.9.1's

```pascal
procedure SetVector(var v : TVector; const x, y, z : Single; w : Single = 0);
```

of the real unit Geometry ([pascal-glscene-math/2003/Geometry.pas](../../recovered/pascal-glscene-math/2003/Geometry.pas),
interface line 454, implementation line 1495). Its neighbours 0x4A2224 PointMake, 0x4A2244 PointMake, 0x4A227C
SetVector(av, w), 0x4A229C SetVector(vSrc) and 0x4A22B4 MakePoint are already installed from that carrier
(glscene-math-2003), in the unit's source order; 0x4A225C closes the gap between the two PointMake overloads and
SetVector(av, w).

The row moves into a new layer `geometry-setvector-revision-20261208` of the same carrier: the settings and pinned
sources of geometry-more-2003-20261117 (Geometry.pas, VectorTypes.pas, GLScene.inc, GeometryCatalogProbe.dpr), nothing
added or edited. save-replay-15 keeps its other rows; its source still declares MakeHeights, which no installed row
uses any more (partial revision, as in the XClouds3 and XDMScript revisions). The layer declares the retired row in
`source_revision` (schema 1).

`verify.py` (model: [geometry-more-20261117](../geometry-more-20261117/verify.py); ownership and install as in
[game-template-bodies-XClouds3-20261207](../game-template-bodies-XClouds3-20261207/verify.py)):

* fresh compile of the pinned carrier; the body is the detailed-MAP public `Geometry.SetVector` with ordinal 5 by
  address, every MAP line number of the body lies in the declaration's source lines 1495..1504, and the interface has
  exactly one matching `overload;` declaration (line 454);
* strict body proof and fixed-slot replay against the reference image (30/30); the DRM-free release holds the same
  bytes; the compiled body equals the retired row's baseline;
* overload identity: the seven other SetVector overloads of the carrier differ from the native body (sizes 24, 17, 17,
  20, 20, 29, 23), recorded in `proof.json` `overloads`; the native address therefore identifies exactly one overload
  declaration;
* ownership: the interval overlaps only the retired row; ledger entry exactly [0x4A225C, 0x4A227A).

Purpose: field +$D0 of XClouds.TXCloudsBlock is passed by `lea eax, [Self+$D0]` to this routine (the fog colour,
later glFogfv(GL_FOG_COLOR)); with the real declaration the class witness can type it as TVector.

Freeze (first install) under a resource claim: `python tools/recovery.py run --claim <C> --maintenance -- python
<ABS>/decomp/experiments/geometry-setvector-revision-20261208/verify.py --freeze`; check: `verify.py`. Then the
source revision record (v7/v8) and views as for every source revision. Source-edit and runtime tests: pending.
