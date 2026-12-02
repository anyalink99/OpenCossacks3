# Source revision: TXPath.Destroy in its real unit XPath

No byte credit. The accepted row 0x85BE98 (round 96, 113 B, `GB0085BE98.TX.Destroy`) moves into one revision layer
whose unit is the real XPath with its two classes TXAStarList and TXPath (see
[the unit README](../../recovered/pascal-game-template-bodies-XPath-20261202/README.md)). The builder is round 162's
with the names changed, as in the XStretchGroupCollection revision (round 96's builder asserts unique MAP symbols,
which the stock overloads linked through OSWPersistentClasses' `uses Classes` break); verify.py is that revision's
with COUNT/BYTES 1/113.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3`, `.4` and `.6` (0x85BB38,
0x85BB58, 0x85BB8C: TXPath's cell array, the element of its two list arrays and its path) with the native names and
unit, which compiled-typeinfo-tails-9-20261202 then owns through the body's patches. Round 96 declares a view class
with a parent stand-in and a gap array under the GB unit name.

Owner decisions used: V1 of 2026-12-02 (second round) through the declared OSWPersistentClasses (META4's declaration,
copied unchanged as in the XStretchGroupCollection revision), so that TXAStarList can be declared with its real
parent; B2 (2026-12-02) for the two object fields whose classes no installed source declares (typed TObject); the
invented name of the cell record without TypeInfo (2026-12-01).
