# Source revision: TXAnimationCyclesList.Destroy in its real unit XAnimation

No byte credit. The accepted row 0x86E8CC (round 315, 66 B) moves into one revision layer whose unit is the real
XAnimation with its three classes in native order (see
[the unit README](../../recovered/pascal-game-template-bodies-XAnimation-20261202/README.md)). The builder is round
315's with the names changed; verify.py is the XMapGenerator revision's (round 290's revision verifier with round
315's Delphi 7.0 settings) with COUNT/BYTES 1/66.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.4` (0x86DC90, the inner level of
the cycle matrix `array of array of TXAnimationCycles`) and `.5` (0x86DCB4, its outer level) with the native names and
unit; compiled-typeinfo-tails-15-20261202 then owns them through the destructor's patch (`.5`) and the element witness
(`.4`). Round 315 declared a stub class of another unit first, so its compile numbered them `.5`/`.6`.

Ordinals: TXAnimationCycleItem `.1`, TXAnimationCycles `.2`, TXAnimationCyclesList `.3`, the matrix's levels `.4`/`.5`
(the enumeration TXAnimationCycleItemAction is named and takes none). This resolves ANONU2's "no evidenced declaration
for `.3`": it is the cycles list class itself, whose VMT follows its field TypeInfo.

The binding of the matrix TypeInfo compares the element class by name, published property count (13) and parent
chain, so TXAnimationCycleItem is declared with its 13 published properties ({$M+}) as its class TypeInfo records them.

Owner decisions used: B2 for the item list at 0x4C; V5 for TXAnimationCyclesList's dwords at 0x14/0x18.

Full EXE checkpoint, source-edit and runtime stages are pending.
