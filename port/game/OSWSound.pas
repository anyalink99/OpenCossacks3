unit OSWSound;
{$I oc3.inc}

{ Sound framework of the engine (a fork of the GLScene sound unit): sample libraries, sound sources, the abstract
  sound manager (volume groups with mute/pause/playing modes, priority channel allocation, listener) and the sound
  emitter behaviour. Ported from this repository's decomp/ recovery and the game binary (0x514920..0x5170EC).
  The source data streamed by TWriter/TReader (WriteToFiler/ReadFromFiler) keeps the original order and types. }

interface

uses
  Classes, SysUtils, Math, OC3Random, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWCollection, OSWMisc,
  OSWSoundFileObjects, OSWScene;

type
  TOSWSoundManager = class;
  TOSWBSoundEmitter = class;
  TOSWSoundSample = class;

  TOSWSoundSamples = class(TCollection)
  private
    FOwner: TPersistent;
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TComponent);                             { 0x514C9C }
    function Sub_00514CDC: TPersistent;                                 { owner }
    function Sub_00514CE0(Index: Integer): TOSWSoundSample;             { items }
    function Sub_00514CF4: TOSWSoundSample;                             { add }
    function Sub_00514D0C(const AName: AnsiString): TOSWSoundSample;    { by name }
    procedure Sub_00514D60;                                             { unload all }
    property Items[Index: Integer]: TOSWSoundSample read Sub_00514CE0; default;
  end;

  TOSWSoundSourceChange = (sscTransformation, sscSample, sscStatus);
  TOSWSoundSourceChanges = set of TOSWSoundSourceChange;

  TOSWSoundLibrary = class(TComponent)
  private
    FSamples: TOSWSoundSamples;                                         { 30 }
    procedure dep_00514E34(Value: TOSWSoundSamples);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;                   { 0x514D9C }
    destructor Destroy; override;                                       { 0x514DF0 }
  published
    property Samples: TOSWSoundSamples read FSamples write dep_00514E34;
  end;

  TOSWSoundEmittersList = class(TPersistentObjectList);

  TOSWBaseSoundSource = class(TCollectionItem)
  public
    FKillSndOutOfRad: Boolean;                                          { 0C }
    FSample: TOSWSoundSample;                                           { 10 cached sample }
    FSoundGroup: Integer;                                               { 14 }
    FPriority: Integer;                                                 { 18 }
    FVolume: Single;                                                    { 1C }
    FMinDistance: Single;                                               { 20 }
    FMaxDistance: Single;                                               { 24 }
    FInsideConeAngle: Single;                                           { 28 }
    FOutsideConeAngle: Single;                                          { 2C }
    FConeOutsideVolume: Single;                                         { 30 }
    FSoundLibraryName: AnsiString;                                      { 34 }
    FSoundLibrary: TOSWSoundLibrary;                                    { 38 }
    FSoundName: AnsiString;                                             { 3C }
    FChanges: TOSWSoundSourceChanges;                                   { 40 }
    FNbLoops: Integer;                                                  { 44 }
    FFrequency: Integer;                                                { 48 }
    FVolumeRadius: Single;                                              { 4C }
    FMaxVolumeRadius: Single;                                           { 50 }
    FRandomOffset: Integer;                                             { 54 }
  protected
    function GetDisplayName: string; override;                          { 0x514F04 }
  public
    constructor Create(ACollection: TCollection); override;             { 0x514E44 }
    destructor Destroy; override;                                       { 0x514EDC }
    procedure Assign(Source: TPersistent); override;                    { 0x514F3C }
    procedure Sub_00515040(Writer: TWriter);                            { WriteToFiler }
    procedure Sub_00515100(Reader: TReader);                            { ReadFromFiler }
    function Sub_005151E8: TOSWSoundSample;                             { sample }
    function dep_0051533C: TOSWSoundLibrary;
    procedure dep_0051535C(Value: TOSWSoundLibrary);
    procedure dep_00515390(const Value: AnsiString);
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
    property SoundLibraryName: AnsiString read FSoundLibraryName;
    property SoundName: AnsiString read FSoundName write dep_00515390;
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

  TOSWSoundSource = class(TOSWBaseSoundSource)
  public
    destructor Destroy; override;                                       { 0x515454 }
  end;

  TOSWDataSampleBase = class(TObject)
  public
    FSampling: TOSWSoundSampling;                                       { 04 }
    constructor Create; virtual;                                        { slot 0, 0x516FEC }
    destructor Destroy; override;                                       { 0x51702C }
    function Sub_0051705C: Boolean; virtual;                            { slot 4 }
    function Sub_00517060(Channel: Integer): Boolean; virtual;          { slot 8 }
  end;

  TOSWSoundVolumeGroup = (svgSFX, svgAmbient, svgMusic, svgInterface, svgVoice);

  TOSWSoundSample = class(TCollectionItem)
  public
    FName: AnsiString;                                                  { 0C }
    FPath: AnsiString;                                                  { 10 }
    FDataSample: TOSWDataSampleBase;                                    { 14 }
    FDefSoundGroup: Integer;                                            { 18 }
    FDefPriority: Integer;                                              { 1C }
    FDefVolume: Single;                                                 { 20 }
    FDefMinDistance: Single;                                            { 24 }
    FDefMaxDistance: Single;                                            { 28 }
    FDefInsideConeAngle: Single;                                        { 2C }
    FDefOutsideConeAngle: Single;                                       { 30 }
    FDefConeOutsideVolume: Single;                                      { 34 }
    FDefNbLoops: Integer;                                               { 38 }
    FDefFrequency: Integer;                                             { 3C }
    FDefRandomOffset: Integer;                                          { 40 }
    FDefKillSndOutOfRad: Boolean;                                       { 44 }
    FRequested: Boolean;                                                { 45 }
    FVolumeGroup: TOSWSoundVolumeGroup;                                 { 46 }
  protected
    function GetDisplayName: string; override;                          { 0x514C40 }
  public
    constructor Create(ACollection: TCollection); override;             { 0x514A34 }
    destructor Destroy; override;                                       { 0x514AAC }
    procedure Assign(Source: TPersistent); override;                    { 0x514B4C }
    procedure Sub_00514ADC(const FileName: AnsiString);                 { set file }
    function dep_00514BE0: Boolean;
    procedure dep_00514BE8(Value: Boolean);
    procedure dep_00514C24(Value: Integer);
    procedure dep_00514C80(Value: TOSWDataSampleBase);
  published
    property Name: AnsiString read FName write FName;
    property Path: AnsiString read FPath write FPath;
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

  TOSWSoundPlayingMode = (spmMute, spmPause, spmPlaying);
  TOSWSoundPlayingModes = set of TOSWSoundPlayingMode;
  TOSWSoundEnvironment = (seDefault, sePaddedCell, seRoom, seBathroom, seLivingRoom, seStoneroom, seAuditorium,
    seConcertHall, seCave, seArena, seHangar, seCarpetedHallway, seHallway, seStoneCorridor, seAlley, seForest,
    seCity, seMountains, seQuarry, sePlain, seParkingLot, seSewerPipe, seUnderWater, seDrugged, seDizzy,
    sePsychotic);

  { a category record (12 bytes) }
  TOSWSoundGroupInfo = record
    Enabled: Boolean;                                                   { 00 }
    Volume: Single;                                                     { 04 }
    Owner: TOSWBSoundEmitter;                                           { 08 }
  end;

  TOSWSoundGroupState = record
    Volume: Single;                                                     { 00 }
    Mode: TOSWSoundPlayingModes;                                        { 04 }
  end;

  TOSWSoundManager = class(TObject)
  public
    FActive: Boolean;                            { 04 }
    FMasterVolume: Single;                       { 08 }
    FListener: TOSWBaseSceneObject;              { 0C }
    FLastListenerPosition: TVector;              { 10 }
    FSources: TOSWSoundEmittersList;             { 20 playing }
    FPlayingSources: TOSWSoundEmittersList;      { 24 waiting / virtual }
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
    FGroups: array[TOSWSoundVolumeGroup] of TOSWSoundGroupState; { 50 }
    FPositionScale: Single;                      { 78 }
    FVerticalScale: Single;                      { 7C }
    FGroupInfo: array of TOSWSoundGroupInfo;     { 80 }
    function Sub_005158B0: Boolean; virtual;                                   { $00 DoActivate }
    procedure Sub_005158B4; virtual;                                           { $04 DoDeActivate }
    procedure Sub_005158BC(Group: Byte); virtual;                              { $08 mute group }
    procedure Sub_00515968(Group: Byte); virtual;                              { $0C unmute group }
    procedure Sub_005159BC(Group: Byte); virtual;                              { $10 pause group }
    procedure Sub_00515A68(Group: Byte); virtual;                              { $14 unpause group }
    procedure Sub_00516030; virtual;                                           { $18 master volume changed }
    procedure Sub_00516034; virtual;                                           { $1C 3D factors changed }
    procedure Sub_00516038; virtual;                                           { $20 environment changed }
    procedure Sub_00516040(Emitter: TOSWBSoundEmitter); virtual;               { $24 update source }
    procedure Sub_00516590(Emitter: TOSWBSoundEmitter); virtual;               { $28 }
    procedure Sub_00516594(Emitter: TOSWBSoundEmitter); virtual;               { $2C play }
    procedure Sub_0051659C(Emitter: TOSWBSoundEmitter); virtual;               { $30 kill }
    procedure Sub_005161C8(Emitter: TOSWBSoundEmitter; Position: Cardinal); virtual; { $34 }
    function Sub_005161C0(Emitter: TOSWBSoundEmitter): Cardinal; virtual;      { $38 position }
    function Sub_005161C4(Emitter: TOSWBSoundEmitter): Cardinal; virtual;      { $3C length }
    constructor Create; virtual;                                               { $40, 0x51547C }
    function Sub_005161CC(DataSample: TObject): Boolean; virtual;              { $44 sample prepared }
    procedure Sub_005165A4(Sample: TOSWSoundSample); virtual;                  { $48 prepare sample }
    procedure Sub_005165A8; virtual;                                           { $4C update sources }
    procedure Sub_00516748(const ProgressTime: TProgressTimes); virtual;       { $50 DoProgress }
    function Sub_00516798: Single; virtual;                                    { $54 CPU usage }
    function Sub_005167A8: Boolean; virtual;                                   { $58 EAX supported }
    function Sub_005167AC: Integer; virtual;                                   { $5C }
    function Sub_005167B0: Integer; virtual;                                   { $60 }
    function Sub_005167B4: Integer; virtual;                                   { $64 }
    destructor Destroy; override;                                              { 0x515590 }
    function Sub_005155D8(Emitter: TOSWBSoundEmitter): Boolean;                { add a source }
    procedure Sub_0051567C(Value: Boolean);                                    { SetActive }
    function Sub_00515720: Single;                                             { svgInterface volume }
    procedure Sub_0051572C(Value: Single);
    function Sub_00515770: Single;                                             { svgAmbient volume }
    function Sub_0051577C: Single;                                             { svgMusic volume }
    function Sub_00515788: Single;                                             { svgSFX volume }
    function Sub_00515794: Single;                                             { svgVoice volume }
    procedure Sub_005157A0(Value: Single);
    procedure Sub_005157E4(Value: Single);
    procedure Sub_00515828(Value: Single);
    procedure Sub_0051586C(Value: Single);
    procedure Sub_00515ABC(Emitter: TOSWBSoundEmitter);                        { advance the play position }
    procedure Sub_00515B34(Emitter: TOSWBSoundEmitter);                        { start a waiting source }
    procedure Sub_00515C48(Emitter: TOSWBSoundEmitter);                        { remove a source }
    procedure Sub_00515C80(Emitter: TOSWBSoundEmitter; Channel: Integer);      { playing on a channel }
    procedure Sub_00515C98(Emitter: TOSWBSoundEmitter);                        { channel released }
    procedure Sub_00515CB4(Value: Single);                                     { SetMasterVolume }
    procedure Sub_00515D00(Value: Integer);                                    { SetMaxChannels }
    procedure Sub_00515D18(Value: Integer);                                    { SetOutputFrequency }
    procedure Sub_00515D34(Value: Single);                                     { SetUpdateFrequency }
    procedure Sub_00515D58(Value: Single);                                     { SetDistanceFactor }
    procedure Sub_00515D8C(Value: Single);                                     { SetRollOffFactor }
    procedure Sub_00515DC0(Value: Single);                                     { SetDopplerFactor }
    procedure Sub_00515E0C(Value: TOSWSoundEnvironment);                       { SetSoundEnvironment }
    procedure Sub_00515E40(Index: Integer; const Info: TOSWSoundGroupInfo);    { set a category }
    procedure Sub_00515E98(var Position, Velocity, Direction, Up: TVector);    { listener orientation }
    procedure Sub_00516054(Emitter: TOSWBSoundEmitter; Mute: Boolean; Move: Boolean);  { mute a source }
    procedure Sub_0051610C(Emitter: TOSWBSoundEmitter; Pause: Boolean; Move: Boolean); { pause a source }
    procedure Sub_005161D0(Index: Integer);                                    { group factor + update }
    procedure Sub_00516304(Index: Integer);                                    { update a playing source }
    procedure Sub_0051641C(Index: Integer; DeltaTime: Single);                 { update a waiting source }
    procedure Sub_005166C4;                                                    { kill all }
    procedure Sub_00516734(Emitter: TOSWBSoundEmitter);                        { source stopped }
    function Sub_005167B8(Group, Mode: Byte): Boolean;                         { group mode }
    procedure Sub_005167D8(Group, Mode: Byte; Value: Boolean);                 { set group mode }
  end;

  TOSWBSoundEmitter = class(TOSWBehaviour)
  public
    FID: Integer;                                { 0C }
    FManager: TOSWSoundManager;                  { 10 }
    FPlaying: Boolean;                           { 14 }
    FSource: TOSWBaseSoundSource;                { 18 }
    FChannel: Integer;                           { 1C }
    FPosition: Integer;                          { 20 }
    FLastTime: Double;                           { 28 }
    FModes: TOSWSoundPlayingModes;               { 30 }
    FMute: Boolean;                              { 31 }
    FPause: Boolean;                             { 32 }
    FFadeTime: Single;                           { 34 }
    FFadeVolume: Single;                         { 38 }
    FFade: Byte;                                 { 3C }
    FOnStart: TNotifyEvent;                      { 40 }
    FOnStop: TNotifyEvent;                       { 48 }
    FCurrentRange: Byte;                         { 50 }
    FGroupFactor: Single;                        { 54 }
    constructor Create(AOwner: TOSWCollection); override;                      { 0x516880 }
    destructor Destroy; override;                                              { 0x516914 }
    procedure Assign(Source: TPersistent); override;                           { 0x516950 }
    procedure WriteToFiler(Writer: TWriter); override;                         { 0x516984 }
    procedure ReadFromFiler(Reader: TReader); override;                        { 0x5169B4 }
    procedure Loaded; override;                                                { 0x5169E4 }
    class function FriendlyName: AnsiString; override;                         { 0x516A0C }
    class function FriendlyDescription: AnsiString; override;                  { 0x516A38 }
    class function UniqueItem: Boolean; override;                              { 0x516A78 }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;      { 0x516A7C DoProgress }
    function Sub_00516980: Boolean;                                            { playing }
    procedure Sub_00516A80(DeltaTime: Double);                                 { fade }
    procedure Sub_00516B70(Value, Fade: Boolean; FadeTime: Single);            { SetPlaying }
    procedure Sub_00516C54(Value: Boolean);                                    { SetMute }
    procedure Sub_00516C78(Value: Boolean);                                    { SetPause }
    function Sub_00516C9C(const ListenerPos: TVector): Boolean;                { in range }
    function Sub_00516D1C(const ListenerPos: TVector; var Volume: Integer): Boolean; { volume }
    function Sub_00516F2C: Boolean;
    function Sub_00516F68: Boolean;
    function Sub_00516FA4: TOSWDataSampleBase;
    procedure Sub_00516FC4;                                                    { OnStart }
    procedure Sub_00516FD8;                                                    { OnStop }
  end;

const
  { 0x8F5EB8 }
  cOSWSoundVolumeGroupNames: array[TOSWSoundVolumeGroup] of AnsiString =
    ('svgSFX', 'svgAmbient', 'svgMusic', 'svgInterface', 'svgVoice');

var
  vShowNoManagerWarning: Boolean = False;      { 8F5ECC }
  vActiveSoundManager: TOSWSoundManager = nil; { 902F38 }
  vSoundLibraries: TList = nil;                { 902F34 }

function Sub_00514920: TOSWSoundManager;                                        { ActiveSoundManager }
function Sub_00514928(const AName: AnsiString): TOSWSoundLibrary;               { library by name }
function Sub_0051497C(Behaviours: TOSWBehaviours): TOSWBSoundEmitter;           { get or create }
function Sub_005149B0(ID: Integer; Obj: TOSWBaseSceneObject): TOSWBSoundEmitter;{ get or create by id }
function Sub_00514A10(Behaviours: TOSWBehaviours): TOSWBSoundEmitter;           { create }
function Sub_00514A20(Obj: TOSWBaseSceneObject): TOSWBSoundEmitter;
function Sub_005167B8(Manager: TOSWSoundManager; Group, Mode: Byte): Boolean;
procedure Sub_005167D8(Manager: TOSWSoundManager; Group, Mode: Byte; Value: Boolean); overload;
procedure Sub_005167D8(Manager: TOSWSoundManager; Group, Mode: Byte; Value: Integer); overload;

function Sub_00517064(List: TPersistentObjectList; Item: TObject): Integer;             { list Add wrapper }
function Sub_0051706C(List: TPersistentObjectList; Index: Integer): TObject;            { list Get wrapper }
procedure Sub_0051603C(Obj: Pointer; Value: LongWord);                                  { sets the dword at +0x0C }

implementation

uses
  OSWCrossPlatform, D7Math, D7Consts;

const
  cFadeEpsilon: Extended = 0.01;                    { 0x516B5C }
  cListenerEpsilon: Extended = 1E-5;                { 0x516024 (extended) }

{ ---------------------------------------------------------------------------------------------------------------- }
{ standalone routines }

function Sub_00517064(List: TPersistentObjectList; Item: TObject): Integer;
begin
  Result := List.Sub_0089DD90(Item);
end;

function Sub_0051706C(List: TPersistentObjectList; Index: Integer): TObject;
begin
  Result := List.Sub_0089DF30(Index);
end;

procedure Sub_0051603C(Obj: Pointer; Value: LongWord);
begin
  PLongWord(PByte(Obj) + $0C)^ := Value;
end;

function Sub_00514920: TOSWSoundManager;
begin
  Result := vActiveSoundManager;
end;

function Sub_00514928(const AName: AnsiString): TOSWSoundLibrary;
var
  I: Integer;
begin
  Result := nil;
  if vSoundLibraries <> nil then
    for I := 0 to vSoundLibraries.Count - 1 do
      if TOSWSoundLibrary(vSoundLibraries[I]).Name = AName then
      begin
        Result := TOSWSoundLibrary(vSoundLibraries[I]);
        Break;
      end;
end;

function Sub_0051497C(Behaviours: TOSWBehaviours): TOSWBSoundEmitter;
var
  I: Integer;
begin
  I := Behaviours.IndexOfClass(TOSWBSoundEmitter);
  if I >= 0 then
    Result := TOSWBSoundEmitter(Behaviours.Sub_004CC8BC(I))
  else
    Result := TOSWBSoundEmitter.Create(Behaviours);
end;

function Sub_005149B0(ID: Integer; Obj: TOSWBaseSceneObject): TOSWBSoundEmitter;
var
  I: Integer;
  E: TOSWBSoundEmitter;
begin
  Result := nil;
  for I := Obj.GetBehaviours.Count - 1 downto 0 do
  begin
    E := TOSWBSoundEmitter(Obj.GetBehaviours.Sub_004CC8BC(I));
    if (E <> nil) and (ID = E.FID) then
    begin
      Result := E;
      Break;
    end;
  end;
  if Result = nil then
  begin
    Result := TOSWBSoundEmitter.Create(Obj.GetBehaviours);
    Result.FID := ID;
  end;
end;

function Sub_00514A10(Behaviours: TOSWBehaviours): TOSWBSoundEmitter;
begin
  Result := TOSWBSoundEmitter.Create(Behaviours);
end;

function Sub_00514A20(Obj: TOSWBaseSceneObject): TOSWBSoundEmitter;
begin
  Result := Sub_00514A10(Obj.GetBehaviours);
end;

function Sub_005167B8(Manager: TOSWSoundManager; Group, Mode: Byte): Boolean;
begin
  Result := Manager.Sub_005167B8(Group, Mode);
end;

procedure Sub_005167D8(Manager: TOSWSoundManager; Group, Mode: Byte; Value: Boolean);
begin
  Manager.Sub_005167D8(Group, Mode, Value);
end;

procedure Sub_005167D8(Manager: TOSWSoundManager; Group, Mode: Byte; Value: Integer);
begin
  Manager.Sub_005167D8(Group, Mode, Value <> 0);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWSoundSample }

constructor TOSWSoundSample.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FDefVolume := 1.0;
  FDefMinDistance := 1.0;
  FDefMaxDistance := 100.0;
  FDefInsideConeAngle := 360.0;
  FDefOutsideConeAngle := 360.0;
  FDefConeOutsideVolume := 0.0;
  FDataSample := nil;
  FDefKillSndOutOfRad := False;
  FDefRandomOffset := 0;
  FDefNbLoops := 1;
  FRequested := False;
end;

destructor TOSWSoundSample.Destroy;
begin
  FDataSample.Free;
  inherited Destroy;
end;

procedure TOSWSoundSample.Sub_00514ADC(const FileName: AnsiString);
begin
  FName := ExtractFileName(FileName);
  FPath := FileName;
end;

procedure TOSWSoundSample.Assign(Source: TPersistent);
var
  S: TOSWSoundSample;
begin
  if Source is TOSWSoundSample then
  begin
    S := TOSWSoundSample(Source);
    FName := S.FName;
    FPath := S.FPath;
    FDefSoundGroup := S.FDefSoundGroup;
    FDefPriority := S.FDefPriority;
    FDefVolume := S.FDefVolume;
    FDefMinDistance := S.FDefMinDistance;
    FDefMaxDistance := S.FDefMaxDistance;
    FDefInsideConeAngle := S.FDefInsideConeAngle;
    FDefOutsideConeAngle := S.FDefOutsideConeAngle;
    FDefConeOutsideVolume := S.FDefConeOutsideVolume;
    FDefNbLoops := S.FDefNbLoops;
    FDefFrequency := S.FDefFrequency;
    FDefKillSndOutOfRad := S.FDefKillSndOutOfRad;
    FDefRandomOffset := S.FDefRandomOffset;
    FVolumeGroup := S.FVolumeGroup;
    Sub_0089151C(FDataSample);
  end;
  Changed(True);
end;

function TOSWSoundSample.dep_00514BE0: Boolean;
begin
  Result := FDataSample <> nil;
end;

procedure TOSWSoundSample.dep_00514BE8(Value: Boolean);
begin
  if Value = dep_00514BE0 then
    Exit;
  if Value then
  begin
    if Sub_00514920 <> nil then
      Sub_00514920.Sub_005165A4(Self);
    FRequested := True;
  end
  else
    dep_00514C80(nil);
end;

procedure TOSWSoundSample.dep_00514C24(Value: Integer);
begin
  if Value < 0 then
    FDefRandomOffset := 0
  else if Value > 100 then
    FDefRandomOffset := 100
  else
    FDefRandomOffset := Value;
end;

function TOSWSoundSample.GetDisplayName: string;
begin
  Result := Format('%s (empty)', [FName]);
end;

procedure TOSWSoundSample.dep_00514C80(Value: TOSWDataSampleBase);
begin
  if Value <> FDataSample then
  begin
    if FDataSample <> nil then
      FDataSample.Free;
    FDataSample := Value;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWSoundSamples }

constructor TOSWSoundSamples.Create(AOwner: TComponent);
begin
  FOwner := AOwner;
  inherited Create(TOSWSoundSample);
end;

function TOSWSoundSamples.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

function TOSWSoundSamples.Sub_00514CDC: TPersistent;
begin
  Result := FOwner;
end;

function TOSWSoundSamples.Sub_00514CE0(Index: Integer): TOSWSoundSample;
begin
  Result := TOSWSoundSample(inherited Items[Index]);
end;

function TOSWSoundSamples.Sub_00514CF4: TOSWSoundSample;
begin
  Result := Add as TOSWSoundSample;
end;

function TOSWSoundSamples.Sub_00514D0C(const AName: AnsiString): TOSWSoundSample;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if CompareText(Items[I].Name, AName) = 0 then
    begin
      Result := Items[I];
      Break;
    end;
end;

procedure TOSWSoundSamples.Sub_00514D60;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    Items[I].dep_00514BE8(False);
    Items[I].FRequested := False;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWSoundLibrary }

constructor TOSWSoundLibrary.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSamples := TOSWSoundSamples.Create(Self);
  vSoundLibraries.Add(Self);
end;

destructor TOSWSoundLibrary.Destroy;
begin
  vSoundLibraries.Remove(Self);
  FSamples.Free;
  inherited Destroy;
end;

procedure TOSWSoundLibrary.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
end;

procedure TOSWSoundLibrary.dep_00514E34(Value: TOSWSoundSamples);
begin
  FSamples.Assign(Value);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWBaseSoundSource }

constructor TOSWBaseSoundSource.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FChanges := [sscTransformation, sscSample, sscStatus];
  FMinDistance := 1.0;
  FMaxDistance := 100.0;
  FInsideConeAngle := 360.0;
  FOutsideConeAngle := 360.0;
  FConeOutsideVolume := 0.0;
  FVolume := 1.0;
  FNbLoops := 1;
  FFrequency := -1;
  FVolumeRadius := 1.0;
  FMaxVolumeRadius := 0.1;
  FSample := nil;
  FRandomOffset := 0;
  FKillSndOutOfRad := False;
  FKillSndOutOfRad := False;
end;

destructor TOSWBaseSoundSource.Destroy;
begin
  inherited Destroy;
end;

function TOSWBaseSoundSource.GetDisplayName: string;
begin
  Result := Format('%s', [FSoundName]);
end;

procedure TOSWBaseSoundSource.Assign(Source: TPersistent);
var
  S: TOSWBaseSoundSource;
  P: TOSWSoundSample;
begin
  if Source is TOSWBaseSoundSource then
  begin
    S := TOSWBaseSoundSource(Source);
    FSoundGroup := S.FSoundGroup;
    FPriority := S.FPriority;
    FVolume := S.FVolume;
    FMinDistance := S.FMinDistance;
    FMaxDistance := S.FMaxDistance;
    FInsideConeAngle := S.FInsideConeAngle;
    FOutsideConeAngle := S.FOutsideConeAngle;
    FConeOutsideVolume := S.FConeOutsideVolume;
    FSoundLibraryName := S.FSoundLibraryName;
    FSoundLibrary := S.FSoundLibrary;
    FSoundName := S.FSoundName;
    FChanges := [sscTransformation, sscSample, sscStatus];
    FNbLoops := S.FNbLoops;
    FFrequency := S.FFrequency;
    FVolumeRadius := S.FVolumeRadius;
    FMaxVolumeRadius := S.FMaxVolumeRadius;
    FRandomOffset := S.FRandomOffset;
    FKillSndOutOfRad := S.FKillSndOutOfRad;
  end
  else if Source is TOSWSoundSample then
  begin
    P := TOSWSoundSample(Source);
    FSoundGroup := P.FDefSoundGroup;
    FPriority := P.FDefPriority;
    FVolume := P.FDefVolume;
    FMinDistance := P.FDefMinDistance;
    FMaxDistance := P.FDefMaxDistance;
    FInsideConeAngle := P.FDefInsideConeAngle;
    FOutsideConeAngle := P.FDefOutsideConeAngle;
    FConeOutsideVolume := P.FDefConeOutsideVolume;
    FNbLoops := P.FDefNbLoops;
    FFrequency := P.FDefFrequency;
    FRandomOffset := P.FDefRandomOffset;
    FKillSndOutOfRad := P.FDefKillSndOutOfRad;
  end
  else
    inherited Assign(Source);
end;

procedure TOSWBaseSoundSource.Sub_00515040(Writer: TWriter);
begin
  Writer.WriteInteger(0);
  Writer.WriteInteger(FPriority);
  Writer.WriteFloat(FVolume);
  Writer.WriteFloat(FMinDistance);
  Writer.WriteFloat(FMaxDistance);
  Writer.WriteFloat(FInsideConeAngle);
  Writer.WriteFloat(FOutsideConeAngle);
  Writer.WriteFloat(FConeOutsideVolume);
  if FSoundLibrary <> nil then
    Writer.WriteString(FSoundLibrary.Name)
  else
    Writer.WriteString(FSoundLibraryName);
  Writer.WriteString(FSoundName);
  Writer.WriteInteger(FNbLoops);
  Writer.WriteBoolean(FKillSndOutOfRad);
end;

procedure TOSWBaseSoundSource.Sub_00515100(Reader: TReader);
begin
  Reader.ReadInteger;
  FPriority := Reader.ReadInteger;
  FVolume := Reader.ReadFloat;
  FMinDistance := Reader.ReadFloat;
  FMaxDistance := Reader.ReadFloat;
  FInsideConeAngle := Reader.ReadFloat;
  FOutsideConeAngle := Reader.ReadFloat;
  FConeOutsideVolume := Reader.ReadFloat;
  FSoundLibraryName := Reader.ReadString;
  FSoundLibrary := nil;
  FSoundName := Reader.ReadString;
  FChanges := [sscTransformation, sscSample, sscStatus];
  FNbLoops := Reader.ReadInteger;
  FKillSndOutOfRad := Reader.ReadBoolean;
end;

function TOSWBaseSoundSource.Sub_005151E8: TOSWSoundSample;
begin
  if dep_0051533C <> nil then
  begin
    if FSample = nil then
      FSample := FSoundLibrary.FSamples.Sub_00514D0C(FSoundName);
  end
  else
    FSample := nil;
  Result := FSample;
end;

procedure TOSWBaseSoundSource.dep_0051521C(Value: Integer);
begin
  if Value <> FPriority then
  begin
    FPriority := Value;
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_00515230(Value: Single);
begin
  if Value <> FVolume then
    FVolume := Sub_004A6E64(Value, 0, 1);
end;

procedure TOSWBaseSoundSource.dep_0051525C(Value: Single);
begin
  if Value <> FMinDistance then
  begin
    FMinDistance := Sub_004A6EC8(Value, 0);
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_00515284(Value: Single);
begin
  if Value <> FMaxDistance then
  begin
    FMaxDistance := Sub_004A6EC8(Value, 0);
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_005152AC(Value: Single);
begin
  if Value <> FInsideConeAngle then
  begin
    FInsideConeAngle := Sub_004A6E64(Value, 0, 360);
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_005152DC(Value: Single);
begin
  if Value <> FOutsideConeAngle then
  begin
    FOutsideConeAngle := Sub_004A6E64(Value, 0, 360);
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_0051530C(Value: Single);
begin
  if Value <> FConeOutsideVolume then
  begin
    FConeOutsideVolume := Sub_004A6E64(Value, 0, 1);
    Include(FChanges, sscStatus);
  end;
end;

function TOSWBaseSoundSource.dep_0051533C: TOSWSoundLibrary;
begin
  if (FSoundLibrary = nil) and (FSoundLibraryName <> '') then
    FSoundLibrary := Sub_00514928(FSoundLibraryName);
  Result := FSoundLibrary;
end;

procedure TOSWBaseSoundSource.dep_0051535C(Value: TOSWSoundLibrary);
begin
  if Value <> FSoundLibrary then
  begin
    FSample := nil;
    FSoundLibrary := Value;
    if FSoundLibrary <> nil then
      FSoundLibraryName := FSoundLibrary.Name
    else
      FSoundLibraryName := '';
    Include(FChanges, sscSample);
  end;
end;

procedure TOSWBaseSoundSource.dep_00515390(const Value: AnsiString);
begin
  if not SameText(Value, FSoundName) then
  begin
    FSample := nil;
    FSoundName := Value;
    Include(FChanges, sscSample);
  end;
end;

procedure TOSWBaseSoundSource.dep_005153BC(Value: Integer);
begin
  if Value <> FNbLoops then
  begin
    FNbLoops := Value;
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_005153D0(Value: Integer);
begin
  if Value <> FFrequency then
  begin
    FFrequency := Value;
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_005153E4(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if FVolumeRadius <> Value then
  begin
    FVolumeRadius := Value;
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_0051541C(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if FMaxVolumeRadius <> Value then
  begin
    FMaxVolumeRadius := Value;
    Include(FChanges, sscStatus);
  end;
end;

procedure TOSWBaseSoundSource.dep_00515E20(Value: Boolean);
begin
  FKillSndOutOfRad := Value;
end;

procedure TOSWBaseSoundSource.dep_00515E24(Value: Integer);
begin
  if Value < 0 then
    FRandomOffset := 0
  else if Value > 100 then
    FRandomOffset := 100
  else
    FRandomOffset := Value;
end;

{ TOSWSoundSource }

destructor TOSWSoundSource.Destroy;
begin
  inherited Destroy;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWSoundManager }

constructor TOSWSoundManager.Create;
var
  R: TOSWSoundGroupInfo;
begin
  inherited Create;
  R.Enabled := False;
  R.Volume := 1.0;
  R.Owner := nil;  { PORT: the original leaves the owner of this stack record uninitialised }
  Sub_00515E40(0, R);
  FSources := TOSWSoundEmittersList.Create;
  FSources.OwnsItems := False;
  FPlayingSources := TOSWSoundEmittersList.Create;
  FPlayingSources.OwnsItems := False;
  FMasterVolume := 1.0;
  FOutputFrequency := 44100;
  FMaxChannels := 8;
  FUpdateFrequency := 10.0;
  FLastUpdateTime := 0;
  FDistanceFactor := 1.0;
  FRollOffFactor := 1.0;
  FDopplerFactor := 1.0;
  FGroups[svgSFX].Volume := 1.0;
  FGroups[svgSFX].Mode := [spmPlaying];
  FGroups[svgAmbient].Volume := 1.0;
  FGroups[svgAmbient].Mode := [spmPlaying];
  FGroups[svgMusic].Volume := 1.0;
  FGroups[svgMusic].Mode := [spmPlaying];
  FGroups[svgInterface].Volume := 1.0;
  FGroups[svgInterface].Mode := [spmPlaying];
  FGroups[svgVoice].Volume := 1.0;
  FGroups[svgVoice].Mode := [spmPlaying];
  FPositionScale := 1.0;
  FVerticalScale := 1.0;
end;

destructor TOSWSoundManager.Destroy;
begin
  Sub_0051567C(False);
  FListener := nil;
  FSources.Free;
  FPlayingSources.Free;
  inherited Destroy;
end;

function TOSWSoundManager.Sub_005155D8(Emitter: TOSWBSoundEmitter): Boolean;
var
  V: TVector;
begin
  Result := False;
  if (Emitter <> nil) and not Emitter.FPlaying then
  begin
    V := FListener.AbsolutePosition;
    if Emitter.Sub_00516C9C(V) or not Emitter.FSource.FKillSndOutOfRad then
    begin
      FPlayingSources.Sub_0089DD90(Emitter);
      Emitter.FManager := Self;
      Emitter.FPlaying := True;
      Emitter.FLastTime := FLastUpdateTime;
      if Emitter.FSource.Sub_005151E8 <> nil then
        Emitter.FModes := FGroups[Emitter.FSource.Sub_005151E8.FVolumeGroup].Mode - [spmPlaying];
      Emitter.FPosition := 0;
      Emitter.Sub_00516FC4;
      Sub_0051641C(FPlayingSources.Count - 1, 0);
      Result := True;
    end;
  end;
end;

procedure TOSWSoundManager.Sub_0051567C(Value: Boolean);
begin
  if FActive <> Value then
  begin
    if Value then
    begin
      FUpdateCountdown := 0;
      if vActiveSoundManager <> nil then
        vActiveSoundManager.Sub_0051567C(False);
      if Sub_005158B0 then
      begin
        FActive := True;
        vActiveSoundManager := Self;
      end;
    end
    else
      try
        Sub_005166C4;
        Sub_005158B4;
      finally
        FActive := Value;
        vActiveSoundManager := nil;
      end;
  end;
end;

function TOSWSoundManager.Sub_00515720: Single;
begin
  Result := FGroups[svgInterface].Volume;
end;

procedure TOSWSoundManager.Sub_0051572C(Value: Single);
begin
  if Value < 0 then Value := 0
  else if Value > 1 then Value := 1;
  FGroups[svgInterface].Volume := Value;
end;

function TOSWSoundManager.Sub_00515770: Single;
begin
  Result := FGroups[svgAmbient].Volume;
end;

function TOSWSoundManager.Sub_0051577C: Single;
begin
  Result := FGroups[svgMusic].Volume;
end;

function TOSWSoundManager.Sub_00515788: Single;
begin
  Result := FGroups[svgSFX].Volume;
end;

function TOSWSoundManager.Sub_00515794: Single;
begin
  Result := FGroups[svgVoice].Volume;
end;

procedure TOSWSoundManager.Sub_005157A0(Value: Single);
begin
  if Value < 0 then Value := 0
  else if Value > 1 then Value := 1;
  FGroups[svgAmbient].Volume := Value;
end;

procedure TOSWSoundManager.Sub_005157E4(Value: Single);
begin
  if Value < 0 then Value := 0
  else if Value > 1 then Value := 1;
  FGroups[svgMusic].Volume := Value;
end;

procedure TOSWSoundManager.Sub_00515828(Value: Single);
begin
  if Value < 0 then Value := 0
  else if Value > 1 then Value := 1;
  FGroups[svgSFX].Volume := Value;
end;

procedure TOSWSoundManager.Sub_0051586C(Value: Single);
begin
  if Value < 0 then Value := 0
  else if Value > 1 then Value := 1;
  FGroups[svgVoice].Volume := Value;
end;

function TOSWSoundManager.Sub_005158B0: Boolean;
begin
  Result := True;
end;

procedure TOSWSoundManager.Sub_005158B4;
begin
  Sub_005166C4;
end;

procedure TOSWSoundManager.Sub_005158BC(Group: Byte);
var
  I: Integer;
  O: TOSWBSoundEmitter;
begin
  if FPlayingSources.Count + FSources.Count > FPlayingSources.Capacity then
    FPlayingSources.Sub_0089E0C8(FPlayingSources.Count + FSources.Count + 1);
  for I := FPlayingSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FPlayingSources.Sub_0089DF30(I));
    if (O.FSource.Sub_005151E8 <> nil) and (Ord(O.FSource.Sub_005151E8.FVolumeGroup) = Group) then
      Sub_00516054(O, True, True);
  end;
  for I := FSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FSources.Sub_0089DF30(I));
    if (O.FSource.Sub_005151E8 <> nil) and (Ord(O.FSource.Sub_005151E8.FVolumeGroup) = Group) then
      Sub_00516054(O, True, True);
  end;
end;

procedure TOSWSoundManager.Sub_00515968(Group: Byte);
var
  I: Integer;
  O: TOSWBSoundEmitter;
begin
  for I := FPlayingSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FPlayingSources.Sub_0089DF30(I));
    if (O.FSource.Sub_005151E8 <> nil) and (Group = Ord(O.FSource.Sub_005151E8.FVolumeGroup)) then
      Sub_00516054(O, False, False);
  end;
end;

procedure TOSWSoundManager.Sub_005159BC(Group: Byte);
var
  I: Integer;
  O: TOSWBSoundEmitter;
begin
  if FPlayingSources.Count + FSources.Count > FPlayingSources.Capacity then
    FPlayingSources.Sub_0089E0C8(FPlayingSources.Count + FSources.Count + 1);
  for I := FPlayingSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FPlayingSources.Sub_0089DF30(I));
    if (O.FSource.Sub_005151E8 <> nil) and (Ord(O.FSource.Sub_005151E8.FVolumeGroup) = Group) then
      Sub_0051610C(O, True, True);
  end;
  for I := FSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FSources.Sub_0089DF30(I));
    if (O.FSource.Sub_005151E8 <> nil) and (Ord(O.FSource.Sub_005151E8.FVolumeGroup) = Group) then
      Sub_0051610C(O, True, True);
  end;
end;

procedure TOSWSoundManager.Sub_00515A68(Group: Byte);
var
  I: Integer;
  O: TOSWBSoundEmitter;
begin
  for I := FPlayingSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FPlayingSources.Sub_0089DF30(I));
    if (O.FSource.Sub_005151E8 <> nil) and (Group = Ord(O.FSource.Sub_005151E8.FVolumeGroup)) then
      Sub_0051610C(O, False, False);
  end;
end;

procedure TOSWSoundManager.Sub_00515ABC(Emitter: TOSWBSoundEmitter);
var
  W: TOSWSoundSample;
  Rate: Integer;
begin
  if spmPause in Emitter.FModes then
    Emitter.FLastTime := FLastUpdateTime
  else
  begin
    W := Emitter.FSource.Sub_005151E8;
    if (W <> nil) and (W.FDataSample <> nil) then
    begin
      if Emitter.FSource.FFrequency < 0 then
        Rate := W.FDataSample.FSampling.Frequency
      else if Emitter.FSource.FFrequency < 100 then
        Rate := W.FDataSample.FSampling.Frequency
      else
        Rate := Emitter.FSource.FFrequency;
      Emitter.FPosition := Sub_004A6A5C((FLastUpdateTime - Emitter.FLastTime) * Rate + Emitter.FPosition);
      Emitter.FLastTime := FLastUpdateTime;
    end;
  end;
end;

procedure TOSWSoundManager.Sub_00515B34(Emitter: TOSWBSoundEmitter);
var
  Q: TOSWSoundSample;
begin
  Q := Emitter.FSource.Sub_005151E8;
  if Q = nil then
    Exit;
  if Sub_005161CC(Q.FDataSample) then
  begin
    if spmPause in FGroups[Q.FVolumeGroup].Mode then
      Sub_0051610C(Emitter, True, True);
    if spmMute in FGroups[Q.FVolumeGroup].Mode then
      Sub_00516054(Emitter, True, True);
    if Emitter.FModes * [spmMute, spmPause] <> [] then
      Exit;
    Sub_00516594(Emitter);
    if spmPlaying in Emitter.FModes then
    begin
      if Emitter.FSource.FRandomOffset > 0 then
        Emitter.FPosition := Random(Sub_004A6A5C(Integer(Sub_005161C4(Emitter)) * Emitter.FSource.FRandomOffset / 100.0));
      Include(Emitter.FSource.FChanges, sscStatus);
      FPlayingSources.Sub_0089E038(Emitter);
      FSources.Sub_0089DD90(Emitter);
      Sub_005161C8(Emitter, Cardinal(Emitter.FPosition));
      Emitter.FSource.FChanges := [];
      Sub_00516590(Emitter);
      Exit;
    end;
  end;
  Sub_00515C48(Emitter);
end;

procedure TOSWSoundManager.Sub_00515C48(Emitter: TOSWBSoundEmitter);
begin
  if spmPlaying in Emitter.FModes then
  begin
    Sub_0051659C(Emitter);
    FSources.Sub_0089E038(Emitter);
  end
  else
    FPlayingSources.Sub_0089E038(Emitter);
  Sub_00516734(Emitter);
end;

procedure TOSWSoundManager.Sub_00515C80(Emitter: TOSWBSoundEmitter; Channel: Integer);
begin
  Emitter.FChannel := Channel;
  Emitter.FModes := Emitter.FModes + [spmPlaying];
end;

procedure TOSWSoundManager.Sub_00515C98(Emitter: TOSWBSoundEmitter);
begin
  Emitter.FChannel := 0;
  Emitter.FModes := Emitter.FModes - [spmPlaying];
end;

procedure TOSWSoundManager.Sub_00515CB4(Value: Single);
begin
  if Value < 0 then
    FMasterVolume := 0
  else if Value > 1 then
    FMasterVolume := 1
  else
    FMasterVolume := Value;
  Sub_00516030;
end;

procedure TOSWSoundManager.Sub_00515D00(Value: Integer);
begin
  if Value = FMaxChannels then
    Exit;
  if Value < 1 then
    FMaxChannels := 1
  else
    FMaxChannels := Value;
end;

procedure TOSWSoundManager.Sub_00515D18(Value: Integer);
begin
  if Value = FOutputFrequency then
    Exit;
  if Value < 11025 then
    FOutputFrequency := 11025
  else
    FOutputFrequency := Value;
end;

procedure TOSWSoundManager.Sub_00515D34(Value: Single);
begin
  FUpdateFrequency := Sub_004A6E64(Value, 1, 60);
end;

procedure TOSWSoundManager.Sub_00515D58(Value: Single);
begin
  if Value > 0 then
    FDistanceFactor := Value
  else
    FDistanceFactor := 1.0;
  Sub_00516034;
end;

procedure TOSWSoundManager.Sub_00515D8C(Value: Single);
begin
  if Value > 0 then
    FRollOffFactor := Value
  else
    FRollOffFactor := 1.0;
  Sub_00516034;
end;

procedure TOSWSoundManager.Sub_00515DC0(Value: Single);
begin
  if Value < 0 then
    FDopplerFactor := 0
  else if Value > 10 then
    FDopplerFactor := 10
  else
    FDopplerFactor := Value;
  Sub_00516034;
end;

procedure TOSWSoundManager.Sub_00515E0C(Value: TOSWSoundEnvironment);
begin
  if Value <> FSoundEnvironment then
  begin
    FSoundEnvironment := Value;
    Sub_00516038;
  end;
end;

procedure TOSWSoundManager.Sub_00515E40(Index: Integer; const Info: TOSWSoundGroupInfo);
begin
  if Index > High(FGroupInfo) then
    SetLength(FGroupInfo, Index + 1);
  FGroupInfo[Index] := Info;
end;

procedure TOSWSoundManager.Sub_00515E98(var Position, Velocity, Direction, Up: TVector);
var
  L: TVector;
  O: TOSWBaseSceneObject;
begin
  if FListener <> nil then
  begin
    Position := FListener.AbsolutePosition;
    Velocity := NullHmgVector;
    FLastListenerPosition := Position;
    O := FListener;
    if (O is TOSWCamera) and (TOSWCamera(O).TargetObject <> nil) then
    begin
      Direction := TOSWCamera(O).Sub_004CD2F4;
      L := Sub_004A2A94(Direction, FListener.Up.DirectVector);
      if Sub_004A3224(L) < cListenerEpsilon then
      begin
        L := Sub_004A2A94(ZHmgVector, FListener.Up.DirectVector);
        if Sub_004A3224(L) < cListenerEpsilon then
          L := Sub_004A2A94(XHmgVector, FListener.Up.DirectVector);
      end;
      Up := Sub_004A2A94(L, Direction);
      Sub_004A3418(Up);
    end
    else
    begin
      Direction := O.Sub_004CA4B4;
      Up := FListener.Sub_004CA490;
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

procedure TOSWSoundManager.Sub_00516030;
begin
end;

procedure TOSWSoundManager.Sub_00516034;
begin
end;

procedure TOSWSoundManager.Sub_00516038;
begin
end;

procedure TOSWSoundManager.Sub_00516040(Emitter: TOSWBSoundEmitter);
begin
  Emitter.FSource.FChanges := [];
end;

procedure TOSWSoundManager.Sub_00516054(Emitter: TOSWBSoundEmitter; Mute: Boolean; Move: Boolean);
begin
  if Mute then
  begin
    if not (spmMute in Emitter.FModes) then
    begin
      Emitter.FModes := Emitter.FModes + [spmMute];
      if spmPlaying in Emitter.FModes then
      begin
        Emitter.FPosition := Integer(Sub_005161C0(Emitter));
        Emitter.FLastTime := FLastUpdateTime;
        Sub_0051659C(Emitter);
        if Move then
        begin
          FSources.Sub_0089E038(Emitter);
          FPlayingSources.Sub_0089DD90(Emitter);
        end;
      end
      else
        Sub_00515ABC(Emitter);
    end;
  end
  else if spmMute in Emitter.FModes then
  begin
    Sub_00515ABC(Emitter);
    if not Emitter.FMute then
      if (Emitter.FSource.Sub_005151E8 = nil)
        or not (spmMute in FGroups[Emitter.FSource.Sub_005151E8.FVolumeGroup].Mode) then
        Emitter.FModes := Emitter.FModes - [spmMute];
  end;
end;

procedure TOSWSoundManager.Sub_0051610C(Emitter: TOSWBSoundEmitter; Pause: Boolean; Move: Boolean);
begin
  if Pause then
  begin
    if not (spmPause in Emitter.FModes) then
    begin
      if spmPlaying in Emitter.FModes then
      begin
        Emitter.FPosition := Integer(Sub_005161C0(Emitter));
        Emitter.FLastTime := FLastUpdateTime;
        Sub_0051659C(Emitter);
        if Move then
        begin
          FSources.Sub_0089E038(Emitter);
          FPlayingSources.Sub_0089DD90(Emitter);
        end;
      end
      else
        Sub_00515ABC(Emitter);
      Emitter.FModes := Emitter.FModes + [spmPause];
    end;
  end
  else if spmPause in Emitter.FModes then
  begin
    if not Emitter.FPause then
      if (Emitter.FSource.Sub_005151E8 = nil)
        or not (spmPause in FGroups[Emitter.FSource.Sub_005151E8.FVolumeGroup].Mode) then
        Emitter.FModes := Emitter.FModes - [spmPause];
    Emitter.FLastTime := FLastUpdateTime;
  end;
end;

function TOSWSoundManager.Sub_005161C0(Emitter: TOSWBSoundEmitter): Cardinal;
begin
  Result := 0;
end;

function TOSWSoundManager.Sub_005161C4(Emitter: TOSWBSoundEmitter): Cardinal;
begin
  Result := 0;
end;

procedure TOSWSoundManager.Sub_005161C8(Emitter: TOSWBSoundEmitter; Position: Cardinal);
begin
end;

function TOSWSoundManager.Sub_005161CC(DataSample: TObject): Boolean;
begin
  Result := False;
end;

procedure TOSWSoundManager.Sub_005161D0(Index: Integer);
var
  Emitter: TOSWBSoundEmitter;
  GroupDistance, SourceDistance: Single;
  G: Integer;
begin
  Emitter := TOSWBSoundEmitter(FSources.Sub_0089DF30(Index));
  G := Emitter.FSource.FSoundGroup;
  if (Length(FGroupInfo) > G) and FGroupInfo[G].Enabled then
  begin
    if FGroupInfo[G].Owner = nil then
      Emitter.FGroupFactor := 1
    else
    begin
      GroupDistance := Sub_004A396C(FListener.AbsolutePosition,
        FGroupInfo[G].Owner.Sub_004CC5C8.AbsolutePosition);
      SourceDistance := Sub_004A396C(FListener.AbsolutePosition, Emitter.Sub_004CC5C8.AbsolutePosition);
      if GroupDistance < SourceDistance then
        Emitter.FGroupFactor := D7Power(GroupDistance / SourceDistance, FGroupInfo[G].Volume)
      else
        Emitter.FGroupFactor := 1;
    end;
  end
  else
    Emitter.FGroupFactor := 1;
  Sub_00516040(Emitter);
end;

procedure TOSWSoundManager.Sub_00516304(Index: Integer);
var
  S: TOSWBSoundEmitter;
  R: TVector;
begin
  S := TOSWBSoundEmitter(FSources.Sub_0089DF30(Index));
  S.Sub_00516A80(FLastDeltaTime);
  if not S.Sub_00516980 then
  begin
    Sub_00515C48(S);
    Exit;
  end;
  R := FListener.AbsolutePosition;
  if not S.Sub_00516C9C(R) then
  begin
    if S.FSource.FKillSndOutOfRad then
      Sub_00515C48(S)
    else
    begin
      S.FPosition := Integer(Sub_005161C0(S));
      S.FLastTime := FLastUpdateTime;
      Sub_0051659C(S);
      FSources.Sub_0089DE54(Index);
      FPlayingSources.Sub_0089DD90(S);
    end;
    Exit;
  end;
  if sscSample in S.FSource.FChanges then
  begin
    S.FPosition := 0;
    S.FLastTime := FLastUpdateTime;
    Sub_0051659C(S);
    FSources.Sub_0089DE54(Index);
    FPlayingSources.Sub_0089DD90(S);
    S.FSource.FChanges := S.FSource.FChanges - [sscSample];
    Exit;
  end;
  if sscStatus in S.FSource.FChanges then
  begin
    S.FSource.FChanges := S.FSource.FChanges - [sscStatus];
    Sub_00516590(S);
  end;
end;

procedure TOSWSoundManager.Sub_0051641C(Index: Integer; DeltaTime: Single);
var
  I, N: Integer;
  V: TVector;
  K, E: TOSWBSoundEmitter;
  Q: TOSWSoundSample;
begin
  E := TOSWBSoundEmitter(FPlayingSources.Sub_0089DF30(Index));
  E.Sub_00516A80(DeltaTime);
  if not E.Sub_00516980 then
    Exit;
  Q := E.FSource.Sub_005151E8;
  if E.FModes <> [] then
    Exit;
  if Q = nil then
    Exit;
  if not Sub_005161CC(Q.FDataSample) then
    Sub_005165A4(Q);
  V := FListener.AbsolutePosition;
  if not E.Sub_00516C9C(V) then
  begin
    if E.FSource.FKillSndOutOfRad then
      Sub_00515C48(E);
    Exit;
  end;
  N := Integer(Sub_005161C4(E));
  Sub_00515ABC(E);
  if N < E.FPosition then
  begin
    if E.FSource.FNbLoops <= 1 then
    begin
      Sub_00515C48(E);
      Exit;
    end;
    if N <> 0 then
      E.FPosition := E.FPosition mod N;
  end;
  if FSources.Count >= FMaxChannels then
  begin
    if E.FSource.FPriority <> 0 then
      for I := FSources.Count - 1 downto 0 do
      begin
        K := TOSWBSoundEmitter(FSources.Sub_0089DF30(I));
        if K.FSource.FPriority < E.FSource.FPriority then
        begin
          K.FPosition := Integer(Sub_005161C0(K));
          K.FLastTime := FLastUpdateTime;
          Sub_0051659C(K);
          FSources.Sub_0089DE54(I);
          FPlayingSources.Sub_0089DD90(K);
          Sub_00515B34(E);
          Break;
        end;
      end;
  end
  else
    Sub_00515B34(E);
end;

procedure TOSWSoundManager.Sub_00516590(Emitter: TOSWBSoundEmitter);
begin
end;

procedure TOSWSoundManager.Sub_00516594(Emitter: TOSWBSoundEmitter);
begin
  Sub_00515C80(Emitter, 0);
end;

procedure TOSWSoundManager.Sub_0051659C(Emitter: TOSWBSoundEmitter);
begin
  Sub_00515C98(Emitter);
end;

procedure TOSWSoundManager.Sub_005165A4(Sample: TOSWSoundSample);
begin
end;

procedure TOSWSoundManager.Sub_005165A8;
var
  D, Best: Single;
  I, J: Integer;
  P: TOSWBSoundEmitter;
begin
  for I := FSources.Count - 1 downto 0 do
    Sub_00516304(I);
  for I := FPlayingSources.Count - 1 downto 0 do
    Sub_0051641C(I, FLastDeltaTime);
  for I := High(FGroupInfo) downto 0 do
  begin
    FGroupInfo[I].Owner := nil;
    Best := D7MaxSingle;  { Single $7F7FC99E as the original (0x51660F) }
    if FGroupInfo[I].Enabled then
      for J := FSources.Count - 1 downto 1 do
      begin
        P := TOSWBSoundEmitter(FSources.Sub_0089DF30(J));
        if I = P.FSource.FSoundGroup then
        begin
          D := Sub_004A396C(FListener.AbsolutePosition, P.Sub_004CC5C8.AbsolutePosition);
          if D < Best then
          begin
            FGroupInfo[I].Owner := P;
            Best := D;
          end;
        end;
      end;
  end;
  for I := FSources.Count - 1 downto 0 do
    Sub_005161D0(I);
end;

procedure TOSWSoundManager.Sub_005166C4;
var
  I: Integer;
  O: TOSWBSoundEmitter;
begin
  for I := FSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FSources.Sub_0089DF30(I));
    Sub_0051659C(O);
    Sub_00516734(O);
  end;
  for I := FPlayingSources.Count - 1 downto 0 do
  begin
    O := TOSWBSoundEmitter(FPlayingSources.Sub_0089DF30(I));
    Sub_00516734(O);
  end;
  FSources.Clear;
  FPlayingSources.Clear;
end;

procedure TOSWSoundManager.Sub_00516734(Emitter: TOSWBSoundEmitter);
begin
  Emitter.FManager := nil;
  Emitter.FPlaying := False;
  Emitter.Sub_00516FD8;
end;

procedure TOSWSoundManager.Sub_00516748(const ProgressTime: TProgressTimes);
begin
  if FActive then
  begin
    FUpdateCountdown := FUpdateCountdown - ProgressTime.deltaTime;
    if FUpdateCountdown < 0 then
    begin
      FUpdateCountdown := 1 / FUpdateFrequency;
      FLastDeltaTime := ProgressTime.newTime - FLastUpdateTime;
      FLastUpdateTime := ProgressTime.newTime;
      Sub_005165A8;
    end;
  end;
end;

function TOSWSoundManager.Sub_00516798: Single;
begin
  Result := -1;
end;

function TOSWSoundManager.Sub_005167A8: Boolean;
begin
  Result := False;
end;

function TOSWSoundManager.Sub_005167AC: Integer;
begin
  Result := 0;
end;

function TOSWSoundManager.Sub_005167B0: Integer;
begin
  Result := 0;
end;

function TOSWSoundManager.Sub_005167B4: Integer;
begin
  Result := 0;
end;

function TOSWSoundManager.Sub_005167B8(Group, Mode: Byte): Boolean;
begin
  Result := TOSWSoundPlayingMode(Mode) in FGroups[TOSWSoundVolumeGroup(Group)].Mode;
end;

procedure TOSWSoundManager.Sub_005167D8(Group, Mode: Byte; Value: Boolean);
var
  G: TOSWSoundVolumeGroup;
  M: TOSWSoundPlayingMode;
begin
  G := TOSWSoundVolumeGroup(Group);
  M := TOSWSoundPlayingMode(Mode);
  if Value then
  begin
    if not (M in FGroups[G].Mode) then
    begin
      Include(FGroups[G].Mode, M);
      if Mode = 0 then
        Sub_005158BC(Group)
      else if Mode = 1 then
        Sub_005159BC(Group);
    end;
  end
  else if M in FGroups[G].Mode then
  begin
    Exclude(FGroups[G].Mode, M);
    if Mode = 0 then
      Sub_00515968(Group)
    else if Mode = 1 then
      Sub_00515A68(Group);
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWBSoundEmitter }

constructor TOSWBSoundEmitter.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FFadeVolume := 1.0;
  FID := 0;
  FChannel := 0;
  FPlaying := False;
  FMute := False;
  FPosition := 0;
  FModes := [];
  FLastTime := 0;
  FSource := TOSWSoundSource.Create(nil);
  FManager := nil;
  FOnStart := nil;
  FOnStop := nil;
  FCurrentRange := 255;
end;

destructor TOSWBSoundEmitter.Destroy;
begin
  if FManager <> nil then
    FManager.Sub_00515C48(Self);
  FSource.Free;
  inherited Destroy;
end;

procedure TOSWBSoundEmitter.Assign(Source: TPersistent);
begin
  if Source is TOSWBSoundEmitter then
    FSource.Assign(TOSWBSoundEmitter(Source).FSource);
  inherited Assign(Source);
end;

procedure TOSWBSoundEmitter.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FSource.Sub_00515040(Writer);
  Writer.WriteBoolean(FPlaying);
end;

procedure TOSWBSoundEmitter.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FSource.Sub_00515100(Reader);
  FPlaying := Reader.ReadBoolean;
end;

procedure TOSWBSoundEmitter.Loaded;
begin
  inherited Loaded;
  if csDesigning in Sub_004CC5C8.ComponentState then
    Exit;
  Sub_00516B70(FPlaying, False, 0);
end;

class function TOSWBSoundEmitter.FriendlyName: AnsiString;
begin
  Result := 'Sound Emitter';
end;

class function TOSWBSoundEmitter.FriendlyDescription: AnsiString;
begin
  Result := 'A simple sound emitter behaviour';
end;

class function TOSWBSoundEmitter.UniqueItem: Boolean;
begin
  Result := False;
end;

procedure TOSWBSoundEmitter.Sub_004CC5F8(const ProgressTime: TProgressTimes);
begin
end;

function TOSWBSoundEmitter.Sub_00516980: Boolean;
begin
  Result := FPlaying;
end;

procedure TOSWBSoundEmitter.Sub_00516A80(DeltaTime: Double);
var
  L: Double;
begin
  if not FPause and FPlaying then
    case FFade of
      1:
        begin
          if cFadeEpsilon < FFadeTime then
            L := DeltaTime / FFadeTime
          else
            L := 1;
          FFadeVolume := FFadeVolume + L;
          if FFadeVolume >= 1 then
          begin
            FFadeVolume := 1;
            FFade := 0;
          end;
        end;
      2:
        begin
          if cFadeEpsilon < FFadeTime then
            L := DeltaTime / FFadeTime
          else
            L := 1;
          FFadeVolume := FFadeVolume - L;
          if FFadeVolume <= 0 then
          begin
            FFadeVolume := 0;
            FFade := 0;
            Sub_00516B70(False, False, 0);
          end;
        end;
    else
      FFadeVolume := 1;
    end;
end;

procedure TOSWBSoundEmitter.Sub_00516B70(Value, Fade: Boolean; FadeTime: Single);
begin
  if Value = FPlaying then
    Exit;
  if Value then
  begin
    if Sub_00514920 <> nil then
    begin
      if Fade then
      begin
        FFadeTime := Abs(FadeTime);
        FFadeVolume := 0;
        FFade := 1;
      end
      else
      begin
        FFadeTime := 0;
        FFadeVolume := 1;
        FFade := 0;
      end;
      FMute := False;
      FPause := False;
      Sub_00514920.Sub_005155D8(Self);
    end
    else if vShowNoManagerWarning then
      Sub_00891338('No Active Sound Manager.'#13#10'Make sure manager is created before emitter');
  end
  else if Fade then
  begin
    FFade := 2;
    FFadeTime := Abs(FadeTime);
  end
  else
    FManager.Sub_00515C48(Self);
end;

procedure TOSWBSoundEmitter.Sub_00516C54(Value: Boolean);
begin
  if Value = FMute then
    Exit;
  FMute := Value;
  if FManager = nil then
    Exit;
  FManager.Sub_00516054(Self, FMute, True);
end;

procedure TOSWBSoundEmitter.Sub_00516C78(Value: Boolean);
begin
  if Value = FPause then
    Exit;
  FPause := Value;
  if FManager = nil then
    Exit;
  FManager.Sub_0051610C(Self, FPause, True);
end;

function TOSWBSoundEmitter.Sub_00516C9C(const ListenerPos: TVector): Boolean;
var
  S, T: Single;
  R: TVector;
begin
  Result := False;
  if Sub_004CC5C8 <> nil then
  begin
    R := Sub_004A257C(ListenerPos, Sub_004CC5C8.AbsolutePosition);
    if FManager <> nil then
      R[1] := R[1] * FManager.FVerticalScale;
    S := Sub_004A3278(R);
    T := FSource.FVolumeRadius * FSource.FVolumeRadius;
    Result := S <= T;
  end;
end;

function TOSWBSoundEmitter.Sub_00516D1C(const ListenerPos: TVector; var Volume: Integer): Boolean;
var
  Dist, E: Single;
  D: TVector;
  Q: TOSWBaseSoundSource;
begin
  Volume := 0;
  Result := False;
  if Sub_004CC5C8 <> nil then
  begin
    D := Sub_004A257C(ListenerPos, Sub_004CC5C8.AbsolutePosition);
    if FManager <> nil then
      D[1] := D[1] * FManager.FVerticalScale;
    Dist := Sub_004A3278(D);
    Q := FSource;
    if FSource.FVolumeRadius * FSource.FVolumeRadius >= Dist then
    begin
      if Dist > EPSILON then
        Dist := Sqrt(Dist);
      if Dist <= Q.FMaxVolumeRadius then
      begin
        if (FManager = nil) or (FSource.Sub_005151E8 = nil) then
          Volume := Sub_004A6A5C(FSource.FVolume * FFadeVolume * FCurrentRange * FGroupFactor)
        else
          Volume := Sub_004A6A5C(FManager.FGroups[FSource.Sub_005151E8.FVolumeGroup].Volume
            * (FSource.FVolume * FFadeVolume * FCurrentRange * FGroupFactor));
      end
      else
      begin
        E := FSource.FVolumeRadius - FSource.FMaxVolumeRadius;
        if E < 0 then
          E := FSource.FVolumeRadius;
        Dist := Dist - FSource.FMaxVolumeRadius;
        Dist := Dist * Dist;
        E := E * E;
        if (FManager = nil) or (FSource.Sub_005151E8 = nil) then
          Volume := Sub_004A6A5C((E - Dist) / E * FSource.FVolume * FFadeVolume * FCurrentRange * FGroupFactor)
        else
          Volume := Sub_004A6A5C(FManager.FGroups[FSource.Sub_005151E8.FVolumeGroup].Volume
            * ((E - Dist) / E * FSource.FVolume * FFadeVolume * FCurrentRange * FGroupFactor));
      end;
      Result := True;
    end;
  end;
end;

function TOSWBSoundEmitter.Sub_00516F2C: Boolean;
begin
  Result := (FSource.Sub_005151E8 <> nil) and (FSource.Sub_005151E8.FDataSample <> nil)
    and FSource.Sub_005151E8.FDataSample.Sub_0051705C;
end;

function TOSWBSoundEmitter.Sub_00516F68: Boolean;
begin
  Result := (FSource.Sub_005151E8 <> nil) and (FSource.Sub_005151E8.FDataSample <> nil)
    and FSource.Sub_005151E8.FDataSample.Sub_00517060(FChannel);
end;

function TOSWBSoundEmitter.Sub_00516FA4: TOSWDataSampleBase;
begin
  if FSource.Sub_005151E8 <> nil then
  begin
    Result := FSource.Sub_005151E8.FDataSample;
    Exit;
  end;
  Result := nil;
end;

procedure TOSWBSoundEmitter.Sub_00516FC4;
begin
  if not Assigned(FOnStart) then
    Exit;
  FOnStart(Self);
end;

procedure TOSWBSoundEmitter.Sub_00516FD8;
begin
  if Assigned(FOnStop) then
    FOnStop(Self);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWDataSampleBase }

constructor TOSWDataSampleBase.Create;
begin
  inherited Create;
  FSampling := TOSWSoundSampling.Create(nil);
end;

destructor TOSWDataSampleBase.Destroy;
begin
  FSampling.Free;
  inherited Destroy;
end;

function TOSWDataSampleBase.Sub_0051705C: Boolean;
begin
  Result := False;
end;

function TOSWDataSampleBase.Sub_00517060(Channel: Integer): Boolean;
begin
  Result := False;
end;

initialization
  RegisterOSWCollectionItemClass(TOSWBSoundEmitter);
  vSoundLibraries := TList.Create;

finalization
  UnregisterOSWCollectionItemClass(TOSWBSoundEmitter);
  if vSoundLibraries <> nil then
  begin
    vSoundLibraries.Free;
    vSoundLibraries := nil;
  end;

end.
