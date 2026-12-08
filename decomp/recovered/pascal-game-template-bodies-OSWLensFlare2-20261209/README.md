# Real unit OSWLensFlare for one template body (source revision v2, no byte credit)

v2 (CLS21, wave 14): TOSWLensFlare's published section (TypeInfo 0x57F3A8, 24 properties) with the writers as
boundaries of installed bodies (dep_<VA>) and SetResolution itself; the companion OSWScene with FREE20's
OSWSceneRenderPoint2 additions (TOSWBaseSceneObject public properties, Hint, TOSWImmaterialSceneObject's published
section) and the type stub TOSWRenderPoint (owner decision Q-META6-1 A) for PreRenderPoint. Everything else as v1.

`OSWLensFlare.pas` declares the unit's types in their native order: TFlareElement (TypeInfo 0x57F0BC, GLScene's
values) and TFlareElements, TOSWFlareGradient (VMT 0x57F180, size 0x20, parent TOSWUpdateAbleObject; published
FromColor 0x18, ToColor 0x1C) and TOSWLensFlare (VMT 0x57F2BC, size 0x128, parent TOSWBaseSceneObject) with its
complete layout, and implements one accepted body: TOSWLensFlare.SetResolution (0x582090, round 131). The companion
units are the OSWAtmosphere revision's declarations: OSWCollection, OSWPersistentClasses, OSWVectorTypes copied
unchanged (owner decision V1); OSWMisc and OSWScene copied and extended only by virtual slot placeholders (owner
decision V2): TOSWCadenceAbleComponent slot 12 (0x890850, GLScene DoProgress), TOSWUpdateAbleComponent slot 13
(0x890854, GLScene NotifyChange) and TOSWBaseSceneObject slots 14..40 (VMT 0x4C659C, +0x38..+0xA0), each named
`dep_<VA>` after the body in the declaring class's native VMT. SetResolution calls slot 40 (0x4CB85C, GLScene's
StructureChanged, which the fork made virtual).

Layout evidence (TOSWLensFlare): GLScene TGLLensFlare's fields A0..100 in the same order; the published properties of
TOSWLensFlare (TypeInfo 0x57F3A8) read Size A0, Seed AC, Squeeze B0, NumStreaks B4, StreakWidth B8, StreakAngle BC,
NumSecs C0, Resolution C4, AutoZTest C8, Elements C9, FlareIsNotOccluded E0, Glow/Ring/Streaks/Rays/Secondaries
gradients E8..F8, Dynamic FC, PreRenderPoint 100 directly; the InitTable (0x57F36C) lists the four tables at CC..D8;
the constructor 0x580334 sets GLScene's defaults (50, 1465, 1.0, 4, 2.0, 8, True, True, True; SetResolution(64));
BuildList/DoProgress (0x5811F0, 0x58177C) use FDeltaTime A4, FCurrSize A8, FTexRays DC, FOcclusionQuery E4. The fork's
additions (invented names, they do not reach the image):
- 104 FFlareInViewPort (Boolean): GLScene BuildList's local flareInViewPort as a field (set at 0x581352/0x58135B,
  tested at 0x581369, 0x5817A4, 0x5817CF, 0x58185E);
- 108 FSavedLineWidth (Single), 10C FSavedColor (TVector), 11C FSavedDepthFunc, 11D/11E FSavedBlendSrc/Dst, 11F..126
  eight Boolean state flags (lighting, depth test, fog, line smooth, color material, cull face, depth write mask,
  blend): saved by SetupRenderingOptions 0x580A44 from the context's state cache (+0x134 line width, glGetFloatv
  GL_CURRENT_COLOR, +0x115 depth function, +0x131/+0x133 blend factors, state bits of +0x8C/+0x8D, +0x114 depth
  mask) and restored by RestoreRenderingOptions 0x580B7C through the cache's setters (0x88FBC0, glColor4fv, 0x88FB14,
  0x88FB78, 0x88F0E0 by state index 8/5/7/9/3/4/2, 0x88FAF8). GLScene saves this state with glPushAttrib instead.

The depth/blend function enumerations belong to the fork's state-cache unit (IDR _Unit104, no established name and
no TypeInfo in the game); they are declared here with GLScene's names and order (GLState TDepthFunction,
TBlendFunction), evidenced by the cache's GL constant table 0x8FB18C (cfNever 0x200, cfAlways 0x207, cfLess 0x201,
...) and the setup call SetBlendFunc(bfSrcAlpha = 6, bfOne = 1). Classes of units not declared here are typed with
their nearest declarable ancestor (owner decision B2): TOSWColor -> TOSWUpdateAbleObject, the texture and occlusion
query handles -> TObject, TOSWRenderPoint -> TOSWBaseSceneObject. SetResolution is declared public so the build
harness can take its address (visibility does not change the code).

Anonymous TypeInfo: one number per class declaration, in declaration order: TOSWFlareGradient `.1`, TOSWLensFlare
`.2`, the 20-step tables' type `.3` (native 0x57F220) and the per-step tables' type `.4` (native 0x57F248), both
`array of Single`, varType 4, unit OSWLensFlare (measured in the compiled image). The enumerations and the set take no
number.

Remaining boundaries: PrepareSinCosCache 0x4A665C (IDR _Unit87) as the round's `dep_<VA>` function. Eliminated
dependency: the gap-array view `GB00582090.TX` with 41 abstract virtual slots. The class's other routines stay in their
rounds (and RenderRing/gradient constructor in the GLScene carriers fast-lens-137/library-frame); TOSWTextureLensFlare
is outside this description. Behavior and source-edit tests: pending.
