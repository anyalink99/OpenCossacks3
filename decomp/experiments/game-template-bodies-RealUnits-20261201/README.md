# Source revision: three template bodies in their real units (XWideTable, XCollisionMask, OSWGui)

No byte credit. The accepted rows 0x5DEA50 (round 133, 216 B), 0x849FCC (round 136, 91 B) and 0x86D4D4 (round 140,
58 B) move into one revision layer whose units are the real XWideTable, XCollisionMask and OSWGui with the real
classes (see [the unit README](../../recovered/pascal-game-template-bodies-RealUnits-20261201/README.md)). The
builder is round 133's (the same as 136's and 140's) with the names changed; verify.py is the XTerrainDataLite
revision's (ANON2) with COUNT/BYTES 3/365.

Purpose: the revision's compile emits the units' anonymous dynamic-array TypeInfo with the native names and units
(XWideTable `.2`; XCollisionMask `.2`, `.3`; OSWGui `.2`, `.3`: 175 B), which compiled-typeinfo-tails-2-20261201
then owns through the reader's patch and the element witness. The template rounds' units are named `GB<VA>`, so
their DynUnitName differs and the whole-record rule refuses them.
