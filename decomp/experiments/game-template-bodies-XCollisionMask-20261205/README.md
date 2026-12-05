# Source revision: the collision interface's constructor in its real unit XCollisionMask

No byte credit. The accepted row 0x84A3E8 (round 81, 94 B, `GB0084A3E8.TX.Create`) moves into one revision layer
whose unit is the real XCollisionMask with the XWorld destructor revision's declarations
([game-template-bodies-XWorldDestroy-20261204](../game-template-bodies-XWorldDestroy-20261204/README.md)) and the
real unit XPath, as TXCollisionInterface.Create (IDR name `_Unit332.TXCollisionInterface.Create`; see
[the unit README](../../recovered/pascal-game-template-bodies-XCollisionMask-20261205/README.md)). The builder is the
XCliff v2 revision's (round 315's) with the names changed; verify.py is that revision's with COUNT/BYTES 1/94. Round
81's layer keeps its other rows (a partial revision).

Purpose: the constructor creates the interface's path finder (`TXPath.Create`), so the compile links TXPath's VMT;
its InitTable (0x85BBF8) names XPath's anonymous `.3` (0x85BB38, at 0x20), `.5` (0x85BB78, `array[0..1] of array of
TXPathCell`, at 0x24) and `.6` (0x85BB8C, at 0x34), which the compile emits with the native names (measured: `.5`
tkArray, size 8, two elements of `.4`, unit XPath records `.3`/`.4`/`.6`). `.5` is the last unowned one: no installed
layer linked TXPath's VMT until now (ANONJ's InitTable-only list). A compiled-typeinfo-tails batch with the InitTable
witness (Q-ANONJ-2 / Q-ANONL-1, COORDINATOR) then owns it.

Bindings (targets.json): TXPath.Create 0x85BE1C (IDR name XPath.TXPath.Create) by name and the reset routine
TXCollisionInterface.dep_0084A4F8 (0x84A4F8, name not evidenced); the class reference TXPath by d7-data-refs-v1
class_ref (real name and shape, VMT cell 0x85BBAC).

Owner/coordinator decisions used: those of the XWorld destructor and XPath revisions' declarations (B2 for the
objects of undeclared classes, invented names of records and fields without TypeInfo, 2026-12-01; V1 for the copied
OSWPersistentClasses declaration). Behavior and source-edit tests: pending.
