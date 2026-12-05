unit OSWSound;

{ Source revision of OSWSound (wave 13, ANONM): the sound manager's per-category store setter in its real unit, so
  that the compile numbers the unit's anonymous types like the native unit. It is the accepted body of round 136
  (game-template-bodies-136-20261123): GB00515E40.TX.sub_00515E40 (0x515E40, 85 B; called by the manager's
  constructor 0x51547C with category 0). It grows the manager's dynamic array of 12-byte category records (80) to
  the index and stores the record; SetLength passes the array's TypeInfo .9.

  Native unit (TypeInfo of TOSWSoundVolumeGroup 0x5139C0 directly after the previous unit's finalization literals;
  the first routine 0x514920, the initialization 0x5170EC): Delphi 7 numbers a unit's anonymous types in
  declaration order; every class declaration takes one number, an anonymous record type takes one, an anonymous
  static array of an unmanaged element takes none, and the implementation section starts with a number of its own
  (DCC32 7.0/7.1 oracle, wave 13 TERRAIN and ANONM labs). Native evidence, in declaration order:
  * TOSWSoundVolumeGroup (TypeInfo 0x5139C0, svgSFX..svgVoice); TOSWSoundPlayingMode (spmMute, spmPause, spmPlaying)
    and its set TOSWSoundPlayingModes as other builds of the unit declare them right after it (Real Warfare's editor
    and engine, XIII Century editor, Eador MBW; this build emits no TypeInfo for them): the manager's category flags
    byte is tested with 1 (mute, 0x515B7E) and 2 (pause, 0x515B65) and set to 4 (playing) by the constructor;
  * the classes TOSWDataSampleBase (.1, VMT 0x513A6C), TOSWSoundSample (.2, 0x513B08), TOSWSoundSamples (.3,
    0x513E8C), TOSWSoundLibrary (.4, 0x513F48), TOSWBaseSoundSource (.5, 0x5140A4), TOSWSoundSource (.6, 0x514404)
    with TOSWSoundSourceChange(s) (TypeInfo 0x513FE0/0x514038) and TOSWSoundEnvironment (0x514464) at their places;
  * TOSWSoundManager (.7, VMT 0x51461C): its per-category data is an anonymous array of an inline record (.8, no
    TypeInfo) and its category records a dynamic array (.9, TypeInfo 0x5145B0, element size 12, no element type:
    referenced by its InitTable entry 0x51468E and this body 0x515E69). The oracle numbers the dynamic array .9 only
    with one anonymous numbered type before it in the class: with the per-category element as an inline record (.8)
    the compile gives the native .9; as a named record or through a named array type it gives .8. Inline record:
    required by the native anonymous numbering, identical in the six builds checked (this game, the Cossacks 3 editor
    and the four above); its field names are not evidenced (owner decision Q-ANONM-1);
  * TOSWBSoundEmitter (.10, 0x514720) and TOSWSoundEmittersList (.11, 0x514824) in VMT order (their forward
    declarations take no number);
  * the typed constant of the five group names after the classes: its literals 'svgSFX'..'svgVoice'
    (0x5148C4..0x514914) follow TOSWSoundEmittersList's RTTI and precede the first routine, its cells are DATA
    0x8F5EB8..0x8F5ECB, another unit reads them through the imported-data cell 0x8FC78C (so the constant is in the
    interface), and the unit finalization 0x517080 finalizes exactly them (FinalizeArray(@0x8F5EB8,
    TypeInfo(String), 5)). Identifier not evidenced (descriptive name, owner decision Q-DATA9-1); value, type and
    placement are proved by the compile. It does not shift .9.

  TOSWSoundManager (InstanceSize 0x84): complete layout. The class has no published properties; offsets and widths
  from its constructor 0x51547C (round 70's accepted view: 08 := 1.0, the two emitter lists 20/24 created from
  TOSWSoundEmittersList's VMT self pointer 0x5147D8, 28 := 8, 2C := 44100, 30 := 10.0, 34/38/3C := 1.0, 44 := 0, each
  category 50 + 8 * n := 1.0 with the flags byte := 4, 78/7C := 1.0, category 0 := (False, 1.0)), the update 0x516748
  (4C counts down by the delta time and is reset to 1 / the Single at 30) and the accepted views of the manager's
  bodies (rounds 77, 79, 88, 131, 220 and 228: the listener 0C with AbsolutePosition 0x4CA428, the category record
  (Boolean, Single, emitter) read by 0x5165A8 and 0x5161D0); the names are those of the views, GLScene's
  TGLSoundManager or the offset (not evidenced). The category record's emitter is typed TOSWBSoundEmitter (the emitter
  list's items, round 228's view). The other classes are type stubs (owner decision Q-META6-1 A). Behavior and
  source-edit tests: pending. }

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, OSWScene;

type
  TOSWSoundVolumeGroup = (svgSFX, svgAmbient, svgMusic, svgInterface, svgVoice);
  TOSWSoundPlayingMode = (spmMute, spmPause, spmPlaying);
  TOSWSoundPlayingModes = set of TOSWSoundPlayingMode;

  TOSWBSoundEmitter = class;
  TOSWSoundEmittersList = class;

  TOSWDataSampleBase = class(TObject)
  end;

  TOSWSoundSample = class(TCollectionItem)
  end;

  TOSWSoundSamples = class(TCollection)
  end;

  TOSWSoundLibrary = class(TComponent)
  end;

  TOSWSoundSourceChange = (sscTransformation, sscSample, sscStatus);
  TOSWSoundSourceChanges = set of TOSWSoundSourceChange;

  TOSWBaseSoundSource = class(TCollectionItem)
  end;

  TOSWSoundSource = class(TOSWBaseSoundSource)
  end;

  TOSWSoundEnvironment = (seDefault, sePaddedCell, seRoom, seBathroom, seLivingRoom, seStoneroom, seAuditorium,
    seConcertHall, seCave, seArena, seHangar, seCarpetedHallway, seHallway, seStoneCorridor, seAlley, seForest,
    seCity, seMountains, seQuarry, sePlain, seParkingLot, seSewerPipe, seUnderWater, seDrugged, seDizzy,
    sePsychotic);

  { a category record (12 bytes; identifier and field names not evidenced) }
  TOSWSoundGroupInfo = record
    Enabled: Boolean;                            { 0 }
    Volume: Single;                              { 4 }
    Owner: TOSWBSoundEmitter;                    { 8 }
  end;

  TOSWSoundManager = class(TObject)
  private
    FActive: Boolean;                            { 04 }
    FMasterVolume: Single;                       { 08 }
    FListener: TOSWBaseSceneObject;              { 0C }
    FLastListenerPosition: TVector;              { 10 }
    FSources: TOSWSoundEmittersList;             { 20 }
    F24: TOSWSoundEmittersList;                  { 24 }
    FMaxChannels: Integer;                       { 28 }
    FOutputFrequency: Integer;                   { 2C }
    FUpdateFrequency: Single;                    { 30 }
    FDistanceFactor: Single;                     { 34 }
    FRollOffFactor: Single;                      { 38 }
    FDopplerFactor: Single;                      { 3C }
    FSoundEnvironment: TOSWSoundEnvironment;     { 40 }
    FLastUpdateTime: Single;                     { 44 }
    FLastDeltaTime: Single;                      { 48 }
    F4C: Single;                                 { 4C the update countdown }
    { inline record: required by the native anonymous numbering, identical in 5 builds; names not evidenced }
    FGroups: array[TOSWSoundVolumeGroup] of record
      Volume: Single;
      Mode: TOSWSoundPlayingModes;
    end;                                         { 50 }
    F78: Single;                                 { 78 }
    F7C: Single;                                 { 7C }
    FGroupInfo: array of TOSWSoundGroupInfo;     { 80 }
  public
    procedure sub_00515E40(N: Integer; const R: TOSWSoundGroupInfo);
  end;

  TOSWBSoundEmitter = class(TOSWBehaviour)
  end;

  TOSWSoundEmittersList = class(TPersistentObjectList)
  end;

const
  { the five group names (identifier not evidenced; value, type and placement proved by the compile, owner
    decision Q-DATA9-1) }
  VolumeGroupNames: array[TOSWSoundVolumeGroup] of string = ('svgSFX', 'svgAmbient', 'svgMusic', 'svgInterface',
    'svgVoice');

implementation

procedure TOSWSoundManager.sub_00515E40(N: Integer; const R: TOSWSoundGroupInfo);
begin
  if N > High(FGroupInfo) then
    SetLength(FGroupInfo, N + 1);
  FGroupInfo[N] := R;
end;

end.
