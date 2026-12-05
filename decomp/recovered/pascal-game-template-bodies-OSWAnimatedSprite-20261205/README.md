# Real unit OSWAnimatedSprite: the animated sprite effect's frame list parser (source revision, no byte credit)

`OSWAnimatedSprite.pas` declares the native unit's interface in its native order: the classes TSpriteAnimFrame (VMT
0x7EB7B8), TSpriteAnimFrameList (0x7EB908), TSpriteAnimMargins (0x7EBA10), TSpriteAnimation (0x7EBB30),
TSpriteAnimationList (0x7EBE10), TOSWAnimatedSprite (0x7EBF50), TOSWAnimatedSpriteFXManager (0x7EC910),
TOSWBAnimatedSpriteFX (0x7ECBB4, size 0x54, complete layout) and TOSWAnimatedSpriteFXRenderer (0x7ECD28), with the
enumerations TSpriteFrameDimensions, TSpriteAnimationMode and TAnimatedSpriteFXSorting at their TypeInfo places; the
eight classes without a body here are type stubs. After the classes come the three typed constants of the
enumerations' value names. It implements the accepted body of round 120 GB007F16C8.TX.sub_007F16C8 (0x7F16C8, 736 B)
as the method TOSWBAnimatedSpriteFX.sub_007F16C8, the parser that seven of the effect's routines (ten call sites,
0x7F254C .. 0x7F4D2C) call with their Self: it splits an animation name `Name["a, b", "c"]` into the name and the
frame numbers (a local `array of Integer`), returns the first number and the normalized name `Name[b,c]`. The body is
round 120's text unchanged (it does not read Self). Lab check (DCC32 7.0, layer flags): 239 instructions, 0
differences.

Anonymous TypeInfo (DCC32 numbering, measured with a model of the unit under 7.0 and 7.1, lab
C:/Temp/w13-ANONM-lab/o/oas.py): the nine classes `.1` .. `.9`, the three typed constants' anonymous managed array
types `.10` .. `.12` (no TypeInfo records: the unit finalization 0x7F8784 passes the element TypeInfo String and the
counts 3, 6, 2), the implementation section `.13`, the parser's local `.41` (= 14, 0x7F16A0). This is the native
numbering; the compile emits the record with the native name, element size 4 and element type Integer. Without the
typed constants the oracle gives `.11`. Declared after the classes (in the interface after the types, as here, or at
the start of the implementation: same numbers, same bytes) their literals follow the last class's RTTI and precede
the unit's first routine, in declaration order, as natively (0x7ECE40 .. 0x7ECF10; first routine 0x7ECF4C);
declared before the classes the oracle puts them before the first VMT (not native).

Evidence of the typed constants: literals 0x7ECE40 .. 0x7ECF10 ('sfdAuto', 'sfdManual'; 'samNone', 'samPlayOnce',
'samLoop', 'samBounceForward', 'samBounceBackward', 'samLoopBackward'; 'assBackward', 'assForward', 'assMaterial' =
the enumerations' value names in order), cells DATA 0x8FA5F0 (2), 0x8FA5F8 (6), 0x8FA610 (3) (pointers to these
literals; cell order = declaration order), the unit routines that index them (0x7F0118/0x7F01D0; 0x7F329A ..;
0x7F3415 ..), finalization 0x7F8784 (three FinalizeArray calls with these cells and counts). The literals, cells,
readers and finalization stay owned by their layers/families; the identifiers are not evidenced (descriptive, owner
decision Q-DATA9-1).

TOSWBAnimatedSpriteFX's layout (parent TOSWObjectPostEffect, 0x10; no published field): offsets and widths from the
constructor 0x7F1A00 and the accepted views of the effect's other bodies (rounds 23, 33, 47, 72, 73, 77, 80, 87, 96,
142, 143, 146, 158, 160, 179); names by offset except the manager 10 (its ShaderID 6C is read through it) and the
effect's own sprite 14 (created from TOSWAnimatedSprite in the constructor); the object at 4C is typed TObject
(owner decision B2). No class of the unit has a field of an anonymous type (each would take a number; the native
numbering leaves none).

Companion units: GB007F16C8 (round 120's views of the native string helpers, unchanged except that TX is now the
real TOSWBAnimatedSpriteFX), OSWCollection, OSWMisc, OSWPersistentClasses, OSWScene and OSWVectorTypes (the XClouds
v2 revision's copies: TOSWCollectionItem, TOSWCollection, TOSWCadenceAbleComponent, TOSWBaseSceneObject,
TOSWObjectPostEffect). Boundaries (targets.json): round 120's seven dep_<VA> targets. Eliminated dependencies:
round 120's view TX of this body. Remaining: the unit's other bodies (their rounds), the typed constants' cells and
literals (their families). Behavior and source-edit tests: pending.
