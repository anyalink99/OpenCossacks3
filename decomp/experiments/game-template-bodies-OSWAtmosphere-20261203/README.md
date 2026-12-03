# Source revision: TOSWCustomAtmosphere.SetSlices in its real unit OSWAtmosphere

No byte credit. The accepted row 0x7FFB50 (round 100, 200 B, `GB007FFB50.TX.SetSlices`) moves into one revision layer
whose unit is the real OSWAtmosphere (the OSW fork of GLScene's GLAtmosphere) with EOSWAtmosphereException, the
blending mode and TOSWCustomAtmosphere (see [the unit README](../../recovered/pascal-game-template-bodies-OSWAtmosphere-20261203/README.md)).
The builder is round 315's (as in the XMapGenerator, XGlobalMap and OSWOctree revisions) with the names changed;
verify.py is the XGlobalMap revision's verifier with COUNT/BYTES 1/200.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x7FE548: the type of the
sine/cosine caches, `array of Single`) with the native name and unit; the body's two SetLength calls reference it. A
compiled-typeinfo-tails batch then owns it. Round 100 compiled the field type under the GB unit with another number.

Bindings: PrepareSinCosCache 0x4A665C is the round's dep_<VA> boundary (targets.json); the exception class binds as a
class reference by its real name and shape (EOSWAtmosphereException, size 0x0C, parent Exception), Exception.Create
by its stock name, the message literal by the builder's literal binding.

Owner decisions used: V1 (OSWScene, OSWMisc, OSWCollection, OSWPersistentClasses and OSWVectorTypes copied unchanged
from the XHeightField revision), B2 (the colors typed as TOSWUpdateAbleObject). Behavior and source-edit tests: pending.
