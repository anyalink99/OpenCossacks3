unit OSWSound;

{ Declarations of the native unit OSWSound (RTTI unit name). Fifth route (class-metadata-witness-5): the owner field
  is evidenced by the installed GetOwner override (dynamic: Result := [Self+18]); FOwner as in TOwnedCollection.
  Methods are outside this description. }

interface

uses Classes, OSWPersistentClasses, OSWSoundFileObjects;

type
  TOSWSoundSamples = class(TCollection)
  private
    FOwner: TPersistent;
  end;

type
  TOSWSoundSourceChange = (sscTransformation, sscSample, sscStatus);
  TOSWSoundSourceChanges = set of TOSWSoundSourceChange;

  TOSWSoundLibrary = class(TComponent)
  private
    FSamples: TOSWSoundSamples;
    procedure dep_00514E34(Value: TOSWSoundSamples);
  published
    property Samples: TOSWSoundSamples read FSamples write dep_00514E34;
  end;

type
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
