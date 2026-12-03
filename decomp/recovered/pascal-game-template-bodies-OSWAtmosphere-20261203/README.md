# Real unit OSWAtmosphere for one template body (source revision, no byte credit)

`OSWAtmosphere.pas` declares the unit's types in their native order: EOSWAtmosphereException (VMT 0x7FE4CC, size
0x0C), TOSWAtmosphereBlendingMode (TypeInfo 0x7FE4E4, values abmOneMinusDstColor/abmOneMinusSrcAlpha), and
TOSWCustomAtmosphere (VMT 0x7FE5BC, size 0xD8, parent TOSWBaseSceneObject) with its complete layout, and implements
one accepted body: TOSWCustomAtmosphere.SetSlices (0x7FFB50, round 100). The companion units are the XHeightField
revision's declarations, copied unchanged (owner decision V1): OSWScene (TOSWBaseSceneObject, instance size 0xA0),
OSWMisc, OSWCollection, OSWPersistentClasses, OSWVectorTypes.

Layout evidence: SetSlices itself (A0..B0), the published properties of TOSWAtmosphere (TypeInfo 0x7FE7E0, direct
field reads: Slices B0, BlendingMode B4, PlanetRadius B8, AtmosphereRadius BC, Opacity C0, LowAtmColor C4,
HighAtmColor C8, Sun CC, Own D0), the constructor 0x7FEED0 (creates the two TOSWColor objects at C4/C8, sets D4 to 1.0)
and the rendering routine 0x7FF1E2 (multiplies D4 into the vertex alpha; invented name FAlphaScale). Names follow
GLScene TGLCustomAtmosphere. The colors are the fork's TOSWColor, typed as the nearest declarable ancestor
TOSWUpdateAbleObject (owner decision B2). PVectorArray is GLScene's VectorGeometry type, declared here because the
fork's geometry unit (IDR _Unit87) has no established name. SetSlices is declared public so the build harness can
take its address (visibility does not change the code).

Anonymous TypeInfo: one number per class declaration, in declaration order: EOSWAtmosphereException `.1`,
TOSWCustomAtmosphere `.2`, the caches' type `.3` (native 0x7FE548, unit OSWAtmosphere; the compile emits it with the
same name, element Single, varType 4, unit OSWAtmosphere, measured). The named enumeration and pointer types take no
number.

Remaining boundaries: PrepareSinCosCache 0x4A665C (IDR _Unit87) as the round's `dep_<VA>` function. Eliminated
dependency: the class views `GB007FFB50.TX` (gap array) and `TC007FE480` (now the real EOSWAtmosphereException with
the stock Exception.Create). Remaining: TOSWAtmosphere (published descendant) and the FX classes are outside this
description; the unit's other routines stay in their rounds. Behavior and source-edit tests: pending.
