# Source revision: the XGameObject initialization with two instance globals as nil-initialized variables

No byte credit. The accepted row 0x7D06A4 (round 142, 230 B, `GB007D06A4.GB007D06A4`, IDR `XGameObject.Initialization`)
moves into the revision layer
[pascal-game-template-bodies-XGameObjectSingletons-20261205](../../recovered/pascal-game-template-bodies-XGameObjectSingletons-20261205/README.md).
The round declared `dep_008FA5DC: TC00849A4C; dep_008FA5D8: TC007D07F0` (uninitialized); the revision declares
CollisionInterface: TC00849A4C = nil and TrackPointRoot: TC007D07F0 = nil (the views of TXCollisionInterface and
TXTrackPoint; owner decision Q-DATA9-1: identifiers not evidenced - value, type and placement proved by the compile;
the unit name stays the round's stand-in). The builder is round 315's with the names changed; verify.py is the
FastcodeVendor revision's verifier with COUNT/BYTES 1/230. Purpose: the two DATA cells (8 B) through an
initialized-globals-13 copy. Behavior and source-edit tests: pending.
