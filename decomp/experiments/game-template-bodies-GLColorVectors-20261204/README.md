# Source revision: three readers of GLScene colour vectors with the colours as typed constants

No byte credit. Three accepted rows move into the revision layer
[pascal-game-template-bodies-GLColorVectors-20261204](../../recovered/pascal-game-template-bodies-GLColorVectors-20261204/README.md):
0x5A1CD0 (round 70, 301 B, IDR `XMMPrimitives.sub_005A1CD0`), 0x6D2EEC (round 76, 457 B, `XObjectEffect.sub_006D2EEC`)
and 0x885538 (round 136, 326 B, `OSWFireFX.TOSWFireFXManager.Create`). Their companion units declared the colour vectors
as `dep_<VA>` variables; the revision declares clrTransparent (0x8F58BC), clrGray20 (0x8F58DC), clrWhite (0x8F590C)
and clrYellow (0x8F597C) as typed constants with their values (GLScene GLColor names of these values; owner decision
Q-DATA9-1: identifiers not evidenced in the game - value, type and placement proved by the compile). The builder is round
315's with the names changed; verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 3/1084.
Purpose: the four vectors (64 B) through the initialized-globals-13 route. Behavior and source-edit tests: pending.
