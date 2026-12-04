# Source revision: the fountain and particle texture-coordinate tables as typed constants

No byte credit. Two accepted rows move into one revision layer
[pascal-game-template-bodies-OSWFXTexCoords-20261204](../../recovered/pascal-game-template-bodies-OSWFXTexCoords-20261204/README.md):

| VA | size | revises | new symbol |
| --- | ---: | --- | --- |
| 0x87AA58 | 849 | game-template-bodies-119-20261123 (`GB0087AA58.TX.sub_0087AA58`) | `OSWFountainFX.TX.sub_0087AA58` |
| 0x88D440 | 675 | game-template-bodies-92-20261123 (`GB0088D440.TP.sub_0088D440`) | `OSWParticleFX.TP.sub_0088D440` |

The rounds declared the tables the bodies address as `dep_<VA>` variables; the revision declares them as typed constants
(owner decision Q-DATA9-1, 2026-12-04: descriptive identifiers, comment "identifier not evidenced; value, type and
placement proved by the compile"): FountainQuadTexCoords (0x8FAEC0, 32 B), FountainAtlasTexCoords (0x8FAEE0, 128 B),
ParticleQuadTexCoords (0x8FAFB8, 32 B, already owned by initialized-globals), ParticleAtlasTexCoords (0x8FAFD8, 128 B).
The builder is round 315's (as in the XPatternMask revision) with the names changed; verify.py is the XPatternMask
revision's verifier with COUNT/BYTES 2/1524. targets.json = the rounds' dep_ boundaries of the two units plus the four
tables bound to their native addresses.

Dry build (2026-12-04, clone C:/Temp/w13-DATA9): 2 functions, 1,524 B proved; the compiled DATA bytes of all four
typed constants equal the native bytes (MAP publics `OSWFountainFX.FountainQuadTexCoords` ... in DATA).
Purpose: an initialized-globals batch (IG11 route, object binding through the pinned patch to a non-dep public) then
owns 0x8FAEC0..0x8FAF60 and 0x8FAFD8..0x8FB058 (288 B).
Behavior and source-edit tests: pending.
