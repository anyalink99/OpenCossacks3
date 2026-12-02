# Source revision: TXStretchGroupCollection's two routines in their real unit XStretchBrush

No byte credit. The accepted rows 0x79AE44 (round 142, 98 B) and 0x79AFBC (round 140, 54 B) move into one revision
layer whose unit is the real XStretchBrush with its first three classes (see
[the unit README](../../recovered/pascal-game-template-bodies-XStretchGroupCollection-20261202/README.md)). The builder
is round 162's with the names changed; verify.py is the RealUnits revision's with COUNT/BYTES 2/152.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.6` (0x791334,
TXStretchGroupCollection's array of Integer at 0x0C) with the native name and unit, which
compiled-typeinfo-tails-8-20261202 then owns through the bodies' patches. Rounds 140/142 declare one view class per
body and compile `.2` under GB unit names.

Owner decisions used: V1 of 2026-12-02 (second round) through the declared OSWPersistentClasses (META4's declaration:
TPersistentObject's interface methods bound by method resolution clauses to dep_<VA> boundaries), so that
TXStretchGroupInfoList can be declared with its real parent; V5 for TXStretchGroupCollection's dword at 0x40, which
none of the class's routines reads or writes.
