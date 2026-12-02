# XAnimation: the cycles list destructor in its real unit (source revision)

XAnimation (IDR segment _Unit353) declares the animation cycle item TXAnimationCycleItem (VMT 0x86D94C, size 0x38,
13 published properties), the cycles TXAnimationCycles (VMT 0x86DC2C, size 0x54) and the cycles list
TXAnimationCyclesList (VMT 0x86DD24, size 0x1C) in this order; the compiler numbers them `.1`..`.3` and the list's
cycle matrix (`array of array of TXAnimationCycles`) `.4`/`.5`, as the native image does.

This layer installs one routine, `TXAnimationCyclesList.Destroy` (0x86E8CC, 66 B, from round 315): it clears the list
(Clear, 0x86EADC, a native boundary), releases the matrix, frees the name list and calls the inherited destructor.

Field evidence: TXAnimationCycleItem's class TypeInfo (0x86D990: names, types and field offsets of its published
properties; the accessors 0x86E160..0x86E1CC stay dep_<VA> boundaries); TXAnimationCycles: Create (0x86E4B8) and the
accepted view TCyclesView (assets-88); TXAnimationCyclesList: rounds 189 (Create), 231 (Clear), 234 (AddCycles) and
315 (Destroy), 0x86EB98 (file name at 0x10). The item list at 0x4C (the OSW fork's TPersistentObjectList) is typed
TPersistent (B2); the dwords at 0x14/0x18 of the list are layout-only (V5). Companion units: XTypes (TXMovementMode,
the enumeration as its TypeInfo 0x511BF8 records it) and XTrackPointPreset (TXTrackPointPreset without members).
Source edits and runtime behavior are pending.
