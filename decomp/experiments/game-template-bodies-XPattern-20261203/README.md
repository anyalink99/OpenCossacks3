# Source revision: TXPattern.sub_0075CF18 in its real unit XPattern

No byte credit. The accepted row 0x75CF18 (round 136, 82 B, `GB0075CF18.TX.sub_0075CF18`) moves into one revision
layer whose unit is the real XPattern with its first four classes TXPatternObject, TXPatternDecal, TXPatternWater and
TXPattern (see [the unit README](../../recovered/pascal-game-template-bodies-XPattern-20261203/README.md)). The
builder is round 162's with the names changed, as in the XPath revision; verify.py is that revision's with COUNT/BYTES
1/82.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.5`..`.14` (0x754390..0x7544D4:
TXPattern's five two-level grids, inner level first) with the native names and unit, which a compiled-typeinfo-tails
batch then owns through the body's patches and the element witness. Round 136 declares a view class under the GB unit
name.

Owner decisions used: V1 of 2026-12-02 (second round) through the declared OSWPersistentClasses (META4's declaration,
copied unchanged as in the XPath revision), so that the three lists can be declared with their real class; B2
(2026-12-02) for the owner field whose class (XPattern.TXPatternCollection) is declared after TXPattern natively
(typed TObject); the invented names of the three grid element records without TypeInfo (2026-12-01). V2 and V4 are
not used.
