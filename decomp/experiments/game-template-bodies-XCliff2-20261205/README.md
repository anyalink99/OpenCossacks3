# Source revision: the cliff block set library's NULL set helper in its real unit XCliff (v2)

No byte credit. The accepted row 0x850984 (round 89, 45 B, `GB00850984.TS.sub_00850984`) moves into one revision
layer whose unit is the real XCliff with TXCliffBlock, TXCliffBlockSet and TXCliffBlockSetLibrary in native order, as
TXCliffBlockSetLibrary.CreateNULLCliffBlockSet (see
[the unit README](../../recovered/pascal-game-template-bodies-XCliff2-20261205/README.md)). Revision v1
([game-template-bodies-XCliff-20261204](../game-template-bodies-XCliff-20261204/README.md), Init) is unchanged. The
builder is v1's (round 315's) with the names changed; verify.py is v1's with COUNT/BYTES 1/45. Round 89's layer keeps
its other rows (a partial revision).

Purpose: the helper creates a TXCliffBlockSet, so the compile links the set's VMT; its InitTable names the unit's
anonymous static arrays `.4` (0x84E54C, `array[0..112] of array of TXCliffBlock`) and `.6` (0x84E580, `array[0..112]
of array of TList`), which the compile emits with the native names. A compiled-typeinfo-tails batch with the InitTable
witness (Q-ANONJ-2, COORDINATOR) then owns both records.

Bindings (targets.json): TXCliffBlockSet.Create 0x84FC68 and SetCliffBlockSetName 0x85066C by name; the class
reference TXCliffBlockSet by d7-data-refs-v1 class_ref; the literal 'NULL'.

Owner/coordinator decisions used: V1 (v1's companion units unchanged), B2 (the material library interface typed
TComponent), V5 (the layout-only four bytes at 10), invented names of fields without RTTI and the helper's descriptive
name. Behavior and source-edit tests: pending.
