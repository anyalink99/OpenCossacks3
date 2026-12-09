# Source revision v2 of XAnimation: nine bodies in the real unit XAnimation

No byte credit (source revision v2 of [game-template-bodies-XAnimation-20261202](../game-template-bodies-XAnimation-20261202/README.md),
v1 for the other revised rows; META20, wave 14, COORDINATOR Q-META20-1 / Q-META20-2 (A), 2026-12-09). Nine accepted
rows (643 B) move into one revision layer whose unit is the real XAnimation (see
[the unit README](../../recovered/pascal-game-template-bodies-XAnimation2-20261209/README.md)):

| VA | Bytes | Routine | Revises |
| --- | ---: | --- | --- |
| 0x86E160 | 18 | TXAnimationCycleItem.SetNumberCycle | asset-resources-88 (TCycleView.SetWeight) |
| 0x86E174 | 26 | TXAnimationCycleItem.SetAnimationName | asset-resources-88 (TCycleView.SetName) |
| 0x86E190 | 35 | TXAnimationCycleItem.SetAction | asset-resources-88 (TCycleView.SetKind) |
| 0x86E1B4 | 24 | TXAnimationCycleItem.SetTrackPointPresetName | asset-resources-88 (TCycleView.SetAnimationName) |
| 0x86E1CC | 82 | TXAnimationCycleItem.GetTrackPointPreset | game-template-bodies-34 (GB0086E1CC) |
| 0x86E860 | 107 | TXAnimationCyclesList.Create | game-template-bodies-189 (GB0086E860) |
| 0x86E8CC | 66 | TXAnimationCyclesList.Destroy | game-template-bodies-XAnimation-20261202 (v1, its only row) |
| 0x86E910 | 194 | TXAnimationCyclesList.AddCycles | game-template-bodies-234 (GB0086E910_P12) |
| 0x86EADC | 91 | TXAnimationCyclesList.Clear | game-template-bodies-231 (GB0086EADC_P12) |

Purpose: the classes are declared as in the game, without $M+ (vmtTypeInfo nil), with the item's published section
(its class TypeInfo is emitted detached, as the game's 0x86D994, because the cycle matrix refers to the cycles
class), and with real accessor methods instead of dep_ boundaries. The harness units of rounds 189 / 231 / 234 / 315
and the v1 revision declared the item {$M+}; once their rows are revised they are no witnesses (the class witness
routes' retired-layer rule and its unit-level extension, route 74), so the class witness of TXAnimationCycleItem /
TXAnimationCycles can be accepted.

Field evidence of the classes this layer adds or retypes: the cycles list's +$14 (FName: the string the library's
unit routine 0x870020 gives each list it creates) and +$18 (FLibrary: TXAnimationsLibrary.Create 0x86FF88, slot 0 of
its VMT 0x86DDA8, called only by TXResource.Create 0x74EAC6 with the TXAnimationsLibrary self cell 0x86DD5C and
dl = 1, stores its Self into +$18 of the list it creates with the TXAnimationCyclesList self cell 0x86DCD8);
TXAnimationsLibrary's +$10 (FTrackPointLibrary: TXResource.Create stores its FTrackPointLibrary, the
TXTrackPointLibrary it constructs from the self cell 0x871A40, at 0x74EAD9), +$C (FDefaultList, created by its
constructor), +$4 (FLists, B2 TPersistent, the OSW fork's TPersistentObjectList the constructor creates and 0x870020
adds to) and +$8 (FUnknown8: a string of its InitTable that no installed routine addresses).

Native targets ([targets.json](targets.json)): the boundaries dep_0086EAD0 (list count), dep_0086E4B8 (cycles
constructor), dep_0086E550 (cycles name setter), dep_00872708 (preset lookup of XTrackPointPreset), Destroy's call of
Clear (a body of this layer) and the overloaded stock SysUtils.Format of AddCycles. The builder and verify.py are the
v1 revision's with the names changed (COUNT/BYTES 9/643). Dry build (worktree of main 613c0ef13): 9 fn / 643 B,
every body proved on the first full compile.

Owner decisions used: B2 (the item lists typed TPersistent), 2026-12-07 filler naming (FUnknown8). The compiled-typeinfo
batch 15 (`.4` / `.5`) stays pinned to the v1 layer; its versioned re-pairing to this layer follows separately.
Full EXE checkpoint, source-edit and runtime stages are pending.
