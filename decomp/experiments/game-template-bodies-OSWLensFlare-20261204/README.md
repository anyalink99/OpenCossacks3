# Source revision: TOSWLensFlare.SetResolution in its real unit OSWLensFlare

No byte credit. The accepted row 0x582090 (round 131, 267 B, `GB00582090.TX.SetResolution`) moves into one revision
layer whose unit is the real OSWLensFlare (the OSW fork of GLScene's GLLensFlare) with the flare element types,
TOSWFlareGradient and TOSWLensFlare (see [the unit README](../../recovered/pascal-game-template-bodies-OSWLensFlare-20261204/README.md)).
The builder is round 315's (as in the XMapGenerator, XGlobalMap, OSWOctree and OSWAtmosphere revisions) with the names
changed; verify.py is the OSWAtmosphere revision's verifier with COUNT/BYTES 1/267. Dry build (2026-12-04): 1 function,
267 B proved; the compiled image has `.3` and `.4` (dynamic arrays of Single, unit OSWLensFlare) as in the game.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x57F220, GLScene's
`FSin20Res, FCos20Res: array of Single`) and `.4` (0x57F248, `FSinRes, FCosRes`) with the native names and unit; the
body's four SetLength calls reference them. A compiled-typeinfo-tails batch then owns them. Round 131 compiled the
fields under the GB unit with a gap-array view, so its anonymous numbers differed.

The body is GLScene's TGLLensFlare.SetResolution unchanged (`if FResolution<>aValue then ...`), with StructureChanged
the virtual slot 40 (VMT+0xA0) of TOSWBaseSceneObject.

Bindings: PrepareSinCosCache 0x4A665C is the round's dep_<VA> boundary (targets.json); StructureChanged is called
through the VMT (no relocation).

Owner decisions used: V1 (OSWCollection, OSWPersistentClasses and OSWVectorTypes copied unchanged from the
OSWAtmosphere revision; OSWMisc and OSWScene copied and extended only by virtual slot placeholders), V2 (virtual slot
placeholders: TOSWCadenceAbleComponent slot 12 dep_00890850, TOSWUpdateAbleComponent slot 13 dep_00890854,
TOSWBaseSceneObject slots 14..40 dep_<VA> named after the class's native slot bodies), B2 (classes of undeclared units
typed with their nearest declarable ancestor), V5 (layout-only fields: none of the gradients' or the saved-state fields
is accessed by this body; each is evidenced by the native code named in the unit README), the invented names of
fields without TypeInfo (the fork's additions 0x104..0x126). Behavior and source-edit tests: pending.
