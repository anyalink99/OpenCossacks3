# Class metadata from compiled class witnesses, seventy-third route (TOSWDirectOpenGL)

Versioned follow-up of FREE20's [class-metadata-witness-80-20261208](../class-metadata-witness-80-20261208/README.md):
the same witness compile, gates, rules (the eightieth route's equal-size layer stub rule and fully retired revision
layer rule included), bindings, emitter and replay; chunk prefix `class_metadata_witness_73a/`, measurement variables
`CW73_*`. The route adds declarations only (no new evidence form). Generators (`.local/wave13/META20/tools73/`):
`mkw73.py` (skeleton), `lib73.py` (META19's lib70 helpers), `mkdecl73a.py` (META19's mkdecl70f, blocked until the
eightieth route), `pins73.py`. Class list: META19/NEXT.md (coordinator 2026-12-08 23:44: TOSWDirectOpenGL after the
eightieth route, on top of it).

## Declarations

* **OSWScene.TOSWDirectOpenGL** ($BC, parent TOSWImmaterialSceneObject $A8, RTTI unit; GLScene TGLDirectOpenGL):
  published UseBuildList (+$A8), OnRender (+$B0, TDirectRenderEvent, 8-aligned method pointer) and Blend (+$B8), all
  PropInfo field accessors; the setters are the installed bodies 0x4CEE2C / 0x4CEE6C (dep_<VA> boundaries).
  Ledger check (META21, coordinator 2026-12-09): both setter VAs are installed bodies in the accepted ledger at
  local main 52aa568fa, owned by other accepted layers, not by this route: 0x4CEE2C (ranges 0x4CEE2C..0x4CEE5D,
  game-template-bodies-89-20261123) and 0x4CEE6C (ranges 0x4CEE6C..0x4CEE83, game-template-bodies-87-20261123).
  So the dep_<VA> boundaries follow the XCameraTrack2 precedent: no placeholder for a VA without an installed body.
  TDirectRenderEvent is declared from its TypeInfo 0x4C7864 (Sender: TObject; var rci: TRenderContextInfo).

## Selection

Discovered on C:/Temp/integ15/inv-pack-8 with the eightieth route's revisions (XCameraTrack2, OSWSceneRenderPoint2)
materialized: 56 B, of which this route's own row is TOSWDirectOpenGL's InstanceSize (0x4C78D0, 4 B); the other 52 B
are the seventieth and eightieth routes' rows (installed with those routes, not counted twice). discover --check passed;
tests passed (LIGHT lane). Claim eb620cd8 (META20/claim-w73.json).

Full EXE checkpoint, source-edit and runtime stages are pending.
