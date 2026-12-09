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

## Selection

Discover on inv-pack-8, with route 39 and its route 38 below on the same branch, gives 32 B:

- route 39's 24 B;
- TXCameraTrackList (0x5978B0, 4 B), which belongs to route 80's claim b890406e. It appears here through the shared
  XCameraTrack2 revision and drops out once route 80 is installed;
- **4 B new**: the InstanceSize of TXSkyDome (0x58BE14), claim 4590c535.

Tests: 277/277 (route 39's tests plus the 13 ported rule tests). `--check` passed. Both ran in the light lane.

Full EXE checkpoint, source-edit and runtime stages are pending, as for every class witness route.
