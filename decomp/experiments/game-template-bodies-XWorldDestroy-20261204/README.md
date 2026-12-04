# Source revision: the world destructor in its real unit XWorld

No byte credit. The accepted row 0x7D73C0 (save-replay-34-lifetime, 274 B, the C3 pool view `TPool.Destroy`) moves
into one revision layer whose unit is the real XWorld with the XWorld revision's declarations of TXCell and TXWorld,
the grid types of XPathTypes and the real unit XCollisionMask (see
[the unit README](../../recovered/pascal-game-template-bodies-XWorldDestroy-20261204/README.md)). The builder is the
XTopology revision's (round 231's, as used by the XTopZone revision) with the names changed; verify.py is that
revision's with COUNT/BYTES 1/274.

Purpose: the body clears the three grids (`DynArrayClear` with TypeInfo(TXWorldCells), TypeInfo(TXAStarCellArray),
TypeInfo(TXPathCellChangedArray), cells 0x7D6FE0, 0x541780, 0x5417D8), so the revision's compile emits these named
records with their anonymous element types XWorld `.2` and XPathTypes `.1`/`.2` (native 0x7D6FC0, 0x54175C, 0x5417B4)
with the native names and units; a compiled-typeinfo-tails batch can then own them (the XWorld revision's compile
links only TX3DArray; every other reader of these grids is a C3 pool view). ANONH's probe (wave 13, a probe-only
compile with the same three TypeInfo kept) paired 6 records / 36 fields / 166 B with 0 mismatches.

The blocker of this revision was the collision interface at TXWorld 0x54 (`Mask := FCollision.Mask; FCollision.Free;
Mask.Free` reads its field 0x08). Its class is declared from the unit's own RTTI: TXCollisionInterface has a class
TypeInfo (0x849AB4, emitted for the published property XGroup.TXGroup.CollisionInterface; the VMT's TypeInfo slot is
empty because the class is compiled `$M-`) whose 17 published properties name and type every field from 0x04 to
0x30; 0x2C..0x2F is the alignment of the 8-byte method pointer OnFailed (measured with DCC32: a TNotifyEvent after a
Boolean at 0x2B lands at 0x30, like TXCollisionMask's OnChange after Reflect at 0x10 lands at 0x18). The record is
identical in the C3 game and editor, RW engine and editor, XIII editor and MotBW.

Owner decisions used: those of the XWorld and XPath revisions' declarations (B2 for the objects of undeclared classes;
invented names of records without TypeInfo, 2026-12-01; V1 for the copied OSWPersistentClasses declaration). The
private fields 0x38..0x4D of TXCollisionInterface have no RTTI: their types follow their real uses (0x84A548,
0x84D080), their names are invented and do not reach the image. Note for the integrator: like the XTopZone revision,
the revised row comes from a C3 subsystem layer (pascal-pool-lifecycle, layer module save-replay-34-lifetime !=
experiment directory save-replay-34), so the revision is recorded with record v3
(tools/recovery_source_revision_history_v3.py) and inventories use the record-v3 inventories (v6 on a tree with an
absorbing layer). Prepared by COLL (wave 13) in a clone, without claims.
