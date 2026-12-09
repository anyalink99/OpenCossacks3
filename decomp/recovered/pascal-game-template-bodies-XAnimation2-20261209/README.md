# XAnimation v2: the cycle item, cycles, cycles list and animations library in their real unit (source revision v2)

XAnimation (IDR segment _Unit353) declares, in native order, TXAnimationCycleItem (VMT 0x86D94C, size 0x38, 13
published properties), TXAnimationCycles (VMT 0x86DC2C, size 0x54), TXAnimationCyclesList (VMT 0x86DD24, size 0x1C)
and TXAnimationsLibrary (VMT 0x86DDA8, size 0x14). As in the game the classes are compiled without $M+: the item's
published section appears only in its class TypeInfo, which the compiler emits detached for the cycle matrix
`array of array of TXAnimationCycles` (`.4` / `.5`).

Installed routines (9, 643 B): the item's SetNumberCycle, SetAnimationName, SetAction, SetTrackPointPresetName and
GetTrackPointPreset; the list's Create, Destroy, AddCycles and Clear. Native boundaries (dep_<VA>): the list count
0x86EAD0, the cycles constructor 0x86E4B8 and name setter 0x86E550, the preset lookup 0x872708 (companion unit
XTrackPointPreset, which declares TXTrackPointPreset and TXTrackPointLibrary without their fields). Companion XTypes:
TXMovementMode as its TypeInfo 0x511BF8 records it.

Field names: the item's after its published properties; the others descriptive from installed code (see the
experiment README); FUnknown8 is a string of the library's InitTable that no installed routine addresses (owner
decision 2026-12-07). Supported edits: the bodies of the nine routines. Source edits and runtime behavior are pending.
