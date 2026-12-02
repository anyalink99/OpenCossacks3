# Source revision: TXGameObjectsGrid.Normalize in its real unit XGameObjectsGrid

No byte credit. The accepted row 0x7C3004 (round 190, 291 B) moves into one revision layer whose unit is the real
XGameObjectsGrid (see [the unit README](../../recovered/pascal-game-template-bodies-XGameObjectsGrid-20261202/README.md)).
The builder is round 190's with the names changed; verify.py is the XStretchGroupCollection revision's (round 190's
verifier with the source-revision handling) with COUNT/BYTES 1/291.

Purpose: the revision's compile emits the unit's cell map TXGridGameObjectMap (`array of array of TXGameObject`,
0x7C0358) with its native unit name and its inner level as the anonymous TypeInfo `.1` (0x7C032C), which
compiled-typeinfo-tails-11-20261202 then owns through the body's patch (the named record) and the element witness
(`.1`). Round 190 declared four stub classes of other units before the map in its GB unit, so its compile numbered
the inner level `.5` under GB007C3004.

Owner decisions used: B2 of 2026-12-02 for the owner group (TObject) and the item list (TPersistent); V5 for the
dword at 0x24 that round 257 declares. TXGameObject and its ancestors are member-less declarations in their own
units (OSWMisc, OSWScene, XGameObject), as the SteamAPP revision declares the classes whose members it does not use.

Full EXE checkpoint, source-edit and runtime stages are pending.
