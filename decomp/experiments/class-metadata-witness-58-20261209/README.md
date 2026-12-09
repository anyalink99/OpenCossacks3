# Class metadata from compiled class witnesses, fifty-eighth route (texture lens flare)

Versioned follow-up of CLS22's [class-metadata-witness-57-20261209](../class-metadata-witness-57-20261209/README.md):
the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_58a/`,
measurement variables `CW58_*`. Generators (`.local/wave13/CLS22/tools/`): `mkw58.py` (skeleton, copy of route 57),
`mkdecl58.py` (the declaration below), `pins58.py`; `d58.sh` runs discover (HEAVY), pins, `--check` and tests (LIGHT).
One rule (COORDINATOR 2026-12-09, Q-CLS22-58 (b)): a field name that the placeholder heuristic matches
is not a placeholder when it equals exactly 'F' + the name of a native published property of the same class whose
PropInfo GetProc is a field accessor at exactly that field's offset (the declaration says `property P ... read FP`, the
compiled and the native own PropInfo named P read the same field offset; discover.property_field_candidates,
evidence.property_field_names). Tests ("58:", fifteen): the premise, positive bind, and the refusals: a name that differs
by case or by one character, a property reading another offset, a hex-looking name without such a property, a property
read by a method, a property of another class, a read clause naming another field, other placeholder names.

## Declaration

OSWLensFlare.TOSWTextureLensFlare (VMT 0x57F79C, parent TOSWBaseSceneObject, InstanceSize 0x190; TypeInfo 0x57F868,
unit OSWLensFlare, 62 properties of which 60 own PropInfos, no InitTable), GLScene's TGLTextureLensFlare in the OSW
fork, in `declarations/OSWLensFlare.pas`:
* published fields read by PropInfo field accessors: InterpTime A0, Size A4, NumSecs AC, AutoZTest B0, the eleven
  textures C0..E8 (ImgSecondaries, ImgSec0..5, ImgRays, ImgRing, ImgGlow, ImgGlowSec), Seed F0 and the 38 Singles
  F4..188 (GlowScaleX .. Sec5MulY), in the native PropInfo order, with the native defaults (Size 50, NumSecs 8,
  AutoZTest True);
* fields evidenced by installed code of the class (names descriptive, as the sibling TOSWLensFlare of the same unit):
  FCurrSize A8 (Single; Create 0x5822A4, SetSize 0x582553), FDeltaTime B8 (Double, 8-aligned; BuildList 0x583538
  qword load; the progress override 0x5838CC copies the 8-byte delta time), FOcclusionQuery EC
  (TOSWOcclusionQueryHandle, created through the class reference cell 0x4BF448 by 0x582914; Destroy 0x583A9C),
  FFlareIsNotOccluded 18C and FFlareInViewPort 18D (Booleans; BuildList 0x58351E / 0x5834F2);
* the fifteen published static writers as dep_<VA> boundaries of installed bodies (SetSize, SetSeed, SetNumSecs,
  SetAutoZTest: save-replay-37; SetImgGlow .. SetImgSec5: game-template-bodies-22);
* the republished inherited ObjectsSorting, Position, Visible, OnProgress, Behaviours, Effects.

Lab check (scratch dcc32 compile of the declared units): InstanceSize 0x190, unit name, property count 62 and all 60
own PropInfos (name, type, accessors, stored, index, default, name index) equal the native.

## Selection

New row of the declared TOSWTextureLensFlare (4 B): its InstanceSize 0x57F774. The rest of the selection (136 B) is
route 57's and routes 54/70/80's, which are installed first; the route is rediscovered on the installed state
(inv-pack-8: 140 B in all; pins 975, `--check` and tests 235/235 passed).

## Audit items (after 100%)

* The fifty-eighth route's property-named field rule (FImgSec0..FImgSec5 of TOSWTextureLensFlare for the published
  ImgSec0..ImgSec5).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
