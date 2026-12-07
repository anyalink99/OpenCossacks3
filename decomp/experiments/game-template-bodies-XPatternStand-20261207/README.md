# Source revision: the pattern stamp routine TXPattern.Stand in its real unit XPattern

No byte credit. The accepted row 0x755F30 (round 100, 25,191 B, `GB00755F30.TX.Stand`) moves into one revision layer
whose unit is the real XPattern, as TXPattern.Stand (IDR name `_Unit267.sub_00755F30`; see [the unit
README](../../recovered/pascal-game-template-bodies-XPatternStand-20261207/README.md)). The builder is the XCollisionMask
revision's (round 315's) with the names changed; verify.py is that revision's with COUNT/BYTES 1/25191. Round 100's
layer keeps its other rows (a partial revision).

Purpose: Stand's local `array of array of Boolean` is XPattern's anonymous `.17` (inner) and `.18` (outer)
(0x755EE8..0x755F2F, unowned: round 100's compile names them after its template unit). In the real unit (four
classes `.1`-`.4`, TXPattern's five grids `.5`-`.14`, TXPatternCollection `.15`, the implementation section `.16`) the
compile emits them with the native names, element sizes and unit, and a compiled-typeinfo-tails batch pairs them
through the body's TypeInfo patches.

Type reconciliation with round 100's view TX: the field types are the real ones (Boolean mask grid and mask flags,
the XPattern cell records, TXPatternObject/TXPatternDecal/TXPatternWater for the template's TPR/TPR2/TPR3,
TAffineVector/TVector for its TVec3/TRec16), each checked by this exact compile; one invented type changed with
evidence: the 2x2 cell's quarter is a 4-byte record (the caller of 0x75505C loads and pushes it as a record).

Bindings (targets.json): round 100's 69 dep_<VA> boundaries of this body, renamed for the moved declarations
(TXPattern's own routines, the two data cells in XPattern). Behavior and source-edit tests: pending.
