# Source revision: ReadVideoModes in its real unit OSWScreen (GLScene's LowResModes)

No byte credit. The accepted row 0x57A700 (round 173, 382 B, `GB0057A700.sub_0057A700`) moves into the revision layer
[pascal-game-template-bodies-OSWScreenModes-20261204](../../recovered/pascal-game-template-bodies-OSWScreenModes-20261204/README.md)
whose unit is the real OSWScreen (GLScene's GLScreen fork) declaring GLScene's typed constant `LowResModes`
(0x8F7024, 15 x 5 B). The builder is round 315's (as in the XPatternMask revision) with the names changed; verify.py
is the XPatternMask revision's verifier with COUNT/BYTES 1/382. targets.json = the OSWScreen revision's bindings plus
round 173's boundaries, TryToAddToList 0x57A5A4 and LowResModes 0x8F7024.

Purpose: an initialized-globals batch (IG11 route) then owns LowResModes' 75 bytes; the one fill byte 0x8F706F (`90`)
before vVideoModes' neighbour stays for the DATA fill rule (Q-DATA9-2). Names are evidenced (GLScene), so this
revision does not depend on Q-DATA9-1. Behavior and source-edit tests: pending.
