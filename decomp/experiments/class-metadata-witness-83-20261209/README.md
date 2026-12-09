# Class metadata witness, route 83 (FREE20, wave 14)

Route 83 is a versioned copy of CORE17's route 39 (`class-metadata-witness-39-20261208`, branch work/core17-39). It
adds:

- **Two rules of route 80, ported unchanged** (`rule83.py`, 13 tests):
  - the COORDINATOR equal-size stub rule (2026-12-08, extension of Q-META6-1 A);
  - the FREE20 retired-layer extension of Q-ANONI3 (approved 2026-12-09).
- **The two FREE20 camera source revisions** on the same branch, cherry-picked: XCameraTrack2-20261209 and
  OSWSceneRenderPoint2-20261209. They are the same commits as on work/free20-w80b; install them once.

## Declaration (batch a)

`XSkyDome.TXSkyDome` ($EC, parent TOSWCameraInvariantObject, RTTI unit name):

- The own field block starts at $B0: the parent InstanceSize $AC rounded up to 8 (seventh-route `block_align`;
  ancestor TOSWBaseSceneObject has method pointer fields). This was measured: an Integer at $AC gives InstanceSize
  $F0 instead of the native $EC. It is the same case as TOSWDummyCube.
- Every own field is a published property's field accessor: F + property, typed with the PropType.
- Visible is TXSkyDome's own published property at +$B0 and hides the ancestor's Visible. It is declared in full form,
  not republished.
- The static setters are installed bodies (`dep_<VA>`).
- TXColorTableInterface comes from route 39.

Full EXE checkpoint, source-edit and runtime stages are pending, as for every class witness route.
