# Source revision: the OSS skinned-mesh loader in its real unit OSWFileOSS

No byte credit. The accepted row 0x55817C (round 236, 1,624 B, `GB0055817C_P11.TOSWOSSVectorFile.LoadFromStream`)
moves into one revision layer whose unit is the real OSWFileOSS, as TOSWOSSVectorFile.LoadFromStream (IDR name
`OSWFileOSS.sub_0055817C`; see [the unit README](../../recovered/pascal-game-template-bodies-OSWFileOSS-20261206/README.md)).
The builder is the XCollisionMask revision's (round 315's) with the names changed; verify.py is that revision's with
COUNT/BYTES 1/1624. Round 236's layer keeps its other rows (a partial revision).

Purpose: the loader's local dynamic arrays are OSWFileOSS's anonymous `.3`, `.4` and `.5` (0x558110..0x55817B,
unowned: round 236's compile names them after its template unit and a different number). In the real unit with its
one class the compile emits them with the native names and unit (measured with DCC32 7.0 and 7.1), and a
compiled-typeinfo-tails batch pairs them through the body's TypeInfo patches.

Bindings (targets.json): round 236's 56 dep_<VA> boundaries of this body, renamed for the moved declarations
(TVectorFile.dep_005091FC, the four VMT self-slot cells in OSWFileOSS). Behavior and source-edit tests: pending.
