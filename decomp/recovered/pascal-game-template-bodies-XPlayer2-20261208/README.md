# Real unit XPlayer: the progress section's script notification (source revision, no byte credit)

`XPlayer.pas` declares the native unit's interface in its native order: the typed constant of seven names
(`array[0..6] of string = ('TXGameObject', 'TXGroup', 'TXPlayer', 'i', 'u', 'g', 'p')`), then the classes TXArmy
(VMT 0x7897E0), TXArmies (0x789850), TXTargetInfo (0x7898A8), TXPlayers (0x78991C, parent TOSWCadenceAbleComponent),
TXPlayer (0x7899CC), TXProgressSection (0x789A78, size 0x2C, complete layout), TXProgressPartition (0x789AD8, size
0x24, complete layout) and TXProgressPlayers (0x789B38, parent TThread); the six classes without a body here are
type stubs. It implements the accepted body of round 136 GB0078D8D8.TX.sub_0078D8D8 (0x78D8D8, 142 B) as the method
TXProgressSection.sub_0078D8D8, the notification that the section's update 0x78DA14 calls: when the section's code
object (28) has a compiled function, it calls it with the arguments (the partition's owner, the address of the
section's interval) in a local `array of Pointer`. The body is round 136's text with the view's offset names replaced
by the real fields. Lab check (DCC32 7.0, layer flags): 51 instructions, 0 differences.

Anonymous TypeInfo (DCC32 numbering, measured with a model of the unit under 7.0 and 7.1, lab
C:/Temp/w13-ANONM-lab/o/xpl.py): the typed constant's anonymous managed array type `.1` (no TypeInfo record: the unit
finalization 0x791134 passes the element TypeInfo String and the count 7), the eight classes `.2` .. `.9` (the
forward declaration of TXProgressPartition takes no number), the implementation section `.10`, the notification's
local `.11` (0x78D8B8). This is the native numbering; the compile emits the record with the native name, element
size 4 and nil element types. Without the typed constant the oracle gives `.10`; declared after the classes or at
the start of the implementation it gives `.11` but its literals follow the classes' RTTI, while natively they are
the unit's first bytes (0x789730.., before TXArmy's VMT), as the oracle places them only for a constant declared
before the classes.

Evidence of the typed constant: literals 0x789730..0x789790 (seven AnsiString records, directly after the previous
unit's initialization 0x789720), cells DATA 0x8FA584..0x8FA5A0 (pointers to these literals), the imported-data cell
0x8FC4F0 through which another unit (0x7C82E4.., 0x7C9752..) compares strings with the elements (so the constant is
in the interface), finalization 0x791134 (FinalizeArray(@0x8FA584, TypeInfo(String), 7)). The literals, cells and
finalization stay owned by their families; the identifier is not evidenced (descriptive, owner decision Q-DATA9-1).
The unit's unmanaged global at DATA 0x8FA5A0 (read by TXProgressPartition's constructor) takes no number and is not
declared here.

Layouts (no RTTI for the two progress classes): offsets and widths from the constructors 0x78D968 and 0x78DF0C and
the accepted views of their other bodies (pascal-script-services-91 TProgressSection91 / TProgressPartition91, round
81's constructor view: two Doubles at 18/20); names of those views or of the offset (not evidenced). The partition's
owner is typed TObject (owner decision B2); the code object keeps round 136's view TL (companion GB0078D8D8).

Companion units: GB0078D8D8 (round 136's views of the code object and its function, unchanged except that TX and
TF14 are now the real TXProgressSection and TXProgressPartition), OSWMisc and OSWVectorTypes (the XCliff v2
revision's copies; TOSWCadenceAbleComponent, parent of TXPlayers), OSWPersistentClasses (the XCliff v2 revision's
copy; TPersistentObjectList). Boundary (targets.json): round 136's GB0078D8D8.TT.dep_007059F0. Eliminated
dependencies: round 136's views TX/TF14 of this body. Remaining: the unit's other bodies (their rounds), the typed
constant's cells and literals (their families). Behavior and source-edit tests: pending.

## v2 (wave 14 CLS18, 2026-12-08)

This directory is revision v2 of `pascal-game-template-bodies-XPlayer-20261205`: the same sources with descriptive role names for TXProgressSection.F28 and TXProgressPartition.F1C (identifier not evidenced; role from code). The renames are listed for the naturalness audit.
