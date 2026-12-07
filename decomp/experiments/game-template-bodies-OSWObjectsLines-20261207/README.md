# Source revision: TOSWLines.BuildList in its real unit OSWObjects

No byte credit. One accepted row moves into a revision layer whose unit is the real OSWObjects (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWObjectsLines-20261207/README.md)):

| VA | Bytes | Revised layer (rows kept) | Old symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x877F38 | 1,752 | game-template-bodies-236-20261123 (its other rows kept) | GB00877F38_P11.TOSWLines.BuildList | OSWObjects.TOSWLines.BuildList |

IDR name `OSWObjects.sub_00877F38`. The builder is the XFOWRender revision's (frmDWSDebugger / OSWPersistentClasses
builder with the names changed); verify.py is that revision's with COUNT/BYTES 1/1752.

Purpose: the compile numbers BuildList's dynamic array locals nodeBuffer `.21` (array of TAffineVector) and
colorBuffer `.22` (array of TVector) as natively (records 0x877EF4/0x877F18, unit OSWObjects), so a
compiled-typeinfo-tails batch owns the records 0x877EED..0x877F37 through the body's TypeInfo patch.

Bindings (targets.json): round 236's 32 boundaries of this body, renamed for the moved declarations (the lines
classes' SetupLineStyle/RestoreLineStyle/DrawNode in OSWObjects, the node list's and node's routines in OSWMisc, the
spline's SplineXYZ in OSWSpline, the colour's AsAddress in OSWTexture, the state cache view in GB00877F38, the GL and
vector routines in GC00877F38), plus TCollection.GetCount and TObject.Free. Dry build: 1 fn / 1,752 B
full_pascal_exact (d7-frames-bounds-v3). Owner decisions used: 2026-12-07 (a) never-accessed span fillers
(TVertexRec +0C..+2F), (b) the gap local; Q-ANONE-1 / Q-ANONL-2 (unlinked sibling classes), Q-META6-1 A (member-less
type stubs). Behavior and source-edit tests: pending.
