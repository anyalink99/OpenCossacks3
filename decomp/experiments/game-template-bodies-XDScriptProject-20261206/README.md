# Source revision: two script functions with local dynamic arrays in their real unit XDScriptProject

No byte credit. Two accepted rows move into one revision layer whose unit is the real XDScriptProject (see
[the unit README](../../recovered/pascal-game-template-bodies-XDScriptProject-20261206/README.md)):

| VA | Bytes | Revised layer (rows kept) | Old MAP symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x6A9744 | 1,424 | game-template-bodies-117-20261123 (others kept) | GB006A9744.sub_006A9744 | XDScriptProject.sub_006A9744 |
| 0x6AFEF4 | 884 | script-map-81 (others kept) | ScriptMap81.GetMapMostFrequentTile | XDScriptProject.GetMapMostFrequentTile |

The builder is the XCollisionMask revision's (round 315's) with the names changed; verify.py is that revision's with
COUNT/BYTES 2/2308.

Purpose: the two bodies' local dynamic arrays are XDScriptProject's anonymous `.2`, `.3` and `.4` (0x6A9310,
0x6A9338, 0x6AFECC; unowned: round 117's compile names them in its template unit, script-map-81 declares the counters
with a named type). In the real unit, which declares no class, the compile emits them with the native names and unit
(measured with DCC32 7.0 and 7.1), and a compiled-typeinfo-tails batch pairs them through the bodies' TypeInfo
patches. Behavior and source-edit tests: pending.
