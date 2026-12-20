unit OSWSound;
{$I oc3.inc}

{ Declarations of the native unit OSWSound (RTTI unit name). Fifth route (class-metadata-witness-5): the owner field
  is evidenced by the installed GetOwner override (dynamic: Result := [Self+18]); FOwner as in TOwnedCollection.
  Methods are outside this description. }

interface

uses Classes, OSWPersistentClasses, OSWSoundFileObjects, OSWVectorTypes, OSWScene;

type
  TOSWSoundManager = class;
  TOSWBSoundEmitter = class;

  TOSWSoundSamples = class(TCollection)
  private
    FOwner: TPersistent;
  end;

  TOSWSoundSourceChange = (sscTransformation, sscSample, sscStatus);
  TOSWSoundSourceChanges = set of TOSWSoundSourceChange;

  TOSWSoundLibrary = class(TComponent)
  private
    FSamples: TOSWSoundSamples;
    procedure dep_00514E34(Value: TOSWSoundSamples);
  published
    property Samples: TOSWSoundSamples read FSamples write dep_00514E34;
  end;

  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TOSWSoundEmittersList = class(TPersistentObjectList);

  { Eighth route: GLScene GLSound TGLBaseSoundSource as forked by OSW (field order of the game image); published
    properties from the RTTI (order and defaults of the native PropInfo records), method accessors bound to installed
    bodies; FTag (GLScene's manager tag), FSoundLibrary and FChanges from the installed routines of the class. }
  TOSWBaseSoundSource = class(TCollectionItem)
  private
    FKillSndOutOfRad: Boolean;
    FTag: Integer;
    FSoundGroup: Integer;
    FPriority: Integer;
    FVolume: Single;
    FMinDistance: Single;
    FMaxDistance: Single;
    FInsideConeAngle: Single;
    FOutsideConeAngle: Single;
    FConeOutsideVolume: Single;
    FSoundLibraryName: String;
    FSoundLibrary: TOSWSoundLibrary;
    FSoundName: String;
    FChanges: TOSWSoundSourceChanges;
    FNbLoops: Integer;
    FFrequency: Integer;
    FVolumeRadius: Single;
    FMaxVolumeRadius: Single;
    FRandomOffset: Integer;
    function dep_0051533C: TOSWSoundLibrary;
    procedure dep_0051535C(Value: TOSWSoundLibrary);
    procedure dep_00515390(const Value: String);
    procedure dep_00515230(Value: Single);
    procedure dep_0051525C(Value: Single);
    procedure dep_00515284(Value: Single);
    procedure dep_005152AC(Value: Single);
    procedure dep_005152DC(Value: Single);
    procedure dep_0051530C(Value: Single);
    procedure dep_005153E4(Value: Single);
    procedure dep_0051541C(Value: Single);
    procedure dep_00515E20(Value: Boolean);
    procedure dep_005153BC(Value: Integer);
    procedure dep_0051521C(Value: Integer);
    procedure dep_005153D0(Value: Integer);
    procedure dep_00515E24(Value: Integer);
  published
    property SoundLibrary: TOSWSoundLibrary read dep_0051533C write dep_0051535C;
    property SoundLibraryName: String read FSoundLibraryName;
    property SoundName: String read FSoundName write dep_00515390;
    property Volume: Single read FVolume write dep_00515230;
    property KillSndOutOfRad: Boolean read FKillSndOutOfRad write dep_00515E20;
    property NbLoops: Integer read FNbLoops write dep_005153BC default 1;
    property SoundGroup: Integer read FSoundGroup write FSoundGroup;
    property Priority: Integer read FPriority write dep_0051521C default 0;
    property MinDistance: Single read FMinDistance write dep_0051525C;
    property MaxDistance: Single read FMaxDistance write dep_00515284;
    property InsideConeAngle: Single read FInsideConeAngle write dep_005152AC;
    property OutsideConeAngle: Single read FOutsideConeAngle write dep_005152DC;
    property ConeOutsideVolume: Single read FConeOutsideVolume write dep_0051530C;
    property Frequency: Integer read FFrequency write dep_005153D0 default -1;
    property VolumeRadius: Single read FVolumeRadius write dep_005153E4;
    property MaxVolumeRadius: Single read FMaxVolumeRadius write dep_0051541C;
    property RandomOffset: Integer read FRandomOffset write dep_00515E24;
  end;

  { Eighth route: a sound source that adds no fields to TOSWBaseSoundSource (InstanceSize of its parent). }
  TOSWSoundSource = class(TOSWBaseSoundSource);

  { Eighth route (class-metadata-witness-8): IDR method prefix OSWSound; the installed constructor creates the
    sound sampling it stores. }
  TOSWDataSampleBase = class(TObject)
  private
    FSampling: TOSWSoundSampling;
  end;

  { Eighth route: the enumeration of the published VolumeGroup property (native TypeInfo, unit OSWSound). }
  TOSWSoundVolumeGroup = (svgSFX, svgAmbient, svgMusic, svgInterface, svgVoice);

  { Eighth route: own fields and published properties from the RTTI (property order and defaults of the native
    PropInfo records); the Loaded accessors and two setters are dep_<VA> boundaries of installed bodies. }
  TOSWSoundSample = class(TCollectionItem)
  private
    FName: String;
    FPath: String;
    FDataSample: TOSWDataSampleBase;
    FDefSoundGroup: Integer;
    FDefPriority: Integer;
    FDefVolume: Single;
    FDefMinDistance: Single;
    FDefMaxDistance: Single;
    FDefInsideConeAngle: Single;
    FDefOutsideConeAngle: Single;
    FDefConeOutsideVolume: Single;
    FDefNbLoops: Integer;
    FDefFrequency: Integer;
    FDefRandomOffset: Integer;
    FDefKillSndOutOfRad: Boolean;
    FRequested: Boolean;
    FVolumeGroup: TOSWSoundVolumeGroup;
    function dep_00514BE0: Boolean;
    procedure dep_00514BE8(Value: Boolean);
    procedure dep_00514C24(Value: Integer);
    procedure dep_00514C80(Value: TOSWDataSampleBase);
  published
    property Name: String read FName write FName;
    property Path: String read FPath write FPath;
    property Loaded: Boolean read dep_00514BE0 write dep_00514BE8;
    property DefSoundGroup: Integer read FDefSoundGroup write FDefSoundGroup default 0;
    property DefPriority: Integer read FDefPriority write FDefPriority default 0;
    property DefVolume: Single read FDefVolume write FDefVolume;
    property DefMinDistance: Single read FDefMinDistance write FDefMinDistance;
    property DefMaxDistance: Single read FDefMaxDistance write FDefMaxDistance;
    property DefInsideConeAngle: Single read FDefInsideConeAngle write FDefInsideConeAngle;
    property DefOutsideConeAngle: Single read FDefOutsideConeAngle write FDefOutsideConeAngle;
    property DefConeOutsideVolume: Single read FDefConeOutsideVolume write FDefConeOutsideVolume;
    property DefNbLoops: Integer read FDefNbLoops write FDefNbLoops default 1;
    property DefFrequency: Integer read FDefFrequency write FDefFrequency default -1;
    property DefKillSndOutOfRad: Boolean read FDefKillSndOutOfRad write FDefKillSndOutOfRad default False;
    property DefRandomOffset: Integer read FDefRandomOffset write dep_00514C24 default 0;
    property DataSample: TOSWDataSampleBase read FDataSample write dep_00514C80;
    property Requested: Boolean read FRequested write FRequested;
    property VolumeGroup: TOSWSoundVolumeGroup read FVolumeGroup write FVolumeGroup;
  end;

  { Thirty-second route (class-metadata-witness-32, META14): the sound manager TOSWSoundManager (IDR method prefix
    OSWSound), complete layout; names of the accepted OSWSound revision (GLScene TGLSoundManager) or descriptive,
    identifiers not evidenced (declarations.json: name_evidence). }
  TOSWSoundPlayingMode = (spmMute, spmPause, spmPlaying);  { no native TypeInfo; the accepted revision's names }
  TOSWSoundPlayingModes = set of TOSWSoundPlayingMode;
  { the sound environment enumeration (native TypeInfo 0x514464, unit OSWSound) }
  TOSWSoundEnvironment = (seDefault, sePaddedCell, seRoom, seBathroom, seLivingRoom, seStoneroom, seAuditorium, seConcertHall, seCave, seArena, seHangar, seCarpetedHallway, seHallway, seStoneCorridor, seAlley, seForest, seCity, seMountains, seQuarry, sePlain, seParkingLot, seSewerPipe, seUnderWater, seDrugged, seDizzy, sePsychotic);
  { a category record (12 bytes; identifier and member names of the accepted revision, not evidenced; the
    emitter member holds a TOSWBSoundEmitter, typed as its nearest declarable ancestor, B2) }
  TOSWSoundGroupInfo = record
    Enabled: Boolean;
    Volume: Single;
    Owner: TObject;
  end;

  TOSWSoundManager = class(TObject)
  private
    FActive: Boolean;                            { 04 }
    FMasterVolume: Single;                       { 08 }
    FListener: TOSWBaseSceneObject;              { 0C }
    FLastListenerPosition: TVector;              { 10 }
    FSources: TOSWSoundEmittersList;             { 20 }
    FPlayingSources: TOSWSoundEmittersList;      { 24 }
    FMaxChannels: Integer;                       { 28 }
    FOutputFrequency: Integer;                   { 2C }
    FUpdateFrequency: Single;                    { 30 }
    FDistanceFactor: Single;                     { 34 }
    FRollOffFactor: Single;                      { 38 }
    FDopplerFactor: Single;                      { 3C }
    FSoundEnvironment: TOSWSoundEnvironment;     { 40 }
    FLastUpdateTime: Single;                     { 44 }
    FLastDeltaTime: Single;                      { 48 }
    FUpdateCountdown: Single;                    { 4C }
    FGroups: array[TOSWSoundVolumeGroup] of record Volume: Single; Mode: TOSWSoundPlayingModes; end; { 50 }
    FPositionScale: Single;                      { 78 }
    FVerticalScale: Single;                      { 7C }
    FGroupInfo: array of TOSWSoundGroupInfo;     { 80 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TOSWBSoundEmitter = class(TOSWBehaviour)
  private
    FField0245: Integer; { 0C }
    FManager: TOSWSoundManager; { 10 }
    FPlaying: Boolean; { 14 }
    FSource: TOSWBaseSoundSource; { 18 }
    FChannel: Integer; { 1C }
    FField0714: Integer; { 20 }
    FLastTime: Double; { 28 }
    FModes: Byte; { 30 }
    FMute: Boolean; { 31 }
    FPause: Boolean; { 32 }
    FFadeTime: Single; { 34 }
    FField0276: Single; { 38 }
    FFade: Byte; { 3C }
    FOnStart: TNotifyEvent; { 40 }
    FOnStop: TNotifyEvent; { 48 }
    FCurrentRange: Byte; { 50 }
    FField0339: Single; { 54 }
  end;



implementation

procedure TOSWSoundLibrary.dep_00514E34(Value: TOSWSoundSamples); begin end;

function TOSWSoundSample.dep_00514BE0: Boolean; begin end;
procedure TOSWSoundSample.dep_00514BE8(Value: Boolean); begin end;
procedure TOSWSoundSample.dep_00514C24(Value: Integer); begin end;
procedure TOSWSoundSample.dep_00514C80(Value: TOSWDataSampleBase); begin end;

function TOSWBaseSoundSource.dep_0051533C: TOSWSoundLibrary; begin end;
procedure TOSWBaseSoundSource.dep_0051535C(Value: TOSWSoundLibrary); begin end;
procedure TOSWBaseSoundSource.dep_00515390(const Value: String); begin end;
procedure TOSWBaseSoundSource.dep_00515230(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_0051525C(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_00515284(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_005152AC(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_005152DC(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_0051530C(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_005153E4(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_0051541C(Value: Single); begin end;
procedure TOSWBaseSoundSource.dep_00515E20(Value: Boolean); begin end;
procedure TOSWBaseSoundSource.dep_005153BC(Value: Integer); begin end;
procedure TOSWBaseSoundSource.dep_0051521C(Value: Integer); begin end;
procedure TOSWBaseSoundSource.dep_005153D0(Value: Integer); begin end;
procedure TOSWBaseSoundSource.dep_00515E24(Value: Integer); begin end;

end.
