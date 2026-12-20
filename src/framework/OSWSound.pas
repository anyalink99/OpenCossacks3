unit OSWSound;

interface

uses Math, OSWSoundFileObjects, OSWPersistentClasses, Classes, OSWCollection, OSWGeometry, OSWScene, SysUtils, OSWMisc;

type

  TOSWBSoundEmitter = class;
  TOSWBaseSoundSource = class;
  TOSWSoundManager = class;

 TOSWSoundVolumeGroup = (svgSFX, svgAmbient, svgMusic, svgInterface, svgVoice); // @size $01
  TOSWSoundPlayingMode = (spmMute, spmPause, spmPlaying); // @size $01

  TOSWSoundPlayingModes = set of TOSWSoundPlayingMode; // @size $01
  TOSWSoundGroupOption = record // @size $08
    Volume: Single; // @offset $00
    Modes: TOSWSoundPlayingModes; // @offset $04
  end;
  TOSWSoundVolumeGroupArray = array[TOSWSoundVolumeGroup] of TOSWSoundGroupOption;
  TOSWEmitterStateFlag = (esfNormal, esfFadeIn, esfFadeOut); // @size $01

  TOSWSoundEmittersList = class;

  TOSWDataSampleBase = class(TObject) // @size $08
  public
    Sampling: TOSWSoundSampling; // @offset $04
    destructor Destroy; override; // @addr $51702C
    constructor Create; virtual; // @addr $516FEC @slot $00
    function IsStreamed: Boolean; virtual; // @addr $51705C @slot $04
    function DoStream(Channel: Integer): Boolean; virtual; // @addr $517060 @slot $08
  end;

  TOSWSoundSample = class(TCollectionItem) // @size $48
  public
    FName: AnsiString; // @offset $0C
    FPath: AnsiString; // @offset $10
    FDataSample: TOSWDataSampleBase; // @offset $14
    FDefSoundGroup: Integer; // @offset $18
    FDefPriority: Integer; // @offset $1C
    FDefVolume: Single; // @offset $20
    FDefMinDistance: Single; // @offset $24
    FDefMaxDistance: Single; // @offset $28
    FDefInsideConeAngle: Single; // @offset $2C
    FDefOutsideConeAngle: Single; // @offset $30
    FDefConeOutsideVolume: Single; // @offset $34
    FDefNbLoops: Integer; // @offset $38
    FDefFrequency: Integer; // @offset $3C
    FDefRandomOffset: Integer; // @offset $40
    FDefKillSndOutOfRad: Boolean; // @offset $44
    FRequested: Boolean; // @offset $45
    FVolumeGroup: TOSWSoundVolumeGroup; // @offset $46
    procedure SetFileName(FileName: AnsiString); // @addr $514ADC
    procedure SetDefRandomOffset(Value: Integer); // @addr $514C24
    procedure SetDataSample(Value: TOSWDataSampleBase); // @addr $514C80
    procedure SetLoaded(Value: Boolean); // @addr $514BE8
    constructor Create(Collection: TCollection); override; // @addr $514A34
    destructor Destroy; override; // @addr $514AAC
    procedure Assign(Source: TPersistent); override; // @addr $514B4C
    function GetLoaded: Boolean; // @addr $514BE0
    function GetDisplayName: AnsiString; override; // @addr $514C40
  published
    property Name: AnsiString read FName write FName;
    property Path: AnsiString read FPath write FPath;
    property Loaded: Boolean read GetLoaded write SetLoaded;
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
    property DefRandomOffset: Integer read FDefRandomOffset write SetDefRandomOffset default 0;
    property DataSample: TOSWDataSampleBase read FDataSample write SetDataSample;
    property Requested: Boolean read FRequested write FRequested;
    property VolumeGroup: TOSWSoundVolumeGroup read FVolumeGroup write FVolumeGroup;
  end;

  TOSWSoundSamples = class(TCollection) // @size $1C
  public
    FOwner: TComponent; // @offset $18
    function GetItems(Index: Integer): TOSWSoundSample; // @addr $514CE0
    function Add: TOSWSoundSample; // @addr $514CF4
    procedure ReloadSoundSamples; // @addr $514D60
    function GetByName(const AName: AnsiString): TOSWSoundSample; // @addr $514D0C
    constructor Create(AOwner: TComponent); // @addr $514C9C
    function GetOwner: TPersistent; override; // @addr $514CDC @dmt -1
  public
    procedure SetItems(Index: Integer; Value: TOSWSoundSample); // @unbound
    function FindItemID(ID: Integer): TOSWSoundSample; // @unbound
    function AddFile(const FileName: AnsiString; const SampleName: AnsiString): TOSWSoundSample; // @unbound
    procedure UnRequest; // @unbound
  end;

  TOSWSoundLibrary = class(TComponent) // @size $34
  public
    FSamples: TOSWSoundSamples; // @offset $30
    constructor Create(AOwner: TComponent); override; // @addr $514D9C @slot $2C
    destructor Destroy; override; // @addr $514DF0
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $514E2C @slot $10
    procedure SetSamples(Value: TOSWSoundSamples); // @addr $514E34
  published
    property Samples: TOSWSoundSamples read FSamples write SetSamples;
  end;

  TOSWSoundSourceChange = (sscTransformation, sscSample, sscStatus); // @size $01
  TOSWSoundSourceChanges = set of TOSWSoundSourceChange; // @size $01
  TOSWBaseSoundSource = class(TCollectionItem) // @size $58
  public
    FKillSndOutRad: Boolean; // @offset $0C
    FSample: TOSWSoundSample; // @offset $10
    FGroup: Integer; // @offset $14
    FPriority: Integer; // @offset $18
    FVolume: Single; // @offset $1C
    FMinDist: Single; // @offset $20
    FMaxDist: Single; // @offset $24
    FInsideConeAngle: Single; // @offset $28
    FOutsideConeAngle: Single; // @offset $2C
    FConeOutsideVolume: Single; // @offset $30
    FLibraryName: AnsiString; // @offset $34
    FLibrary: TOSWSoundLibrary; // @offset $38
    FSourceName: AnsiString; // @offset $3C
    FChanges: TOSWSoundSourceChanges; // @offset $40
    FLoops: Integer; // @offset $44
    FFrequency: Integer; // @offset $48
    FRadius: Single; // @offset $4C
    FMaxRadius: Single; // @offset $50
    FRandomOffset: Integer; // @offset $54
    function Sample: TOSWSoundSample; // @addr $5151E8
    procedure SetPriority(Value: Integer); // @addr $51521C
    procedure SetVolume(Value: Single); // @addr $515230
    procedure SetMinDistance(Value: Single); // @addr $51525C
    procedure SetMaxDistance(Value: Single); // @addr $515284
    procedure SetInsideConeAngle(Value: Single); // @addr $5152AC
    procedure SetOutsideConeAngle(Value: Single); // @addr $5152DC
    procedure SetConeOutsideVolume(Value: Single); // @addr $51530C
    function GetSoundLibrary: TOSWSoundLibrary; // @addr $51533C
    procedure SetSoundName(const Value: AnsiString); // @addr $515390
    procedure SetNbLoops(Value: Integer); // @addr $5153BC
    procedure SetFrequency(Value: Integer); // @addr $5153D0
    procedure SetVolumeRadius(Value: Single); // @addr $5153E4
    procedure SetMaxVolumeRadius(Value: Single); // @addr $51541C
    procedure SetKillSndOutOfRad(Value: Boolean); // @addr $515E20
    procedure SetRandomOffset(Value: Integer); // @addr $515E24
    procedure SetSoundLibrary(Value: TOSWSoundLibrary); // @addr $51535C
    constructor Create(Collection: TCollection); override; // @addr $514E44
    destructor Destroy; override; // @addr $514EDC
    function GetDisplayName: AnsiString; override; // @addr $514F04
    procedure Assign(Source: TPersistent); override; // @addr $514F3C
    procedure WriteToFiler(Writer: TWriter); // @addr $515040
    procedure ReadFromFiler(Reader: TReader); // @addr $515100
  published
    property SoundLibrary: TOSWSoundLibrary read GetSoundLibrary write SetSoundLibrary;
    property SoundLibraryName: AnsiString read FLibraryName;
    property SoundName: AnsiString read FSourceName write SetSoundName;
    property Volume: Single read FVolume write SetVolume;
    property KillSndOutOfRad: Boolean read FKillSndOutRad write SetKillSndOutOfRad;
    property NbLoops: Integer read FLoops write SetNbLoops default 1;
    property SoundGroup: Integer read FGroup write FGroup;
    property Priority: Integer read FPriority write SetPriority default 0;
    property MinDistance: Single read FMinDist write SetMinDistance;
    property MaxDistance: Single read FMaxDist write SetMaxDistance;
    property InsideConeAngle: Single read FInsideConeAngle write SetInsideConeAngle;
    property OutsideConeAngle: Single read FOutsideConeAngle write SetOutsideConeAngle;
    property ConeOutsideVolume: Single read FConeOutsideVolume write SetConeOutsideVolume;
    property Frequency: Integer read FFrequency write SetFrequency default -1;
    property VolumeRadius: Single read FRadius write SetVolumeRadius;
    property MaxVolumeRadius: Single read FMaxRadius write SetMaxVolumeRadius;
    property RandomOffset: Integer read FRandomOffset write SetRandomOffset;
  end;

  TOSWSoundSource = class(TOSWBaseSoundSource) // @size $58
  public
    destructor Destroy; override; // @addr $515454
  end;

  TOSWSoundSources = class(TCollection) // @size $1C
  protected
    Owner: TComponent; // @offset $18
    function GetOwner: TPersistent; override; // @unbound
    procedure SetItems(Index: Integer; const Value: TOSWSoundSource); // @unbound
    function GetItems(Index: Integer): TOSWSoundSource; // @unbound
    function Add: TOSWSoundSource; // @unbound
    function FindItemID(ID: Integer): TOSWSoundSource; // @unbound
  public
    constructor Create(AOwner: TComponent); // @unbound
    property Items[Index: Integer]: TOSWSoundSource read GetItems write SetItems; default;
  end;

  TOSWSoundEnvironment = (seDefault, sePaddedCell, seRoom, seBathroom, seLivingRoom,
    seStoneroom, seAuditorium, seConcertHall, seCave, seArena,
    seHangar, seCarpetedHallway, seHallway, seStoneCorridor, seAlley,
    seForest, seCity, seMountains, seQuarry, sePlain,
    seParkingLot, seSewerPipe, seUnderWater, seDrugged, seDizzy,
    sePsychotic); // @size $01

  TOSWSoundGroupInfo = record // @size $0C
    Enabled: Boolean; // @offset $00
    Power: Single; // @offset $04
    NearestEmitter: TOSWBSoundEmitter; // @offset $08
  end;


  TOSWSoundManager = class(TObject) // @size $84
  public
    FActive: Boolean; // @offset $04
    FMasterVolume: Single; // @offset $08
    FListenerHandle: TOSWBaseSceneObject; // @offset $0C
    FListenerPosition: TVector; // @offset $10
    FActiveEmitters: TOSWSoundEmittersList; // @offset $20
    FPendingEmitters: TOSWSoundEmittersList; // @offset $24
    FMaxChannels: Integer; // @offset $28
    FOutputFrequency: Integer; // @offset $2C
    FUpdateFrequency: Single; // @offset $30
    FDistanceFactor: Single; // @offset $34
    FRollOffFactor: Single; // @offset $38
    FDopplerFactor: Single; // @offset $3C
    FEnvironment: TOSWSoundEnvironment; // @offset $40
    FTime: Single; // @offset $44
    FDeltaTime: Single; // @offset $48
    FTimeUntilUpdate: Single; // @offset $4C
    FVolumeGroups: TOSWSoundVolumeGroupArray; // @offset $50
    FScaleFactor: Single; // @offset $78
    FHeightFactor: Single; // @offset $7C
    FGroups: array of TOSWSoundGroupInfo; // @offset $80
    function GetPlayingMode(Group: TOSWSoundVolumeGroup; Mode: TOSWSoundPlayingMode): Boolean; // @addr $5167B8
    procedure SetPlayingMode(Group: TOSWSoundVolumeGroup; Mode: TOSWSoundPlayingMode; Enabled: Boolean); // @addr $5167D8
    function GetInterfaceVolume: Single; // @addr $515720
    procedure SetInterfaceVolume(Value: Single); // @addr $51572C
    function GetAmbientVolume: Single; // @addr $515770
    function GetMusicVolume: Single; // @addr $51577C
    function GetSFXVolume: Single; // @addr $515788
    function GetVoiceVolume: Single; // @addr $515794
    procedure SetAmbientVolume(Value: Single); // @addr $5157A0
    procedure SetMusicVolume(Value: Single); // @addr $5157E4
    procedure SetSFXVolume(Value: Single); // @addr $515828
    procedure SetVoiceVolume(Value: Single); // @addr $51586C
    procedure SetMasterVolume(Value: Single); // @addr $515CB4
    procedure SetListener(Value: TOSWBaseSceneObject); // @addr $51603C
    procedure SetMaxChannels(Value: Integer); // @addr $515D00
    procedure SetOutputFrequency(Value: Integer); // @addr $515D18
    procedure SetUpdateFrequency(Value: Single); // @addr $515D34
    procedure SetDistanceFactor(Value: Single); // @addr $515D58
    procedure SetRollOffFactor(Value: Single); // @addr $515D8C
    procedure SetDopplerFactor(Value: Single); // @addr $515DC0
    procedure SetSoundEnvironment(Value: TOSWSoundEnvironment); // @addr $515E0C
    procedure SetSoundGroupInfo(Index: Integer; const Settings: TOSWSoundGroupInfo); // @addr $515E40
    destructor Destroy; override; // @addr $515590
    procedure SetActive(Value: Boolean); // @addr $51567C
    procedure OnPrepareSource(Emitter: TOSWBSoundEmitter; Channel: Integer); // @addr $515C80
    procedure OnReleaseSource(Emitter: TOSWBSoundEmitter); // @addr $515C98
    procedure ShutDownEmmiter(Emitter: TOSWBSoundEmitter); // @addr $516734
    procedure StopAllSources; // @addr $5166C4
    procedure DoShutDownSource(Emitter: TOSWBSoundEmitter); // @addr $515C48
    procedure UpdateSourcePosition(Emitter: TOSWBSoundEmitter); // @addr $515ABC
    procedure MuteSource(Emitter: TOSWBSoundEmitter; Enabled, MoveToPending: Boolean); // @addr $516054
    procedure PauseSource(Emitter: TOSWBSoundEmitter; Enabled, MoveToPending: Boolean); // @addr $51610C
    function DoActivate: Boolean; virtual; // @addr $5158B0 @slot $00
    procedure DoDeactivate; virtual; // @addr $5158B4 @slot $04
    procedure DoMute(Group: TOSWSoundVolumeGroup); virtual; // @addr $5158BC @slot $08
    procedure DoUnMute(Group: TOSWSoundVolumeGroup); virtual; // @addr $515968 @slot $0C
    procedure DoPause(Group: TOSWSoundVolumeGroup); virtual; // @addr $5159BC @slot $10
    procedure DoUnPause(Group: TOSWSoundVolumeGroup); virtual; // @addr $515A68 @slot $14
    procedure NotifyMasterVolumeChange; virtual; // @addr $516030 @slot $18
    procedure Notify3DFactorsChanged; virtual; // @addr $516034 @slot $1C
    procedure NotifyEnvironmentChanged; virtual; // @addr $516038 @slot $20
    procedure UpdateSource(Emitter: TOSWBSoundEmitter); virtual; // @addr $516040 @slot $24
    procedure ChangeSource(Emitter: TOSWBSoundEmitter); virtual; // @addr $516590 @slot $28
    procedure PrepareSource(Emitter: TOSWBSoundEmitter); virtual; // @addr $516594 @slot $2C
    procedure ReleaseSource(Emitter: TOSWBSoundEmitter); virtual; // @addr $51659C @slot $30
    procedure SetSourcePosition(Emitter: TOSWBSoundEmitter; Offset: Integer); virtual; // @addr $5161C8 @slot $34
    function GetSourcePosition(Emitter: TOSWBSoundEmitter): Integer; virtual; // @addr $5161C0 @slot $38
    function GetSourceLength(Emitter: TOSWBSoundEmitter): Integer; virtual; // @addr $5161C4 @slot $3C
    constructor Create; virtual; // @addr $51547C @slot $40
    function IsValidSample(Data: TOSWDataSampleBase): Boolean; virtual; // @addr $5161CC @slot $44
    procedure InitializeSample(Sample: TOSWSoundSample); virtual; // @addr $5165A4 @slot $48
    procedure UpdateSources; virtual; // @addr $5165A8 @slot $4C
    procedure DoProgress(const Times: TProgressTimes); virtual; // @addr $516748 @slot $50
    function CPUUsagePercent: Single; virtual; // @addr $516798 @slot $54
    function EAXSupported: Boolean; virtual; // @addr $5167A8 @slot $58
    function OggSupported: Boolean; virtual; // @addr $5167AC @slot $5C
    function VorbisSupported: Boolean; virtual; // @addr $5167B0 @slot $60
    function SizeOfStreamed: Integer; virtual; // @addr $5167B4 @slot $64
    procedure DoInitializeSource(Emitter: TOSWBSoundEmitter); // @addr $515B34
    function AddSound(Emitter: TOSWBSoundEmitter): Boolean; // @addr $5155D8
    procedure DoUpdateActiveSource(Index: Integer); // @addr $516304
    procedure DoUpdateWaitSource(Index: Integer; DeltaTime: Single); // @addr $51641C
    procedure DoUpdateSource(Index: Integer); // @addr $5161D0
    procedure ListenerCoordinates(var Position, Velocity, Direction, Up: TVector); // @addr $515E98
  public
    function StoreUpdateFrequency: Boolean; // @unbound
    function StoreDistanceFactor: Boolean; // @unbound
    function StoreRollOffFactor: Boolean; // @unbound
  end;

  TOSWBSoundEmitter = class(TOSWBehaviour) // @size $58
  public
    FEmitterID: Integer; // @offset $0C
    FManager: TOSWSoundManager; // @offset $10
    FPlaying: Boolean; // @offset $14
    FSource: TOSWBaseSoundSource; // @offset $18
    FChannel: Integer; // @offset $1C
    FSampleOffset: Integer; // @offset $20
    FLastTime: Double; // @offset $28
    FModes: TOSWSoundPlayingModes; // @offset $30
    FMute: Boolean; // @offset $31
    FPause: Boolean; // @offset $32
    FFadeTime: Single; // @offset $34
    FFadeVolume: Single; // @offset $38
    FFade: TOSWEmitterStateFlag; // @offset $3C
    FOnStart: TNotifyEvent; // @offset $40
    FOnStop: TNotifyEvent; // @offset $48
    FCurrentRange: Byte; // @offset $50
    FGroupAttenuation: Single; // @offset $54
    function GetPlaying: Boolean; // @addr $516980
    procedure SetPlaying(Value, Fading: Boolean; FadeTime: Single); // @addr $516B70
    procedure SetMute(Value: Boolean); // @addr $516C54
    procedure SetPause(Value: Boolean); // @addr $516C78
    constructor Create(AOwner: TOSWCollection); override; // @addr $516880
    procedure DoStartPlaying; // @addr $516FC4
    procedure DoStopPlaying; // @addr $516FD8
    destructor Destroy; override; // @addr $516914
    procedure Assign(Source: TPersistent); override; // @addr $516950
    procedure WriteToFiler(Writer: TWriter); override; // @addr $516984
    procedure ReadFromFiler(Reader: TReader); override; // @addr $5169B4
    procedure Loaded; override; // @addr $5169E4
    class function FriendlyName: AnsiString; override; // @addr $516A0C
    class function FriendlyDescription: AnsiString; override; // @addr $516A38
    class function UniqueItem: Boolean; override; // @addr $516A78
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $516A7C
    function IsStreamed: Boolean; // @addr $516F2C
    function DoStream: Boolean; // @addr $516F68
    function DataSample: TOSWDataSampleBase; // @addr $516FA4
    procedure DoProgressFade(DeltaTime: Double); // @addr $516A80
    function IsInSphere(const Listener: TVector): Boolean; // @addr $516C9C
    function UpdateVolume(const Listener: TVector; var Volume: Integer): Boolean; // @addr $516D1C
  public
    procedure SetSource(const Value: TOSWBaseSoundSource); // @unbound
  end;

  TOSWSMWaveOut = class(TOSWSoundManager) // @size $84
  public
    constructor Create; override; // @unbound
    destructor Destroy; override; // @unbound
    function DoActivate: Boolean; override; // @unbound
    procedure DoDeactivate; override; // @unbound
    procedure UpdateSource(Emitter: TOSWBSoundEmitter); override; // @unbound
  published
    property MaxChannels: Integer read FMaxChannels write SetMaxChannels default 4;
  end;

  TOSWSoundEmittersList = class(TPersistentObjectList) // @size $1C
  public
    property Capacity: Integer read FCapacity write SetCapacity;
    procedure Add(Emitter: TOSWBSoundEmitter); // @addr $517064
    function GetItems(Index: Integer): TOSWBSoundEmitter; // @addr $51706C
  end;



const
  cTOSWSoundVolumeGroup: array[TOSWSoundVolumeGroup] of AnsiString = ('svgSFX', 'svgAmbient', 'svgMusic', 'svgInterface', 'svgVoice'); // @addr $8F5EB8 @indirect $8FC78C

function ActiveSoundManager: TOSWSoundManager; // @addr $514920

function GetOrCreateSoundEmitter(Behaviours: TOSWBehaviours): TOSWBSoundEmitter; overload; // @addr $51497C
function GetOrCreateSoundEmitter(SceneObject: TOSWBaseSceneObject): TOSWBSoundEmitter; overload; // @unbound

function GetSoundLibraryByName(const Name: AnsiString): TOSWSoundLibrary; // @addr $514928

function GetOrCreateSoundEmitter(ID: Integer; SceneObject: TOSWBaseSceneObject): TOSWBSoundEmitter; overload; // @addr $5149B0 @identity GetOrCreateSoundEmitterByID

function AddNewSoundEmitter(Behaviours: TOSWBehaviours): TOSWBSoundEmitter; overload; // @addr $514A10

function AddNewSoundEmitter(SceneObject: TOSWBaseSceneObject): TOSWBSoundEmitter; overload; // @addr $514A20 @identity AddNewSoundEmitterForObject

var
  vVerboseOSWSMErrors: Boolean = False; // @addr $8F5ECC

implementation

uses OSWCrossPlatform;

var
  SoundLibraries: TList; // @addr $902F34
  SoundManager: TOSWSoundManager; // @addr $902F38

{ @routine $514920 ActiveSoundManager }
function ActiveSoundManager: TOSWSoundManager;
begin
  Result := SoundManager;
end;
{ @end $514920 }

{ @routine $514928 GetSoundLibraryByName }
function GetSoundLibraryByName(const Name: AnsiString): TOSWSoundLibrary;
var
  I: Integer;
begin
  Result := nil;
  if Assigned(SoundLibraries) then
    for I := 0 to SoundLibraries.Count - 1 do
      if TOSWSoundLibrary(SoundLibraries[I]).Name = Name then
      begin
        Result := TOSWSoundLibrary(SoundLibraries[I]);
        Break;
      end;
end;
{ @end $514928 }

{ @routine $51497C GetOrCreateSoundEmitter }
function GetOrCreateSoundEmitter(Behaviours: TOSWBehaviours): TOSWBSoundEmitter;
var
  Index: Integer;
begin
  Index := Behaviours.IndexOfClass(TOSWBSoundEmitter);
  if Index >= 0 then Result := TOSWBSoundEmitter(Behaviours.GetBehaviour(Index))
  else Result := TOSWBSoundEmitter.Create(Behaviours);
end;
{ @end $51497C }

function GetOrCreateSoundEmitter(SceneObject: TOSWBaseSceneObject): TOSWBSoundEmitter;
begin
  Result := GetOrCreateSoundEmitter(SceneObject.Behaviours);
end;

{ @routine $5149B0 GetOrCreateSoundEmitterByID }
function GetOrCreateSoundEmitter(ID: Integer; SceneObject: TOSWBaseSceneObject): TOSWBSoundEmitter; // @identity GetOrCreateSoundEmitterByID
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  Result := nil;
  for I := SceneObject.Behaviours.FCount - 1 downto 0 do
  begin
    Emitter := TOSWBSoundEmitter(SceneObject.Behaviours.GetBehaviour(I));
    if (Emitter is TOSWBSoundEmitter) and (Emitter.FEmitterID = ID) then
    begin
      Result := Emitter;
      Break;
    end;
  end;
  if not Assigned(Result) then
  begin
    Result := TOSWBSoundEmitter.Create(SceneObject.Behaviours);
    Result.FEmitterID := ID;
  end;
end;
{ @end $5149B0 }

{ @routine $514A10 AddNewSoundEmitter }
function AddNewSoundEmitter(Behaviours: TOSWBehaviours): TOSWBSoundEmitter;
begin
  Result := TOSWBSoundEmitter.Create(Behaviours);
end;
{ @end $514A10 }

{ @routine $514A20 AddNewSoundEmitterForObject }
function AddNewSoundEmitter(SceneObject: TOSWBaseSceneObject): TOSWBSoundEmitter; // @identity AddNewSoundEmitterForObject
begin
  Result := AddNewSoundEmitter(SceneObject.Behaviours);
end;
{ @end $514A20 }

{ @routine $514A34 TOSWSoundSample_Create }
constructor TOSWSoundSample.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FDefVolume := 1;
  FDefMinDistance := 1;
  FDefMaxDistance := 100;
  FDefInsideConeAngle := 360;
  FDefOutsideConeAngle := 360;
  FDefConeOutsideVolume := 0;
  FDataSample := nil;
  FDefKillSndOutOfRad := False;
  FDefRandomOffset := 0;
  FDefNbLoops := 1;
  FRequested := False;
end;
{ @end $514A34 }

{ @routine $514AAC TOSWSoundSample_Destroy }
destructor TOSWSoundSample.Destroy;
begin
  FDataSample.Free;
  inherited Destroy;
end;
{ @end $514AAC }

{ @routine $514ADC TOSWSoundSample_SetFileName }
procedure TOSWSoundSample.SetFileName(FileName: AnsiString);
begin
  FName := ExtractFileName(FileName);
  FPath := FileName;
end;
{ @end $514ADC }

{ @routine $514B4C TOSWSoundSample_Assign }
procedure TOSWSoundSample.Assign(Source: TPersistent);
begin
  if Source is TOSWSoundSample then
  begin
    FName := TOSWSoundSample(Source).FName;
    FPath := TOSWSoundSample(Source).FPath;
    FDefSoundGroup := TOSWSoundSample(Source).FDefSoundGroup;
    FDefPriority := TOSWSoundSample(Source).FDefPriority;
    FDefVolume := TOSWSoundSample(Source).FDefVolume;
    FDefMinDistance := TOSWSoundSample(Source).FDefMinDistance;
    FDefMaxDistance := TOSWSoundSample(Source).FDefMaxDistance;
    FDefInsideConeAngle := TOSWSoundSample(Source).FDefInsideConeAngle;
    FDefOutsideConeAngle := TOSWSoundSample(Source).FDefOutsideConeAngle;
    FDefConeOutsideVolume := TOSWSoundSample(Source).FDefConeOutsideVolume;
    FDefNbLoops := TOSWSoundSample(Source).FDefNbLoops;
    FDefFrequency := TOSWSoundSample(Source).FDefFrequency;
    FDefKillSndOutOfRad := TOSWSoundSample(Source).FDefKillSndOutOfRad;
    FDefRandomOffset := TOSWSoundSample(Source).FDefRandomOffset;
    FVolumeGroup := TOSWSoundSample(Source).FVolumeGroup;
    OSWCrossPlatform.FreeAndNil(FDataSample);
  end;
  inherited Destroy;
end;
{ @end $514B4C }

{ @routine $514BE0 TOSWSoundSample_GetLoaded }
function TOSWSoundSample.GetLoaded: Boolean;
begin
  Result := Assigned(FDataSample);
end;
{ @end $514BE0 }

{ @routine $514BE8 TOSWSoundSample_SetLoaded }
procedure TOSWSoundSample.SetLoaded(Value: Boolean);
begin
  if Value <> GetLoaded then
    if Value then
    begin
      if ActiveSoundManager <> nil then ActiveSoundManager.InitializeSample(Self);
      FRequested := True;
    end
    else SetDataSample(nil);
end;
{ @end $514BE8 }

{ @routine $514C24 TOSWSoundSample_SetDefRandomOffset }
procedure TOSWSoundSample.SetDefRandomOffset(Value: Integer);
begin
  if Value < 0 then
    FDefRandomOffset := 0
  else if Value > 100 then
    FDefRandomOffset := 100
  else
    FDefRandomOffset := Value;
end;
{ @end $514C24 }

{ @routine $514C40 TOSWSoundSample_GetDisplayName }
function TOSWSoundSample.GetDisplayName: AnsiString;
begin
  Result := Format('%s (empty)', [FName]);
end;
{ @end $514C40 }

{ @routine $514C80 TOSWSoundSample_SetDataSample }
procedure TOSWSoundSample.SetDataSample(Value: TOSWDataSampleBase);
begin
  if Value <> FDataSample then
  begin
    if FDataSample <> nil then
      FDataSample.Free;
    FDataSample := Value;
  end;
end;
{ @end $514C80 }

{ @routine $514C9C TOSWSoundSamples_Create }
constructor TOSWSoundSamples.Create(AOwner: TComponent);
begin
  FOwner := AOwner;
  inherited Create(TOSWSoundSample);
end;
{ @end $514C9C }

{ @routine $514CDC TOSWSoundSamples_GetOwner }
function TOSWSoundSamples.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $514CDC }

procedure TOSWSoundSamples.SetItems(Index: Integer; Value: TOSWSoundSample);
begin
  inherited Items[Index] := Value;
end;

{ @routine $514CE0 TOSWSoundSamples_GetItems }
function TOSWSoundSamples.GetItems(Index: Integer): TOSWSoundSample;
begin
  Result := TOSWSoundSample(inherited Items[Index]);
end;
{ @end $514CE0 }

{ @routine $514CF4 TOSWSoundSamples_Add }
function TOSWSoundSamples.Add: TOSWSoundSample;
begin
  Result := inherited Add as TOSWSoundSample;
end;
{ @end $514CF4 }

function TOSWSoundSamples.FindItemID(ID: Integer): TOSWSoundSample;
begin
  Result := inherited FindItemID(ID) as TOSWSoundSample;
end;

{ @routine $514D0C TOSWSoundSamples_GetByName }
function TOSWSoundSamples.GetByName(const AName: AnsiString): TOSWSoundSample;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to Count - 1 do
    if CompareText(GetItems(Index).FName, AName) = 0 then
    begin
      Result := GetItems(Index);
      Break;
    end;
end;
{ @end $514D0C }

function TOSWSoundSamples.AddFile(const FileName: AnsiString; const SampleName: AnsiString): TOSWSoundSample;
begin
  Result := Add;
  Result.SetFileName(FileName);
  if SampleName <> '' then Result.FName := SampleName;
end;

{ @routine $514D60 TOSWSoundSamples_ReloadSoundSamples }
procedure TOSWSoundSamples.ReloadSoundSamples;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    GetItems(I).SetLoaded(False);
    GetItems(I).FRequested := False;
  end;
end;
{ @end $514D60 }

procedure TOSWSoundSamples.UnRequest;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do GetItems(I).FRequested := False;
end;

{ @routine $514D9C TOSWSoundLibrary_Create }
constructor TOSWSoundLibrary.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSamples := TOSWSoundSamples.Create(Self);
  SoundLibraries.Add(Self);
end;
{ @end $514D9C }

{ @routine $514DF0 TOSWSoundLibrary_Destroy }
destructor TOSWSoundLibrary.Destroy;
begin
  SoundLibraries.Remove(Self);
  FSamples.Free;
  inherited Destroy;
end;
{ @end $514DF0 }

{ @routine $514E2C TOSWSoundLibrary_Notification }
procedure TOSWSoundLibrary.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
end;
{ @end $514E2C }

{ @routine $514E34 TOSWSoundLibrary_SetSamples }
procedure TOSWSoundLibrary.SetSamples(Value: TOSWSoundSamples);
begin
  FSamples.Assign(Value);
end;
{ @end $514E34 }

{ @routine $514E44 TOSWBaseSoundSource_Create }
constructor TOSWBaseSoundSource.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FChanges := [sscTransformation, sscSample, sscStatus];
  FMinDist := 1;
  FMaxDist := 100;
  FInsideConeAngle := 360;
  FOutsideConeAngle := 360;
  FConeOutsideVolume := 0;
  FVolume := 1;
  FLoops := 1;
  FFrequency := -1;
  FRadius := 1;
  FMaxRadius := 0.1;
  FSample := nil;
  FRandomOffset := 0;
  { The original constructor clears this flag twice. }
  FKillSndOutRad := False;
  FKillSndOutRad := False;
end;
{ @end $514E44 }

{ @routine $514EDC TOSWBaseSoundSource_Destroy }
destructor TOSWBaseSoundSource.Destroy;
begin
  inherited Destroy;
end;
{ @end $514EDC }

{ @routine $514F04 TOSWBaseSoundSource_GetDisplayName }
function TOSWBaseSoundSource.GetDisplayName: AnsiString;
begin
  Result := Format('%s', [FSourceName]);
end;
{ @end $514F04 }

{ @routine $514F3C TOSWBaseSoundSource_Assign }
procedure TOSWBaseSoundSource.Assign(Source: TPersistent);
begin
  if Source is TOSWBaseSoundSource then
  begin
    FGroup := TOSWBaseSoundSource(Source).FGroup;
    FPriority := TOSWBaseSoundSource(Source).FPriority;
    FVolume := TOSWBaseSoundSource(Source).FVolume;
    FMinDist := TOSWBaseSoundSource(Source).FMinDist;
    FMaxDist := TOSWBaseSoundSource(Source).FMaxDist;
    FInsideConeAngle := TOSWBaseSoundSource(Source).FInsideConeAngle;
    FOutsideConeAngle := TOSWBaseSoundSource(Source).FOutsideConeAngle;
    FConeOutsideVolume := TOSWBaseSoundSource(Source).FConeOutsideVolume;
    FLibraryName := TOSWBaseSoundSource(Source).FLibraryName;
    FLibrary := TOSWBaseSoundSource(Source).FLibrary;
    FSourceName := TOSWBaseSoundSource(Source).FSourceName;
    FChanges := [sscTransformation, sscSample, sscStatus];
    FLoops := TOSWBaseSoundSource(Source).FLoops;
    FFrequency := TOSWBaseSoundSource(Source).FFrequency;
    FRadius := TOSWBaseSoundSource(Source).FRadius;
    FMaxRadius := TOSWBaseSoundSource(Source).FMaxRadius;
    FRandomOffset := TOSWBaseSoundSource(Source).FRandomOffset;
    FKillSndOutRad := TOSWBaseSoundSource(Source).FKillSndOutRad;
  end
  else if Source is TOSWSoundSample then
  begin
    FGroup := TOSWSoundSample(Source).FDefSoundGroup;
    FPriority := TOSWSoundSample(Source).FDefPriority;
    FVolume := TOSWSoundSample(Source).FDefVolume;
    FMinDist := TOSWSoundSample(Source).FDefMinDistance;
    FMaxDist := TOSWSoundSample(Source).FDefMaxDistance;
    FInsideConeAngle := TOSWSoundSample(Source).FDefInsideConeAngle;
    FOutsideConeAngle := TOSWSoundSample(Source).FDefOutsideConeAngle;
    FConeOutsideVolume := TOSWSoundSample(Source).FDefConeOutsideVolume;
    FLoops := TOSWSoundSample(Source).FDefNbLoops;
    FFrequency := TOSWSoundSample(Source).FDefFrequency;
    FRandomOffset := TOSWSoundSample(Source).FDefRandomOffset;
    FKillSndOutRad := TOSWSoundSample(Source).FDefKillSndOutOfRad;
  end
  else inherited Assign(Source);
end;
{ @end $514F3C }

{ @routine $515040 TOSWBaseSoundSource_WriteToFiler }
procedure TOSWBaseSoundSource.WriteToFiler(Writer: TWriter);
begin
  Writer.WriteInteger(0);
  Writer.WriteInteger(FPriority);
  Writer.WriteFloat(FVolume);
  Writer.WriteFloat(FMinDist);
  Writer.WriteFloat(FMaxDist);
  Writer.WriteFloat(FInsideConeAngle);
  Writer.WriteFloat(FOutsideConeAngle);
  Writer.WriteFloat(FConeOutsideVolume);
  if Assigned(FLibrary) then Writer.WriteString(FLibrary.Name)
  else Writer.WriteString(FLibraryName);
  Writer.WriteString(FSourceName);
  Writer.WriteInteger(FLoops);
  Writer.WriteBoolean(FKillSndOutRad);
end;
{ @end $515040 }

{ @routine $515100 TOSWBaseSoundSource_ReadFromFiler }
procedure TOSWBaseSoundSource.ReadFromFiler(Reader: TReader);
begin
  Reader.ReadInteger;
  FPriority := Reader.ReadInteger;
  FVolume := Reader.ReadFloat;
  FMinDist := Reader.ReadFloat;
  FMaxDist := Reader.ReadFloat;
  FInsideConeAngle := Reader.ReadFloat;
  FOutsideConeAngle := Reader.ReadFloat;
  FConeOutsideVolume := Reader.ReadFloat;
  FLibraryName := Reader.ReadString;
  FLibrary := nil;
  FSourceName := Reader.ReadString;
  FChanges := [sscTransformation, sscSample, sscStatus];
  FLoops := Reader.ReadInteger;
  FKillSndOutRad := Reader.ReadBoolean;
end;
{ @end $515100 }

{ @routine $5151E8 TOSWBaseSoundSource_Sample }
function TOSWBaseSoundSource.Sample: TOSWSoundSample;
begin
  if GetSoundLibrary <> nil then
  begin
    if not (FSample is TOSWSoundSample) then
      FSample := FLibrary.FSamples.GetByName(FSourceName);
  end
  else
    FSample := nil;
  Result := FSample;
end;
{ @end $5151E8 }

{ @routine $51521C TOSWBaseSoundSource_SetPriority }
procedure TOSWBaseSoundSource.SetPriority(Value: Integer);
begin
  if Value <> FPriority then
  begin
    FPriority := Value;
    Include(FChanges, sscStatus);
  end;
end;
{ @end $51521C }

{ @routine $515230 TOSWBaseSoundSource_SetVolume }
procedure TOSWBaseSoundSource.SetVolume(Value: Single);
begin
  if Value <> FVolume then
    FVolume := ClampValue(Value, 0, 1);
end;
{ @end $515230 }

{ @routine $51525C TOSWBaseSoundSource_SetMinDistance }
procedure TOSWBaseSoundSource.SetMinDistance(Value: Single);
begin
  if Value <> FMinDist then
  begin
    FMinDist := ClampValue(Value, 0);
    Include(FChanges, sscStatus);
  end;
end;
{ @end $51525C }

{ @routine $515284 TOSWBaseSoundSource_SetMaxDistance }
procedure TOSWBaseSoundSource.SetMaxDistance(Value: Single);
begin
  if Value <> FMaxDist then
  begin
    FMaxDist := ClampValue(Value, 0);
    Include(FChanges, sscStatus);
  end;
end;
{ @end $515284 }

{ @routine $5152AC TOSWBaseSoundSource_SetInsideConeAngle }
procedure TOSWBaseSoundSource.SetInsideConeAngle(Value: Single);
begin
  if Value <> FInsideConeAngle then
  begin
    FInsideConeAngle := ClampValue(Value, 0, 360);
    Include(FChanges, sscStatus);
  end;
end;
{ @end $5152AC }

{ @routine $5152DC TOSWBaseSoundSource_SetOutsideConeAngle }
procedure TOSWBaseSoundSource.SetOutsideConeAngle(Value: Single);
begin
  if Value <> FOutsideConeAngle then
  begin
    FOutsideConeAngle := ClampValue(Value, 0, 360);
    Include(FChanges, sscStatus);
  end;
end;
{ @end $5152DC }

{ @routine $51530C TOSWBaseSoundSource_SetConeOutsideVolume }
procedure TOSWBaseSoundSource.SetConeOutsideVolume(Value: Single);
begin
  if Value <> FConeOutsideVolume then
  begin
    FConeOutsideVolume := ClampValue(Value, 0, 1);
    Include(FChanges, sscStatus);
  end;
end;
{ @end $51530C }

{ @routine $51533C TOSWBaseSoundSource_GetSoundLibrary }
function TOSWBaseSoundSource.GetSoundLibrary: TOSWSoundLibrary;
begin
  if (FLibrary = nil) and (FLibraryName <> '') then FLibrary := GetSoundLibraryByName(FLibraryName);
  Result := FLibrary;
end;
{ @end $51533C }

{ @routine $51535C TOSWBaseSoundSource_SetSoundLibrary }
procedure TOSWBaseSoundSource.SetSoundLibrary(Value: TOSWSoundLibrary);
begin
  if Value <> FLibrary then
  begin
    FSample := nil;
    FLibrary := Value;
    if Assigned(FLibrary) then FLibraryName := FLibrary.Name
    else FLibraryName := '';
    Include(FChanges, sscSample);
  end;
end;
{ @end $51535C }

{ @routine $515390 TOSWBaseSoundSource_SetSoundName }
procedure TOSWBaseSoundSource.SetSoundName(const Value: AnsiString);
begin
  if not SameText(Value, FSourceName) then
  begin
    FSample := nil;
    FSourceName := Value;
    Include(FChanges, sscSample);
  end;
end;
{ @end $515390 }

{ @routine $5153BC TOSWBaseSoundSource_SetNbLoops }
procedure TOSWBaseSoundSource.SetNbLoops(Value: Integer);
begin
  if Value <> FLoops then
  begin
    FLoops := Value;
    Include(FChanges, sscStatus);
  end;
end;
{ @end $5153BC }

{ @routine $5153D0 TOSWBaseSoundSource_SetFrequency }
procedure TOSWBaseSoundSource.SetFrequency(Value: Integer);
begin
  if Value <> FFrequency then
  begin
    FFrequency := Value;
    Include(FChanges, sscStatus);
  end;
end;
{ @end $5153D0 }

{ @routine $5153E4 TOSWBaseSoundSource_SetVolumeRadius }
procedure TOSWBaseSoundSource.SetVolumeRadius(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if FRadius <> Value then
  begin
    FRadius := Value;
    Include(FChanges, sscStatus);
  end;
end;
{ @end $5153E4 }

{ @routine $51541C TOSWBaseSoundSource_SetMaxVolumeRadius }
procedure TOSWBaseSoundSource.SetMaxVolumeRadius(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if FMaxRadius <> Value then
  begin
    FMaxRadius := Value;
    Include(FChanges, sscStatus);
  end;
end;
{ @end $51541C }

{ @routine $515454 TOSWSoundSource_Destroy }
destructor TOSWSoundSource.Destroy;
begin
  inherited Destroy;
end;
{ @end $515454 }

constructor TOSWSoundSources.Create(AOwner: TComponent);
begin
  Owner := AOwner;
  inherited Create(TOSWSoundSource);
end;

function TOSWSoundSources.GetOwner: TPersistent;
begin
  Result := Owner;
end;

procedure TOSWSoundSources.SetItems(Index: Integer; const Value: TOSWSoundSource);
begin
  inherited Items[Index] := Value;
end;

function TOSWSoundSources.GetItems(Index: Integer): TOSWSoundSource;
begin
  Result := TOSWSoundSource(inherited Items[Index]);
end;

function TOSWSoundSources.Add: TOSWSoundSource;
begin
  Result := inherited Add as TOSWSoundSource;
end;

function TOSWSoundSources.FindItemID(ID: Integer): TOSWSoundSource;
begin
  Result := inherited FindItemID(ID) as TOSWSoundSource;
end;

{ @routine $51547C TOSWSoundManager_Create }
constructor TOSWSoundManager.Create;
var
  Settings: TOSWSoundGroupInfo;
begin
  inherited Create;
  Settings.Enabled := False;
  Settings.Power := 1;
  SetSoundGroupInfo(0, Settings);
  FActiveEmitters := TOSWSoundEmittersList.Create;
  FActiveEmitters.ReleaseStorageOnClear := False;
  FPendingEmitters := TOSWSoundEmittersList.Create;
  FPendingEmitters.ReleaseStorageOnClear := False;
  FMasterVolume := 1;
  FOutputFrequency := 44100;
  FMaxChannels := 8;
  FUpdateFrequency := 10;
  FTime := 0;
  FDistanceFactor := 1;
  FRollOffFactor := 1;
  FDopplerFactor := 1;
  FVolumeGroups[svgSFX].Volume := 1;
  FVolumeGroups[svgSFX].Modes := [spmPlaying];
  FVolumeGroups[svgAmbient].Volume := 1;
  FVolumeGroups[svgAmbient].Modes := [spmPlaying];
  FVolumeGroups[svgMusic].Volume := 1;
  FVolumeGroups[svgMusic].Modes := [spmPlaying];
  FVolumeGroups[svgInterface].Volume := 1;
  FVolumeGroups[svgInterface].Modes := [spmPlaying];
  FVolumeGroups[svgVoice].Volume := 1;
  FVolumeGroups[svgVoice].Modes := [spmPlaying];
  FScaleFactor := 1;
  FHeightFactor := 1;
end;
{ @end $51547C }

{ @routine $515590 TOSWSoundManager_Destroy }
destructor TOSWSoundManager.Destroy;
begin
  SetActive(False);
  SetListener(nil);
  FActiveEmitters.Free;
  FPendingEmitters.Free;
  inherited Destroy;
end;
{ @end $515590 }

{ @routine $5155D8 TOSWSoundManager_AddSound }
function TOSWSoundManager.AddSound(Emitter: TOSWBSoundEmitter): Boolean;
begin
  Result := False;
  if Assigned(Emitter) and not Emitter.FPlaying then
    if Emitter.IsInSphere(FListenerHandle.GetAbsolutePosition) or not Emitter.FSource.FKillSndOutRad then
    begin
      FPendingEmitters.Add(Emitter);
      Emitter.FManager := Self;
      Emitter.FPlaying := True;
      Emitter.FLastTime := FTime;
      if Emitter.FSource.Sample <> nil then
        Emitter.FModes := FVolumeGroups[Emitter.FSource.Sample.FVolumeGroup].Modes - [spmPlaying];
      Emitter.FSampleOffset := 0;
      Emitter.DoStartPlaying;
      DoUpdateWaitSource(FPendingEmitters.Count - 1, 0);
      Result := True;
    end;
end;
{ @end $5155D8 }

{ @routine $51567C TOSWSoundManager_SetActive }
procedure TOSWSoundManager.SetActive(Value: Boolean);
begin
  if FActive <> Value then
    if Value then
    begin
      FTimeUntilUpdate := 0;
      if Assigned(SoundManager) then SoundManager.SetActive(False);
      if DoActivate then
      begin
        FActive := True;
        SoundManager := Self;
      end;
    end
    else
      try
        StopAllSources;
        DoDeactivate;
      finally
        FActive := Value;
        SoundManager := nil;
      end;
end;
{ @end $51567C }

{ @routine $515720 TOSWSoundManager_GetInterfaceVolume }
function TOSWSoundManager.GetInterfaceVolume: Single;
begin
  Result := FVolumeGroups[svgInterface].Volume;
end;
{ @end $515720 }

{ @routine $51572C TOSWSoundManager_SetInterfaceVolume }
procedure TOSWSoundManager.SetInterfaceVolume(Value: Single);
begin
  if Value < 0 then
    Value := 0
  else
    if Value > 1 then
      Value := 1;
  FVolumeGroups[svgInterface].Volume := Value;
end;
{ @end $51572C }

{ @routine $515770 TOSWSoundManager_GetAmbientVolume }
function TOSWSoundManager.GetAmbientVolume: Single;
begin
  Result := FVolumeGroups[svgAmbient].Volume;
end;
{ @end $515770 }

{ @routine $51577C TOSWSoundManager_GetMusicVolume }
function TOSWSoundManager.GetMusicVolume: Single;
begin
  Result := FVolumeGroups[svgMusic].Volume;
end;
{ @end $51577C }

{ @routine $515788 TOSWSoundManager_GetSFXVolume }
function TOSWSoundManager.GetSFXVolume: Single;
begin
  Result := FVolumeGroups[svgSFX].Volume;
end;
{ @end $515788 }

{ @routine $515794 TOSWSoundManager_GetVoiceVolume }
function TOSWSoundManager.GetVoiceVolume: Single;
begin
  Result := FVolumeGroups[svgVoice].Volume;
end;
{ @end $515794 }

{ @routine $5157A0 TOSWSoundManager_SetAmbientVolume }
procedure TOSWSoundManager.SetAmbientVolume(Value: Single);
begin
  if Value < 0 then
    Value := 0
  else
    if Value > 1 then
      Value := 1;
  FVolumeGroups[svgAmbient].Volume := Value;
end;
{ @end $5157A0 }

{ @routine $5157E4 TOSWSoundManager_SetMusicVolume }
procedure TOSWSoundManager.SetMusicVolume(Value: Single);
begin
  if Value < 0 then
    Value := 0
  else
    if Value > 1 then
      Value := 1;
  FVolumeGroups[svgMusic].Volume := Value;
end;
{ @end $5157E4 }

{ @routine $515828 TOSWSoundManager_SetSFXVolume }
procedure TOSWSoundManager.SetSFXVolume(Value: Single);
begin
  if Value < 0 then
    Value := 0
  else
    if Value > 1 then
      Value := 1;
  FVolumeGroups[svgSFX].Volume := Value;
end;
{ @end $515828 }

{ @routine $51586C TOSWSoundManager_SetVoiceVolume }
procedure TOSWSoundManager.SetVoiceVolume(Value: Single);
begin
  if Value < 0 then
    Value := 0
  else
    if Value > 1 then
      Value := 1;
  FVolumeGroups[svgVoice].Volume := Value;
end;
{ @end $51586C }

{ @routine $5158B0 TOSWSoundManager_DoActivate }
function TOSWSoundManager.DoActivate: Boolean;
begin
  Result := True;
end;
{ @end $5158B0 }

{ @routine $5158B4 TOSWSoundManager_DoDeactivate }
procedure TOSWSoundManager.DoDeactivate;
begin
  StopAllSources;
end;
{ @end $5158B4 }

{ @routine $5158BC TOSWSoundManager_DoMute }
procedure TOSWSoundManager.DoMute(Group: TOSWSoundVolumeGroup);
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  if FPendingEmitters.Count + FActiveEmitters.Count > FPendingEmitters.Capacity then
    FPendingEmitters.Capacity := FPendingEmitters.Count + FActiveEmitters.Count + 1;
  for I := FPendingEmitters.Count - 1 downto 0 do
  begin
    Emitter := FPendingEmitters.GetItems(I);
    if (Emitter.FSource.Sample <> nil) and (Emitter.FSource.Sample.FVolumeGroup = Group) then
      MuteSource(Emitter, True, True);
  end;
  for I := FActiveEmitters.Count - 1 downto 0 do
  begin
    Emitter := FActiveEmitters.GetItems(I);
    if (Emitter.FSource.Sample <> nil) and (Emitter.FSource.Sample.FVolumeGroup = Group) then
      MuteSource(Emitter, True, True);
  end;
end;
{ @end $5158BC }

{ @routine $515968 TOSWSoundManager_DoUnMute }
procedure TOSWSoundManager.DoUnMute(Group: TOSWSoundVolumeGroup);
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  for I := FPendingEmitters.Count - 1 downto 0 do
  begin
    Emitter := FPendingEmitters.GetItems(I);
    if (Emitter.FSource.Sample <> nil) and (Emitter.FSource.Sample.FVolumeGroup = Group) then
      MuteSource(Emitter, False, False);
  end;
end;
{ @end $515968 }

{ @routine $5159BC TOSWSoundManager_DoPause }
procedure TOSWSoundManager.DoPause(Group: TOSWSoundVolumeGroup);
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  if FPendingEmitters.Count + FActiveEmitters.Count > FPendingEmitters.Capacity then
    FPendingEmitters.Capacity := FPendingEmitters.Count + FActiveEmitters.Count + 1;
  for I := FPendingEmitters.Count - 1 downto 0 do
  begin
    Emitter := FPendingEmitters.GetItems(I);
    if (Emitter.FSource.Sample <> nil) and (Emitter.FSource.Sample.FVolumeGroup = Group) then
      PauseSource(Emitter, True, True);
  end;
  for I := FActiveEmitters.Count - 1 downto 0 do
  begin
    Emitter := FActiveEmitters.GetItems(I);
    if (Emitter.FSource.Sample <> nil) and (Emitter.FSource.Sample.FVolumeGroup = Group) then
      PauseSource(Emitter, True, True);
  end;
end;
{ @end $5159BC }

{ @routine $515A68 TOSWSoundManager_DoUnPause }
procedure TOSWSoundManager.DoUnPause(Group: TOSWSoundVolumeGroup);
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  for I := FPendingEmitters.Count - 1 downto 0 do
  begin
    Emitter := FPendingEmitters.GetItems(I);
    if (Emitter.FSource.Sample <> nil) and (Emitter.FSource.Sample.FVolumeGroup = Group) then
      PauseSource(Emitter, False, False);
  end;
end;
{ @end $515A68 }

{ @routine $515ABC TOSWSoundManager_UpdateSourcePosition }
procedure TOSWSoundManager.UpdateSourcePosition(Emitter: TOSWBSoundEmitter);
var
  Sample: TOSWSoundSample;
  Sampling: TOSWSoundSampling;
  Frequency: Integer;
begin
  if spmPause in Emitter.FModes then Emitter.FLastTime := FTime
  else
  begin
    Sample := Emitter.FSource.Sample;
    if Assigned(Sample) and Assigned(Sample.FDataSample) then
    begin
      Sampling := Sample.FDataSample.Sampling;
      if Emitter.FSource.FFrequency < 0 then Frequency := Sampling.Frequency
      else if Emitter.FSource.FFrequency < 100 then Frequency := Sampling.Frequency
      else Frequency := Emitter.FSource.FFrequency;
      Emitter.FSampleOffset := Round(Emitter.FSampleOffset + (FTime - Emitter.FLastTime) * Frequency);
      Emitter.FLastTime := FTime;
    end;
  end;
end;
{ @end $515ABC }

{ @routine $515B34 TOSWSoundManager_DoInitializeSource }
procedure TOSWSoundManager.DoInitializeSource(Emitter: TOSWBSoundEmitter);
var
  Sample: TOSWSoundSample;
begin
  Sample := Emitter.FSource.Sample;
  if Assigned(Sample) then
  begin
    if IsValidSample(Sample.FDataSample) then
    begin
      if spmPause in FVolumeGroups[Sample.FVolumeGroup].Modes then PauseSource(Emitter, True, True);
      if spmMute in FVolumeGroups[Sample.FVolumeGroup].Modes then MuteSource(Emitter, True, True);
      if [spmMute, spmPause] * Emitter.FModes <> [] then Exit;
      PrepareSource(Emitter);
      if spmPlaying in Emitter.FModes then
      begin
        if Emitter.FSource.FRandomOffset > 0 then
          Emitter.FSampleOffset := Random(Round(GetSourceLength(Emitter) * Emitter.FSource.FRandomOffset / 100));
        Include(Emitter.FSource.FChanges, sscStatus);
        FPendingEmitters.Remove(Emitter);
        FActiveEmitters.Add(Emitter);
        SetSourcePosition(Emitter, Emitter.FSampleOffset);
        Emitter.FSource.FChanges := [];
        ChangeSource(Emitter);
        Exit;
      end;
    end;
    DoShutDownSource(Emitter);
  end;
end;
{ @end $515B34 }

{ @routine $515C48 TOSWSoundManager_DoShutDownSource }
procedure TOSWSoundManager.DoShutDownSource(Emitter: TOSWBSoundEmitter);
begin
  if spmPlaying in Emitter.FModes then
  begin
    ReleaseSource(Emitter);
    FActiveEmitters.Remove(Emitter);
  end
  else FPendingEmitters.Remove(Emitter);
  ShutDownEmmiter(Emitter);
end;
{ @end $515C48 }

{ @routine $515C80 TOSWSoundManager_OnPrepareSource }
procedure TOSWSoundManager.OnPrepareSource(Emitter: TOSWBSoundEmitter; Channel: Integer);
begin
  Emitter.FChannel := Channel;
  Emitter.FModes := Emitter.FModes + [spmPlaying];
end;
{ @end $515C80 }

{ @routine $515C98 TOSWSoundManager_OnReleaseSource }
procedure TOSWSoundManager.OnReleaseSource(Emitter: TOSWBSoundEmitter);
begin
  Emitter.FChannel := 0;
  Emitter.FModes := Emitter.FModes - [spmPlaying];
end;
{ @end $515C98 }

{ @routine $515CB4 TOSWSoundManager_SetMasterVolume }
procedure TOSWSoundManager.SetMasterVolume(Value: Single);
begin
  if Value < 0 then FMasterVolume := 0
  else if Value > 1 then FMasterVolume := 1
  else FMasterVolume := Value;
  NotifyMasterVolumeChange;
end;
{ @end $515CB4 }

{ @routine $515D00 TOSWSoundManager_SetMaxChannels }
procedure TOSWSoundManager.SetMaxChannels(Value: Integer);
begin
  if Value <> FMaxChannels then
    if Value < 1 then FMaxChannels := 1
    else FMaxChannels := Value;
end;
{ @end $515D00 }

{ @routine $515D18 TOSWSoundManager_SetOutputFrequency }
procedure TOSWSoundManager.SetOutputFrequency(Value: Integer);
begin
  if Value <> FOutputFrequency then
    if Value < 11025 then FOutputFrequency := 11025
    else FOutputFrequency := Value;
end;
{ @end $515D18 }

{ @routine $515D34 TOSWSoundManager_SetUpdateFrequency }
procedure TOSWSoundManager.SetUpdateFrequency(Value: Single);
begin
  FUpdateFrequency := ClampValue(Value, 1, 60);
end;
{ @end $515D34 }

function TOSWSoundManager.StoreUpdateFrequency: Boolean;
begin
  Result := FUpdateFrequency <> 10;
end;

{ @routine $515D58 TOSWSoundManager_SetDistanceFactor }
procedure TOSWSoundManager.SetDistanceFactor(Value: Single);
begin
  if Value <= 0 then FDistanceFactor := 1
  else FDistanceFactor := Value;
  Notify3DFactorsChanged;
end;
{ @end $515D58 }

function TOSWSoundManager.StoreDistanceFactor: Boolean;
begin
  Result := FDistanceFactor <> 1;
end;

{ @routine $515D8C TOSWSoundManager_SetRollOffFactor }
procedure TOSWSoundManager.SetRollOffFactor(Value: Single);
begin
  if Value <= 0 then FRollOffFactor := 1
  else FRollOffFactor := Value;
  Notify3DFactorsChanged;
end;
{ @end $515D8C }

function TOSWSoundManager.StoreRollOffFactor: Boolean;
begin
  Result := FRollOffFactor <> 1;
end;

{ @routine $515DC0 TOSWSoundManager_SetDopplerFactor }
procedure TOSWSoundManager.SetDopplerFactor(Value: Single);
begin
  if Value < 0 then FDopplerFactor := 0
  else if Value > 10 then FDopplerFactor := 10
  else FDopplerFactor := Value;
  Notify3DFactorsChanged;
end;
{ @end $515DC0 }

{ @routine $515E0C TOSWSoundManager_SetSoundEnvironment }
procedure TOSWSoundManager.SetSoundEnvironment(Value: TOSWSoundEnvironment);
begin
  if FEnvironment <> Value then
  begin
    FEnvironment := Value;
    NotifyEnvironmentChanged;
  end;
end;
{ @end $515E0C }

{ @routine $515E20 TOSWBaseSoundSource_SetKillSndOutOfRad }
procedure TOSWBaseSoundSource.SetKillSndOutOfRad(Value: Boolean);
begin
  FKillSndOutRad := Value;
end;
{ @end $515E20 }

{ @routine $515E24 TOSWBaseSoundSource_SetRandomOffset }
procedure TOSWBaseSoundSource.SetRandomOffset(Value: Integer);
begin
  if Value < 0 then
    FRandomOffset := 0
  else
    if Value > 100 then
      FRandomOffset := 100
    else
      FRandomOffset := Value;
end;
{ @end $515E24 }

{ @routine $515E40 TOSWSoundManager_SetSoundGroupInfo }
procedure TOSWSoundManager.SetSoundGroupInfo(Index: Integer; const Settings: TOSWSoundGroupInfo);
begin
  if Index > High(FGroups) then SetLength(FGroups, Index + 1);
  FGroups[Index] := Settings;
end;
{ @end $515E40 }

{ @routine $515E98 TOSWSoundManager_ListenerCoordinates }
procedure TOSWSoundManager.ListenerCoordinates(var Position, Velocity, Direction, Up: TVector);
var
  Right: TVector;
begin
  if Assigned(FListenerHandle) then
  begin
    Position := FListenerHandle.GetAbsolutePosition;
    Velocity := NullHmgVector;
    FListenerPosition := Position;
    if (FListenerHandle is TOSWCamera) and Assigned(TOSWCamera(FListenerHandle).TargetObject) then
    begin
      Direction := TOSWCamera(FListenerHandle).AbsoluteVectorToTarget;
      Right := VectorCrossProduct(Direction, FListenerHandle.FUp.FCoords);
      if VectorLength(Right) < 1e-5 then
      begin
        Right := VectorCrossProduct(ZHmgVector, FListenerHandle.FUp.FCoords);
        if VectorLength(Right) < 1e-5 then Right := VectorCrossProduct(XHmgVector, FListenerHandle.FUp.FCoords);
      end;
      Up := VectorCrossProduct(Right, Direction);
      NormalizeVector(Up);
    end
    else
    begin
      Direction := FListenerHandle.AbsoluteZVector;
      Up := FListenerHandle.AbsoluteYVector;
    end;
  end
  else
  begin
    Position := NullHmgPoint;
    Velocity := NullHmgVector;
    Direction := ZHmgVector;
    Up := YHmgVector;
  end;
end;
{ @end $515E98 }

{ @routine $516030 TOSWSoundManager_NotifyMasterVolumeChange }
procedure TOSWSoundManager.NotifyMasterVolumeChange;
begin
end;
{ @end $516030 }

{ @routine $516034 TOSWSoundManager_Notify3DFactorsChanged }
procedure TOSWSoundManager.Notify3DFactorsChanged;
begin
end;
{ @end $516034 }

{ @routine $516038 TOSWSoundManager_NotifyEnvironmentChanged }
procedure TOSWSoundManager.NotifyEnvironmentChanged;
begin
end;
{ @end $516038 }

{ @routine $51603C TOSWSoundManager_SetListener }
procedure TOSWSoundManager.SetListener(Value: TOSWBaseSceneObject);
begin
  FListenerHandle := Value;
end;
{ @end $51603C }

{ @routine $516040 TOSWSoundManager_UpdateSource }
procedure TOSWSoundManager.UpdateSource(Emitter: TOSWBSoundEmitter);
begin
  Emitter.FSource.FChanges := [];
end;
{ @end $516040 }

{ @routine $516054 TOSWSoundManager_MuteSource }
procedure TOSWSoundManager.MuteSource(Emitter: TOSWBSoundEmitter; Enabled, MoveToPending: Boolean);
begin
  if Enabled then
  begin
    if not (spmMute in Emitter.FModes) then
    begin
      Emitter.FModes := Emitter.FModes + [spmMute];
      if spmPlaying in Emitter.FModes then
      begin
        Emitter.FSampleOffset := GetSourcePosition(Emitter);
        Emitter.FLastTime := FTime;
        ReleaseSource(Emitter);
        if MoveToPending then
        begin
          FActiveEmitters.Remove(Emitter);
          FPendingEmitters.Add(Emitter);
        end;
      end
      else UpdateSourcePosition(Emitter);
    end;
  end
  else if spmMute in Emitter.FModes then
  begin
    UpdateSourcePosition(Emitter);
    if not Emitter.FMute and ((Emitter.FSource.Sample = nil) or
       not (spmMute in FVolumeGroups[Emitter.FSource.Sample.FVolumeGroup].Modes)) then
      Emitter.FModes := Emitter.FModes - [spmMute];
  end;
end;
{ @end $516054 }

{ @routine $51610C TOSWSoundManager_PauseSource }
procedure TOSWSoundManager.PauseSource(Emitter: TOSWBSoundEmitter; Enabled, MoveToPending: Boolean);
begin
  if Enabled then
  begin
    if not (spmPause in Emitter.FModes) then
    begin
      if spmPlaying in Emitter.FModes then
      begin
        Emitter.FSampleOffset := GetSourcePosition(Emitter);
        Emitter.FLastTime := FTime;
        ReleaseSource(Emitter);
        if MoveToPending then
        begin
          FActiveEmitters.Remove(Emitter);
          FPendingEmitters.Add(Emitter);
        end;
      end
      else UpdateSourcePosition(Emitter);
      Emitter.FModes := Emitter.FModes + [spmPause];
    end;
  end
  else if spmPause in Emitter.FModes then
  begin
    if not Emitter.FPause and ((Emitter.FSource.Sample = nil) or
       not (spmPause in FVolumeGroups[Emitter.FSource.Sample.FVolumeGroup].Modes)) then
      Emitter.FModes := Emitter.FModes - [spmPause];
    Emitter.FLastTime := FTime;
  end;
end;
{ @end $51610C }

{ @routine $5161C0 TOSWSoundManager_GetSourcePosition }
function TOSWSoundManager.GetSourcePosition(Emitter: TOSWBSoundEmitter): Integer;
begin
  Result := 0;
end;
{ @end $5161C0 }

{ @routine $5161C4 TOSWSoundManager_GetSourceLength }
function TOSWSoundManager.GetSourceLength(Emitter: TOSWBSoundEmitter): Integer;
begin
  Result := 0;
end;
{ @end $5161C4 }

{ @routine $5161C8 TOSWSoundManager_SetSourcePosition }
procedure TOSWSoundManager.SetSourcePosition(Emitter: TOSWBSoundEmitter; Offset: Integer);
begin
end;
{ @end $5161C8 }

{ @routine $5161CC TOSWSoundManager_IsValidSample }
function TOSWSoundManager.IsValidSample(Data: TOSWDataSampleBase): Boolean;
begin
  Result := False;
end;
{ @end $5161CC }

{ @routine $5161D0 TOSWSoundManager_DoUpdateSource }
procedure TOSWSoundManager.DoUpdateSource(Index: Integer);
var
  Emitter: TOSWBSoundEmitter;
  NearestDistance, Distance: Single;
begin
  Emitter := FActiveEmitters.GetItems(Index);
  if (Emitter.FSource.FGroup < Length(FGroups)) and FGroups[Emitter.FSource.FGroup].Enabled then
  begin
    if FGroups[Emitter.FSource.FGroup].NearestEmitter = nil then Emitter.FGroupAttenuation := 1
    else
    begin
      NearestDistance := VectorDistance2(FListenerHandle.GetAbsolutePosition,
        FGroups[Emitter.FSource.FGroup].NearestEmitter.OwnerBaseSceneObject.GetAbsolutePosition);
      Distance := VectorDistance2(FListenerHandle.GetAbsolutePosition,
        Emitter.OwnerBaseSceneObject.GetAbsolutePosition);
      if NearestDistance < Distance then
        Emitter.FGroupAttenuation := Math.Power(NearestDistance / Distance, FGroups[Emitter.FSource.FGroup].Power)
      else Emitter.FGroupAttenuation := 1;
    end;
  end
  else Emitter.FGroupAttenuation := 1;
  UpdateSource(Emitter);
end;
{ @end $5161D0 }

{ @routine $516304 TOSWSoundManager_DoUpdateActiveSource }
procedure TOSWSoundManager.DoUpdateActiveSource(Index: Integer);
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := FActiveEmitters.GetItems(Index);
  Emitter.DoProgressFade(FDeltaTime);
  if not Emitter.GetPlaying then
  begin
    DoShutDownSource(Emitter);
    Exit;
  end;
  if not Emitter.IsInSphere(FListenerHandle.GetAbsolutePosition) then
  begin
    if Emitter.FSource.FKillSndOutRad then DoShutDownSource(Emitter)
    else
    begin
      Emitter.FSampleOffset := GetSourcePosition(Emitter);
      Emitter.FLastTime := FTime;
      ReleaseSource(Emitter);
      FActiveEmitters.Delete(Index);
      FPendingEmitters.Add(Emitter);
    end;
    Exit;
  end;
  if sscSample in Emitter.FSource.FChanges then
  begin
    Emitter.FSampleOffset := 0;
    Emitter.FLastTime := FTime;
    ReleaseSource(Emitter);
    FActiveEmitters.Delete(Index);
    FPendingEmitters.Add(Emitter);
    Emitter.FSource.FChanges := Emitter.FSource.FChanges - [sscSample];
    Exit;
  end;
  if sscStatus in Emitter.FSource.FChanges then
  begin
    Emitter.FSource.FChanges := TOSWBaseSoundSource(Emitter.FSource).FChanges - [sscStatus];
    ChangeSource(Emitter);
  end;
end;
{ @end $516304 }

{ @routine $51641C TOSWSoundManager_DoUpdateWaitSource }
procedure TOSWSoundManager.DoUpdateWaitSource(Index: Integer; DeltaTime: Single);
var
  I, Length: Integer;
  Sample: TOSWSoundSample;
  Emitter, Other: TOSWBSoundEmitter;
begin
  Emitter := FPendingEmitters.GetItems(Index);
  Emitter.DoProgressFade(DeltaTime);
  if not Emitter.GetPlaying then Exit;
  Sample := Emitter.FSource.Sample;
  if (Emitter.FModes <> []) or not Assigned(Sample) then Exit;
  if not IsValidSample(Sample.FDataSample) then InitializeSample(Sample);
  if not Emitter.IsInSphere(FListenerHandle.GetAbsolutePosition) then
  begin
    if Emitter.FSource.FKillSndOutRad then DoShutDownSource(Emitter);
    Exit;
  end;
  Length := GetSourceLength(Emitter);
  {$IFDEF FPC}
  { For non-looping one-shot SFX still waiting in FPendingEmitters (never played yet),
    never advance FSampleOffset into the middle/tail of the clip during heavy frame spikes:
    either drop stale one-shots that missed their playback window (>0.20s late), or play
    cleanly from the beginning (offset 0) instead of playing only the last 50ms tail! }
  if (Emitter.FSource.FLoops <= 1) and (Emitter.FSampleOffset = 0) then
  begin
    if (FTime - Emitter.FLastTime) > 0.20 then
    begin
      DoShutDownSource(Emitter);
      Exit;
    end;
    Emitter.FLastTime := FTime;
  end
  else
  {$ENDIF}
  UpdateSourcePosition(Emitter);
  if Emitter.FSampleOffset > Length then
  begin
    if Emitter.FSource.FLoops <= 1 then
    begin
      DoShutDownSource(Emitter);
      Exit;
    end;
    if Length <> 0 then Emitter.FSampleOffset := Emitter.FSampleOffset mod Length;
  end;
  if FActiveEmitters.Count >= FMaxChannels then
  begin
    if Emitter.FSource.FPriority <> 0 then
      for I := FActiveEmitters.Count - 1 downto 0 do
      begin
        Other := FActiveEmitters.GetItems(I);
        if Other.FSource.FPriority < Emitter.FSource.FPriority then
        begin
          Other.FSampleOffset := GetSourcePosition(Other);
          Other.FLastTime := FTime;
          ReleaseSource(Other);
          FActiveEmitters.Delete(I);
          FPendingEmitters.Add(Other);
          DoInitializeSource(Emitter);
          Break;
        end;
      end;
  end
  else DoInitializeSource(Emitter);
end;
{ @end $51641C }

{ @routine $516590 TOSWSoundManager_ChangeSource }
procedure TOSWSoundManager.ChangeSource(Emitter: TOSWBSoundEmitter);
begin
end;
{ @end $516590 }

{ @routine $516594 TOSWSoundManager_PrepareSource }
procedure TOSWSoundManager.PrepareSource(Emitter: TOSWBSoundEmitter);
begin
  OnPrepareSource(Emitter, 0);
end;
{ @end $516594 }

{ @routine $51659C TOSWSoundManager_ReleaseSource }
procedure TOSWSoundManager.ReleaseSource(Emitter: TOSWBSoundEmitter);
begin
  OnReleaseSource(Emitter);
end;
{ @end $51659C }

{ @routine $5165A4 TOSWSoundManager_InitializeSample }
procedure TOSWSoundManager.InitializeSample(Sample: TOSWSoundSample);
begin
end;
{ @end $5165A4 }

{ @routine $5165A8 TOSWSoundManager_UpdateSources }
procedure TOSWSoundManager.UpdateSources;
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
  J: Integer;
  Distance, NearestDistance: Single;
begin
  for I := FActiveEmitters.Count - 1 downto 0 do DoUpdateActiveSource(I);
  for I := FPendingEmitters.Count - 1 downto 0 do DoUpdateWaitSource(I, FDeltaTime);
  for I := High(FGroups) downto 0 do
  begin
    FGroups[I].NearestEmitter := nil;
    NearestDistance := 3.4e38;
    if FGroups[I].Enabled and (FListenerHandle <> nil) then
      for J := FActiveEmitters.Count - 1 downto 0 do
      begin
        Emitter := FActiveEmitters.GetItems(J);
        if (Emitter = nil) or (Emitter.FSource = nil) or (Emitter.FSource.FGroup <> I) or (Emitter.OwnerBaseSceneObject = nil) then Continue;
        Distance := VectorDistance2(FListenerHandle.GetAbsolutePosition,
          Emitter.OwnerBaseSceneObject.GetAbsolutePosition);
        if Distance < NearestDistance then
        begin
          FGroups[I].NearestEmitter := Emitter;
          NearestDistance := Distance;
        end;
      end;
  end;
  for I := FActiveEmitters.Count - 1 downto 0 do DoUpdateSource(I);
end;
{ @end $5165A8 }

{ @routine $5166C4 TOSWSoundManager_StopAllSources }
procedure TOSWSoundManager.StopAllSources;
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  for I := FActiveEmitters.Count - 1 downto 0 do
  begin
    Emitter := FActiveEmitters.GetItems(I);
    ReleaseSource(Emitter);
    ShutDownEmmiter(Emitter);
  end;
  for I := FPendingEmitters.Count - 1 downto 0 do
  begin
    Emitter := FPendingEmitters.GetItems(I);
    ShutDownEmmiter(Emitter);
  end;
  FActiveEmitters.Clear;
  FPendingEmitters.Clear;
end;
{ @end $5166C4 }

{ @routine $516734 TOSWSoundManager_ShutDownEmmiter }
procedure TOSWSoundManager.ShutDownEmmiter(Emitter: TOSWBSoundEmitter);
begin
  Emitter.FManager := nil;
  Emitter.FPlaying := False;
  Emitter.DoStopPlaying;
end;
{ @end $516734 }

{ @routine $516748 TOSWSoundManager_DoProgress }
procedure TOSWSoundManager.DoProgress(const Times: TProgressTimes);
begin
  if FActive then
  begin
    FTimeUntilUpdate := FTimeUntilUpdate - Times.DeltaTime;
    if FTimeUntilUpdate < 0 then
    begin
      FTimeUntilUpdate := 1 / FUpdateFrequency;
      FDeltaTime := Times.NewTime - FTime;
      FTime := Times.NewTime;
      UpdateSources;
    end;
  end;
end;
{ @end $516748 }

{ @routine $516798 TOSWSoundManager_CPUUsagePercent }
function TOSWSoundManager.CPUUsagePercent: Single;
begin
  Result := -1;
end;
{ @end $516798 }

{ @routine $5167A8 TOSWSoundManager_EAXSupported }
function TOSWSoundManager.EAXSupported: Boolean;
begin
  Result := False;
end;
{ @end $5167A8 }

{ @routine $5167AC TOSWSoundManager_OggSupported }
function TOSWSoundManager.OggSupported: Boolean;
begin
  Result := False;
end;
{ @end $5167AC }

{ @routine $5167B0 TOSWSoundManager_VorbisSupported }
function TOSWSoundManager.VorbisSupported: Boolean;
begin
  Result := False;
end;
{ @end $5167B0 }

{ @routine $5167B4 TOSWSoundManager_SizeOfStreamed }
function TOSWSoundManager.SizeOfStreamed: Integer;
begin
  Result := 0;
end;
{ @end $5167B4 }

{ @routine $5167B8 TOSWSoundManager_GetPlayingMode }
function TOSWSoundManager.GetPlayingMode(Group: TOSWSoundVolumeGroup; Mode: TOSWSoundPlayingMode): Boolean;
begin
  if Mode in FVolumeGroups[Group].Modes then Result := True
  else Result := False;
end;
{ @end $5167B8 }

{ @routine $5167D8 TOSWSoundManager_SetPlayingMode }
procedure TOSWSoundManager.SetPlayingMode(Group: TOSWSoundVolumeGroup; Mode: TOSWSoundPlayingMode; Enabled: Boolean);
begin
  if Enabled then
  begin
    if (Mode in FVolumeGroups[Group].Modes) = False then
    begin
      Include(FVolumeGroups[Group].Modes, Mode);
      if Mode = spmMute then DoMute(Group)
      else if Mode = spmPause then DoPause(Group);
    end;
  end
  else if Mode in FVolumeGroups[Group].Modes then
  begin
    Exclude(FVolumeGroups[Group].Modes, Mode);
    if Mode = spmMute then DoUnMute(Group)
    else if Mode = spmPause then DoUnPause(Group);
  end;
end;
{ @end $5167D8 }

{ @routine $516880 TOSWBSoundEmitter_Create }
constructor TOSWBSoundEmitter.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FFadeVolume := 1;
  FEmitterID := 0;
  FChannel := 0;
  FPlaying := False;
  FMute := False;
  FSampleOffset := 0;
  FModes := [];
  FLastTime := 0;
  FSource := TOSWSoundSource.Create(nil);
  FManager := nil;
  FOnStart := nil;
  FOnStop := nil;
  FCurrentRange := $FF;
end;
{ @end $516880 }

{ @routine $516914 TOSWBSoundEmitter_Destroy }
destructor TOSWBSoundEmitter.Destroy;
begin
  if Assigned(FManager) then FManager.DoShutDownSource(Self);
  FSource.Free;
  inherited Destroy;
end;
{ @end $516914 }

{ @routine $516950 TOSWBSoundEmitter_Assign }
procedure TOSWBSoundEmitter.Assign(Source: TPersistent);
begin
  if Source is TOSWBSoundEmitter then FSource.Assign(TOSWBSoundEmitter(Source).FSource);
  inherited Assign(Source);
end;
{ @end $516950 }

{ @routine $516980 TOSWBSoundEmitter_GetPlaying }
function TOSWBSoundEmitter.GetPlaying: Boolean;
begin
  Result := FPlaying;
end;
{ @end $516980 }

{ @routine $516984 TOSWBSoundEmitter_WriteToFiler }
procedure TOSWBSoundEmitter.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FSource.WriteToFiler(Writer);
  Writer.WriteBoolean(FPlaying);
end;
{ @end $516984 }

{ @routine $5169B4 TOSWBSoundEmitter_ReadFromFiler }
procedure TOSWBSoundEmitter.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FSource.ReadFromFiler(Reader);
  FPlaying := Reader.ReadBoolean;
end;
{ @end $5169B4 }

{ @routine $5169E4 TOSWBSoundEmitter_Loaded }
procedure TOSWBSoundEmitter.Loaded;
begin
  inherited Loaded;
  if not (csDesigning in OwnerBaseSceneObject.ComponentState) then SetPlaying(FPlaying, False, 0);
end;
{ @end $5169E4 }

{ @routine $516A0C TOSWBSoundEmitter_FriendlyName }
class function TOSWBSoundEmitter.FriendlyName: AnsiString;
begin
  Result := 'Sound Emitter';
end;
{ @end $516A0C }

{ @routine $516A38 TOSWBSoundEmitter_FriendlyDescription }
class function TOSWBSoundEmitter.FriendlyDescription: AnsiString;
begin
  Result := 'A simple sound emitter behaviour';
end;
{ @end $516A38 }

{ @routine $516A78 TOSWBSoundEmitter_UniqueItem }
class function TOSWBSoundEmitter.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $516A78 }

{ @routine $516A7C TOSWBSoundEmitter_DoProgress }
procedure TOSWBSoundEmitter.DoProgress(const ProgressTime: TProgressTimes);
begin
end;
{ @end $516A7C }

{ @routine $516A80 TOSWBSoundEmitter_DoProgressFade }
procedure TOSWBSoundEmitter.DoProgressFade(DeltaTime: Double);
var
  Step: Double;
begin
  if not FPause and FPlaying then
    case FFade of
      esfFadeIn:
        begin
          if FFadeTime > 0.01 then Step := DeltaTime / FFadeTime else Step := 1;
          FFadeVolume := FFadeVolume + Step;
          if FFadeVolume >= 1 then
          begin
            FFadeVolume := 1;
            FFade := esfNormal;
          end;
        end;
      esfFadeOut:
        begin
          if FFadeTime > 0.01 then Step := DeltaTime / FFadeTime else Step := 1;
          FFadeVolume := FFadeVolume - Step;
          if FFadeVolume <= 0 then
          begin
            FFadeVolume := 0;
            FFade := esfNormal;
            SetPlaying(False, False, 0);
          end;
        end;
    else
      FFadeVolume := 1;
    end;
end;
{ @end $516A80 }

procedure TOSWBSoundEmitter.SetSource(const Value: TOSWBaseSoundSource);
begin
  FSource.Assign(Value);
end;

{ @routine $516B70 TOSWBSoundEmitter_SetPlaying }
procedure TOSWBSoundEmitter.SetPlaying(Value, Fading: Boolean; FadeTime: Single);
begin
  if Value <> FPlaying then
    if Value then
    begin
      if ActiveSoundManager <> nil then
      begin
        if Fading then
        begin
          FFadeTime := Abs(FadeTime);
          FFadeVolume := 0;
          FFade := esfFadeIn;
        end
        else
        begin
          FFadeTime := 0;
          FFadeVolume := 1;
          FFade := esfNormal;
        end;
        FMute := False;
        FPause := False;
        ActiveSoundManager.AddSound(Self);
      end
      else if vVerboseOSWSMErrors then
        OSWCrossPlatform.InformationDlg('No Active Sound Manager.'#13#10'Make sure manager is created before emitter');
    end
    else if Fading then
    begin
      FFade := esfFadeOut;
      FFadeTime := Abs(FadeTime);
    end
    else FManager.DoShutDownSource(Self);
end;
{ @end $516B70 }

{ @routine $516C54 TOSWBSoundEmitter_SetMute }
procedure TOSWBSoundEmitter.SetMute(Value: Boolean);
begin
  if Value <> FMute then
  begin
    FMute := Value;
    if Assigned(FManager) then FManager.MuteSource(Self, FMute, True);
  end;
end;
{ @end $516C54 }

{ @routine $516C78 TOSWBSoundEmitter_SetPause }
procedure TOSWBSoundEmitter.SetPause(Value: Boolean);
begin
  if Value <> FPause then
  begin
    FPause := Value;
    if Assigned(FManager) then FManager.PauseSource(Self, FPause, True);
  end;
end;
{ @end $516C78 }

{ @routine $516C9C TOSWBSoundEmitter_IsInSphere }
function TOSWBSoundEmitter.IsInSphere(const Listener: TVector): Boolean;
var
  Distance, Radius: Single;
  Offset: TVector;
begin
  Result := False;
  if OwnerBaseSceneObject <> nil then
  begin
    Offset := VectorSubtract(Listener, OwnerBaseSceneObject.GetAbsolutePosition);
    if Assigned(FManager) then Offset[1] := Offset[1] * FManager.FHeightFactor;
    Distance := VectorNorm(Offset);
    Radius := FSource.FRadius * FSource.FRadius;
    Result := Distance <= Radius;
  end;
end;
{ @end $516C9C }

{ @routine $516D1C TOSWBSoundEmitter_UpdateVolume }
function TOSWBSoundEmitter.UpdateVolume(const Listener: TVector; var Volume: Integer): Boolean;
var
  Distance, Span: Single;
  Offset: TVector;
begin
  Volume := 0;
  Result := False;
  if OwnerBaseSceneObject <> nil then
  begin
    Offset := VectorSubtract(Listener, OwnerBaseSceneObject.GetAbsolutePosition);
    if Assigned(FManager) then Offset[1] := Offset[1] * FManager.FHeightFactor;
    Distance := VectorNorm(Offset);
    if Distance <= FSource.FRadius * FSource.FRadius then
    begin
      if Distance > EPSILON then Distance := Sqrt(Distance);
      if Distance <= FSource.FMaxRadius then
      begin
        if (FManager = nil) or (FSource.Sample = nil) then
          Volume := OSWGeometry.Round(FSource.FVolume * FFadeVolume * FCurrentRange * FGroupAttenuation)
        else
          Volume := OSWGeometry.Round(FSource.FVolume * FFadeVolume * FCurrentRange * FGroupAttenuation *
            FManager.FVolumeGroups[FSource.Sample.FVolumeGroup].Volume);
      end
      else
      begin
        Span := FSource.FRadius - FSource.FMaxRadius;
        if Span < 0 then Span := FSource.FRadius;
        Distance := Distance - FSource.FMaxRadius;
        Distance := Distance * Distance;
        Span := Span * Span;
        if (FManager = nil) or (FSource.Sample = nil) then
          Volume := OSWGeometry.Round((Span - Distance) / Span * FSource.FVolume * FFadeVolume * FCurrentRange * FGroupAttenuation)
        else
          Volume := OSWGeometry.Round((Span - Distance) / Span * FSource.FVolume * FFadeVolume * FCurrentRange * FGroupAttenuation *
            FManager.FVolumeGroups[FSource.Sample.FVolumeGroup].Volume);
      end;
      Result := True;
    end;
  end;
end;
{ @end $516D1C }

{ @routine $516F2C TOSWBSoundEmitter_IsStreamed }
function TOSWBSoundEmitter.IsStreamed: Boolean;
begin
  Result := (FSource.Sample <> nil) and (FSource.Sample.FDataSample <> nil) and
    FSource.Sample.FDataSample.IsStreamed;
end;
{ @end $516F2C }

{ @routine $516F68 TOSWBSoundEmitter_DoStream }
function TOSWBSoundEmitter.DoStream: Boolean;
begin
  Result := (FSource.Sample <> nil) and (FSource.Sample.FDataSample <> nil) and
    FSource.Sample.FDataSample.DoStream(FChannel);
end;
{ @end $516F68 }

{ @routine $516FA4 TOSWBSoundEmitter_DataSample }
function TOSWBSoundEmitter.DataSample: TOSWDataSampleBase;
begin
  if FSource.Sample <> nil then Result := FSource.Sample.FDataSample
  else Result := nil;
end;
{ @end $516FA4 }

{ @routine $516FC4 TOSWBSoundEmitter_DoStartPlaying }
procedure TOSWBSoundEmitter.DoStartPlaying;
begin
  if Assigned(FOnStart) then FOnStart(Self);
end;
{ @end $516FC4 }

{ @routine $516FD8 TOSWBSoundEmitter_DoStopPlaying }
procedure TOSWBSoundEmitter.DoStopPlaying;
begin
  if Assigned(FOnStop) then FOnStop(Self);
end;
{ @end $516FD8 }

constructor TOSWSMWaveOut.Create;
begin
  inherited Create;
  SetMaxChannels(4);
end;

destructor TOSWSMWaveOut.Destroy;
begin
  inherited Destroy;
end;

function TOSWSMWaveOut.DoActivate: Boolean;
begin
  Result := True;
end;

procedure TOSWSMWaveOut.DoDeactivate;
begin
end;

procedure TOSWSMWaveOut.UpdateSource(Emitter: TOSWBSoundEmitter);
begin
end;

{ @routine $516FEC TOSWDataSampleBase_Create }
constructor TOSWDataSampleBase.Create;
begin
  Sampling := TOSWSoundSampling.Create(nil);
end;
{ @end $516FEC }

{ @routine $51702C TOSWDataSampleBase_Destroy }
destructor TOSWDataSampleBase.Destroy;
begin
  Sampling.Free;
  inherited Destroy;
end;
{ @end $51702C }

{ @routine $51705C TOSWDataSampleBase_IsStreamed }
function TOSWDataSampleBase.IsStreamed: Boolean;
begin
  Result := False;
end;
{ @end $51705C }

{ @routine $517060 TOSWDataSampleBase_DoStream }
function TOSWDataSampleBase.DoStream(Channel: Integer): Boolean;
begin
  Result := False;
end;
{ @end $517060 }

{ @routine $517064 TOSWSoundEmittersList_Add }
procedure TOSWSoundEmittersList.Add(Emitter: TOSWBSoundEmitter);
begin
  inherited Add(Emitter);
end;
{ @end $517064 }

{ @routine $51706C TOSWSoundEmittersList_GetItems }
function TOSWSoundEmittersList.GetItems(Index: Integer): TOSWBSoundEmitter;
begin
  Result := TOSWBSoundEmitter(inherited Get(Index));
end;
{ @end $51706C }

// @unit-initialization $5170EC
// @unit-finalization $517080

initialization
  RegisterOSWCollectionItemClass(TOSWBSoundEmitter);
  SoundLibraries := TList.Create;
finalization
  UnregisterOSWCollectionItemClass(TOSWBSoundEmitter);
  if Assigned(SoundLibraries) then
  begin
    SoundLibraries.Free;
    SoundLibraries := nil;
  end;
end.
