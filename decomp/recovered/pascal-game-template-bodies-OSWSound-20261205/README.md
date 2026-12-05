# Real unit OSWSound: the sound manager's category record store (source revision, no byte credit)

`OSWSound.pas` declares the native unit's interface in its native order: TOSWSoundVolumeGroup (TypeInfo 0x5139C0),
TOSWSoundPlayingMode and TOSWSoundPlayingModes (as other builds of the unit declare them right after it: Real
Warfare's editor and engine, XIII Century editor and Eador MBW emit their TypeInfo), the classes TOSWDataSampleBase
(VMT 0x513A6C), TOSWSoundSample (0x513B08, parent TCollectionItem), TOSWSoundSamples (0x513E8C, TCollection),
TOSWSoundLibrary (0x513F48, TComponent), TOSWSoundSourceChange(s) (TypeInfo 0x513FE0/0x514038), TOSWBaseSoundSource
(0x5140A4, TCollectionItem), TOSWSoundSource (0x514404), TOSWSoundEnvironment (TypeInfo 0x514464), TOSWSoundManager
(0x51461C, size 0x84, complete layout), TOSWBSoundEmitter (0x514720, TOSWBehaviour) and TOSWSoundEmittersList
(0x514824, TPersistentObjectList), then the typed constant of the five group names. The eight classes without a body
here are type stubs. It implements the accepted body of round 136 GB00515E40.TX.sub_00515E40 (0x515E40, 85 B) as the
method TOSWSoundManager.sub_00515E40, called by the manager's constructor 0x51547C for category 0: it grows the
dynamic array of category records (80) to the index and stores the 12-byte record. The body is round 136's text with
the view's names replaced by the real field and record type. Lab check (DCC32 7.0, layer flags): 29 instructions, 0
differences.

Anonymous TypeInfo (DCC32 numbering, measured with a model of the unit under 7.0, lab C:/Temp/w13-ANONM-lab/o/osnd.py,
and by this layer's compile): the six classes before the manager `.1` .. `.6`, TOSWSoundManager `.7`, the inline
record of its per-category data `.8` (unmanaged: no TypeInfo record, and the anonymous static array of it takes no
number), its dynamic array of category records `.9` (0x5145B0; element size 12, nil element types; referenced by the
manager's InitTable entry 0x51468E and by this body), TOSWBSoundEmitter `.10`, TOSWSoundEmittersList `.11` (their
forward declarations take no number), the typed constant `.12` and the implementation section. The compile emits `.9`
with the native name. Measured alternatives: the per-category element as a named record, or the data typed with a
named array type, gives `.8` (one short); the typed constant follows the classes (its literals 0x5148C4..0x514914 come
after TOSWSoundEmittersList's RTTI) and does not shift `.9`.

Inline record (owner decision Q-ANONM-1): the per-category data is `array[TOSWSoundVolumeGroup] of record Volume:
Single; Mode: TOSWSoundPlayingModes; end`. The form is required by the native anonymous numbering, which is identical
in the six builds checked (this game, the Cossacks 3 editor, Real Warfare's editor and engine, XIII Century editor,
Eador MBW: all have `.9`, element size 12, TOSWSoundManager size 0x84); the record's field names are not evidenced.
Field types: a Single per category (the getters 0x515720/0x515770/0x51577C/0x515788/0x515794 and the setters
0x51572C/0x5157A0/0x5157E4/0x515828/0x51586C read and write 68/58/60/50/70) and a flags byte at +4 that 0x515B65 tests
with 2 (pause, then 0x51610C) and 0x515B7E with 1 (mute, then 0x516054) and the constructor sets to 4 (playing).

Evidence of the typed constant: literals 0x5148C4..0x514914 (five AnsiString records after TOSWSoundEmittersList's
RTTI, before the first routine 0x514920), cells DATA 0x8F5EB8..0x8F5ECB, the imported-data cell 0x8FC78C through which
another unit reads them (so the constant is in the interface), finalization 0x517080 (FinalizeArray(@0x8F5EB8,
TypeInfo(String), 5)). The literals, cells and finalization stay owned by their families; the identifier is not
evidenced (descriptive, owner decision Q-DATA9-1).

TOSWSoundManager layout (no published properties): offsets and widths from the constructor 0x51547C (round 70's
accepted view: 08 := 1.0, the emitter lists 20/24 created from TOSWSoundEmittersList's VMT self pointer 0x5147D8, 28
:= 8, 2C := 44100, 30 := 10.0, 34/38/3C := 1.0, 44 := 0, each category := (1.0, 4), 78/7C := 1.0, category 0 :=
(False, 1.0)), the update 0x516748 (4C counts down by the delta time, reset to 1 / the Single at 30) and the accepted
views of the manager's bodies (rounds 77, 79, 88, 131, 220, 228). Names: those of the accepted P2 views of rounds
220/228 (GLScene's TGLSoundManager fields), else the offset (not evidenced); the environment byte 40 is typed
TOSWSoundEnvironment as GLScene's FSoundEnvironment, the listener 0C TOSWBaseSceneObject (AbsolutePosition 0x4CA428),
the category record's emitter TOSWBSoundEmitter (the emitter list's items, round 228's view).

Companion units: OSWCollection, OSWMisc, OSWPersistentClasses, OSWScene, OSWVectorTypes (the OSWAnimatedSprite
revision's copies of the XClouds v2 revision's units; TOSWBehaviour, TOSWBaseSceneObject, TPersistentObjectList,
TVector). Boundaries: none (the body calls only the runtime). Eliminated dependencies: round 136's view TX/TRec of
this body. Remaining: the unit's other bodies (their rounds), the typed constant's cells and literals and the
manager's InitTable (their families). Behavior and source-edit tests: pending.
