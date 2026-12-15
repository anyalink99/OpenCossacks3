unit XSound;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface
uses Classes, OSWScene, OSWSerializer, OSWPersistentClasses, OSWSound, SysUtils, OSWMisc, XSoundLibrary, OSWObjects;


type
  TXSoundVolume = class(TOSWSphere) // @size $CC
  public
    FVolumeName: AnsiString; // @offset $C8
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @addr $833A58
    procedure SetPlaying(Value: Boolean); // @addr $833B50
    procedure SetMute(Value: Boolean); // @addr $833D50
    procedure SetPause(Value: Boolean); // @addr $833DA8
    procedure SaveToBinStream(Stream: TStream); // @addr $834050
    procedure LoadFromBinStream(Stream: TStream); // @addr $8342E0
    function GetSoundEmitter: TOSWBSoundEmitter; // @addr $833D1C
    function GetSoundSource: TOSWBaseSoundSource; // @addr $833D30
    function GetSoundLibrary: TXSoundLibrary; // @addr $833A44
    function GetSoundName: AnsiString; // @addr $833AE8
    procedure SetSoundName(const Value: AnsiString); // @addr $833B04
    function GetPlaying: Boolean; // @addr $833B3C
    function GetPriority: Integer; // @addr $833B6C
    procedure SetPriority(Value: Integer); // @addr $833B7C
    function GetVolume: Single; // @addr $833B94
    procedure SetVolume(Value: Single); // @addr $833BAC
    function GetMinDistance: Single; // @addr $833BC8
    procedure SetMinDistance(Value: Single); // @addr $833BE0
    function GetMaxDistance: Single; // @addr $833BFC
    procedure SetMaxDistance(Value: Single); // @addr $833C14
    function GetInsideConeAngle: Single; // @addr $833C30
    procedure SetInsideConeAngle(Value: Single); // @addr $833C48
    function GetOutsideConeAngle: Single; // @addr $833C64
    procedure SetOutsideConeAngle(Value: Single); // @addr $833C7C
    function GetConeOutsideVolume: Single; // @addr $833C98
    procedure SetConeOutsideVolume(Value: Single); // @addr $833CB0
    function GetNbLoops: Integer; // @addr $833CCC
    procedure SetNbLoops(Value: Integer); // @addr $833CDC
    function GetFrequency: Integer; // @addr $833CF4
    procedure SetFrequency(Value: Integer); // @addr $833D04
    function GetMute: Boolean; // @addr $833D40
    function GetPause: Boolean; // @addr $833D98
    function GetVolumeRadius: Single; // @addr $833A70
    procedure SetVolumeRadius(Value: Single); // @addr $833A88
    function GetMaxVolumeRadius: Single; // @addr $833AAC
    procedure SetMaxVolumeRadius(Value: Single); // @addr $833AC4
    function GetKillSndOutOfRad: Boolean; // @addr $833D68
    procedure SetKillSndOutOfRad(Value: Boolean); // @addr $833D7C
    function GetRandomOffset: Integer; // @addr $833DC0
    procedure SetRandomOffset(Value: Integer); // @addr $833DD4
    destructor Destroy; override; // @addr $833E6C
    procedure Assign(Source: TPersistent); override; // @addr $833E94
    constructor Create(AOwner: TComponent); override; // @addr $833DF0
  published
    property Name: AnsiString read FVolumeName write FVolumeName;
    property SoundLibrary: TXSoundLibrary read GetSoundLibrary write SetSoundLibrary;
    property SoundName: AnsiString read GetSoundName write SetSoundName;
    property Playing: Boolean read GetPlaying write SetPlaying;
    property Priority: Integer read GetPriority write SetPriority;
    property Volume: Single read GetVolume write SetVolume;
    property MinDistance: Single read GetMinDistance write SetMinDistance;
    property MaxDistance: Single read GetMaxDistance write SetMaxDistance;
    property VolumeRadius: Single read GetVolumeRadius write SetVolumeRadius;
    property MaxVolumeRadius: Single read GetMaxVolumeRadius write SetMaxVolumeRadius;
    property InsideConeAngle: Single read GetInsideConeAngle write SetInsideConeAngle;
    property OutsideConeAngle: Single read GetOutsideConeAngle write SetOutsideConeAngle;
    property ConeOutsideVolume: Single read GetConeOutsideVolume write SetConeOutsideVolume;
    property NbLoops: Integer read GetNbLoops write SetNbLoops;
    property Frequency: Integer read GetFrequency write SetFrequency;
    property SoundEmitter: TOSWBSoundEmitter read GetSoundEmitter;
    property SoundSource: TOSWBaseSoundSource read GetSoundSource;
    property Mute: Boolean read GetMute write SetMute;
    property Pause: Boolean read GetPause write SetPause;
    property RandomOffset: Integer read GetRandomOffset write SetRandomOffset;
    property KillSndOutOfRad: Boolean read GetKillSndOutOfRad write SetKillSndOutOfRad;
  end;

  TXSoundVolumes = class(TOSWBaseSceneObject) // @size $A8
  public
    FLibrary: TXSoundLibrary; // @offset $A0
    FPlaying: Boolean; // @offset $A4
    FMute: Boolean; // @offset $A5
    FPause: Boolean; // @offset $A6
    function GetPlaying: Boolean; // @addr $8345BC
    function GetMute: Boolean; // @addr $834614
    function GetPause: Boolean; // @addr $83466C
    constructor Create(AOwner: TComponent); override; // @addr $8346C4 @slot $2C
    destructor Destroy; override; // @addr $834710
    procedure Assign(Source: TPersistent); override; // @addr $834738 @slot $08
    procedure ClearSoundVolume; // @addr $834890
    procedure SaveToBinStream(Stream: TStream); // @addr $8348D8
    procedure LoadFromBinStream(Stream: TStream); // @addr $8349BC
    function GetSoundLibrary: TXSoundLibrary; // @addr $834564
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @addr $83456C
    procedure SetPlaying(Value: Boolean); // @addr $8345C4
    procedure SetMute(Value: Boolean); // @addr $83461C
    procedure SetPause(Value: Boolean); // @addr $834674
    function AddSoundVolume: TXSoundVolume; // @addr $834800
    function CountOfSoundVolume: Integer; // @addr $834898
    procedure LoadFromBinFile(const FileName: AnsiString); // @addr $834A90
    function GetSoundVolumeByIndex(Index: Integer): TXSoundVolume; // @unbound
    procedure RemoveSoundVolume(Index: Integer); // @unbound
    function GetSoundVolumeByName(AName: AnsiString): TXSoundVolume; // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
  published
    property SoundLibrary: TXSoundLibrary read GetSoundLibrary write SetSoundLibrary;
    property Playing: Boolean read GetPlaying write SetPlaying;
    property Mute: Boolean read GetMute write SetMute;
    property Pause: Boolean read GetPause write SetPause;
  end;

  TXAmbientThreadCollection = class;
  TXSoundCollection = class;
  TXSoundItem = class;

  TXAmbientThreadItem = class;

  TSoundItemEvent = procedure(Item: TObject) of object;


  TXSoundItem = class(TCollectionItem) // @size $20
  public
    FChanges: TOSWSoundSourceChanges; // @offset $0C
    FName: AnsiString; // @offset $10
    FDelay: Single; // @offset $14
    FVolume: Single; // @offset $18
    FFrequency: Integer; // @offset $1C
    constructor Create(Collection: TCollection); override; // @addr $834AF0
    destructor Destroy; override; // @addr $834B40
    procedure SetSoundName(const Value: AnsiString); // @addr $834BCC
    procedure Assign(Source: TPersistent); override; // @addr $834C28
    procedure LoadFromBinStream(Stream: TStream); // @addr $834C64
    procedure SaveToBinStream(Stream: TStream); // @addr $834CE8
    procedure LoadFromStruct(Parser: TOSWParserStruct); // @addr $834D30
    procedure SetDelay(Value: Single); // @addr $834B68
    procedure SetFrequency(Value: Integer); // @addr $834BAC
    procedure SetVolume(Value: Single); // @addr $834BFC
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property SoundName: AnsiString read FName write SetSoundName;
    property Delay: Single read FDelay write SetDelay;
    property Volume: Single read FVolume write SetVolume;
    property Frequency: Integer read FFrequency write SetFrequency;
    property Changes: TOSWSoundSourceChanges read FChanges;
  end;

  TXSoundCollection = class(TCollection) // @size $28
  public
    FOnRemoving: TSoundItemEvent; // @offset $18
    FOnAdded: TSoundItemEvent; // @offset $20
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override; // @addr $834EB4 @slot $14
    constructor Create; // @addr $834EF4
    destructor Destroy; override; // @addr $834F40
    procedure Assign(Source: TPersistent); override; // @addr $834F68
    procedure SaveToBinStream(Stream: TStream); // @addr $834FD4
    procedure LoadFromStruct(Parser: TOSWParserStruct); // @addr $835030
    procedure LoadFromBinStream(Stream: TStream); // @addr $835078
    function GetItems(Index: Integer): TXSoundItem; // @addr $834E0C
    function GetItemByName(AName: AnsiString): TXSoundItem; // @addr $834E34
    function Add(AName: AnsiString): TXSoundItem; // @addr $834F70
    procedure SetItems(Index: Integer; Value: TXSoundItem); // @unbound
    function FindItemID(ID: Integer): TXSoundItem; // @unbound
    function FindName(const AName: AnsiString): TXSoundItem; // @unbound
    function FindIndex(const AName: AnsiString): Integer; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXAmbientThreadItem = class(TObject) // @size $44
  public
    FName: AnsiString; // @offset $04
    FSounds: TXSoundCollection; // @offset $08
    FEmitter: TOSWBSoundEmitter; // @offset $0C
    FPlaying: Boolean; // @offset $10
    FMute: Boolean; // @offset $11
    FPause: Boolean; // @offset $12
    FLoop: Boolean; // @offset $13
    FPriority: Integer; // @offset $14
    FFadeOnClear: Boolean; // @offset $18
    FRemainingDelay: Double; // @offset $20
    FActiveSound: TXSoundItem; // @offset $28
    FOwner: TXAmbientThreadCollection; // @offset $2C
    FLowRange: Single; // @offset $30
    FHighRange: Single; // @offset $34
    FUseRanges: Boolean; // @offset $38
    FCurrentRange: Byte; // @offset $39
    FFadeIn: Boolean; // @offset $3A
    FFadeTime: Single; // @offset $3C
    FDetached: Boolean; // @offset $40
    FCurrentRangeFloat: Single; // High-FPS smooth range volume accumulator
    constructor Create(AOwner: TXAmbientThreadCollection); virtual; // @addr $8358B4 @slot $00
    destructor Destroy; override; // @addr $8359A0
    procedure UpdateActiveSound; // @addr $835DCC
    function GetActiveSoundName: AnsiString; // @addr $835EE4
    procedure OnDelSound(Item: TObject); // @addr $835F60
    procedure UpdateListener; // @addr $836008
    procedure OnAddSound(Item: TObject); // @addr $8364AC
    procedure SetMute(Value: Boolean); // @addr $835D10
    procedure SetLoops(Value: Boolean); // @addr $835D28
    procedure SetPause(Value: Boolean); // @addr $835D9C
    procedure SetPriority(Value: Integer); // @addr $835DB4
    procedure SetActiveSound(Item: TXSoundItem); // @addr $835F0C
    procedure SetPlaying(Value, Fading: Boolean; FadeTime: Single); // @addr $8364D0
    procedure SetUseRange(Value: Boolean); // @addr $836AC4
    procedure UpdateSoundLibrary; // @addr $836058
    procedure ResetDelay; // @addr $836AEC
    procedure DoProgress(DeltaTime: Double); // @addr $8359F4
    function GetActiveSoundIndex: Integer; // @addr $835ED0
    procedure SetActiveSoundIndex(Index: Integer); // @addr $835F28
    procedure LoadFromBinStream(Stream: TStream); // @addr $8365B0
    procedure SaveToBinStream(Stream: TStream); // @addr $8369EC
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $83675C
    function GetIndex: Integer; // @unbound
    procedure SetActiveSoundName(const AName: AnsiString); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXAmbientThreadCollection = class(TObject) // @size $14
  public
    FProject: TObject; // @offset $04
    FClearing: Boolean; // @offset $08
    FItems: TPersistentObjectList; // @offset $0C
    FLibrary: TXSoundLibrary; // @offset $10
    constructor Create; // @addr $836070
    destructor Destroy; override; // @addr $8360B8
    procedure Assign(Source: TXAmbientThreadCollection); virtual; // @addr $836398 @slot $00
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @addr $836364
    function GetListener: TOSWBaseSceneObject; // @addr $836314
    function AddThread(AName: AnsiString): TXAmbientThreadItem; // @addr $8360E0
    function GetItem(Index: Integer): TXAmbientThreadItem; // @addr $836280
    function GetItemByName(AName: AnsiString): TXAmbientThreadItem; // @addr $836294
    function GetCount: Integer; // @addr $8364A4
    procedure SaveToBinStream(Stream: TStream); // @addr $83643C
    procedure LoadFromBinStream(Stream: TStream); // @addr $8363A8
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $8363F4
    procedure Clear; // @addr $83616C
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $83632C
    procedure Delete(Index: Integer); // @addr $83619C
    procedure UpdateListener; // @unbound
    procedure OnGroupChanged(Item: TXAmbientThreadItem); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXSoundInterface = (smiNone, smiFMOD, smiBASS, smiOpenAL); // @size $01

  TXSoundManager = class(TObject) // @size $8
  public
    FBackend: TXSoundInterface; // @offset $04
    procedure SetSoundInterface(Value: TXSoundInterface); // @addr $8350C4
    function GetSoundInterface: TXSoundInterface; // @addr $835144
    function GetActive: Boolean; // @addr $8351B4
    function GetMasterVolume: Single; // @addr $835228
    procedure SetActive(Value: Boolean); // @addr $835180
    constructor Create; // @addr $835478
    procedure SetListener(Value: TOSWBaseSceneObject); // @addr $83524C
    function GetMaxChannels: Integer; // @addr $8351F0
    procedure SetMaxChannels(Value: Integer); // @addr $8351D4
    function GetOutputFrequency: Integer; // @addr $8352B4
    procedure SetOutputFrequency(Value: Integer); // @addr $8352CC
    function GetUpdateFrequency: Single; // @addr $8352E8
    procedure SetUpdateFrequency(Value: Single); // @addr $83530C
    function GetDistanceFactor: Single; // @addr $83532C
    procedure SetDistanceFactor(Value: Single); // @addr $835350
    function GetRollOffFactor: Single; // @addr $835370
    procedure SetRollOffFactor(Value: Single); // @addr $835394
    function GetDopplerFactor: Single; // @addr $8353B4
    procedure SetDopplerFactor(Value: Single); // @addr $8353D8
    function GetSoundEnvironment: TOSWSoundEnvironment; // @addr $83529C
    procedure SetSoundEnvironment(Value: TOSWSoundEnvironment); // @addr $835280
    procedure SetMasterVolume(Value: Single); // @addr $835208
    procedure SetSoundGroupInfo(Index: Integer; const Settings: TOSWSoundGroupInfo); // @addr $835508
    destructor Destroy; override; // @addr $8354CC
    function GetListener: TOSWBaseSceneObject; // @addr $835268
    function GetHeightFactor: Single; // @addr $8353F8
    procedure SetHeightFactor(Value: Single); // @addr $83541C
    function GetScaleFactor: Single; // @addr $835438
    procedure SetScaleFactor(Value: Single); // @addr $83545C
    procedure LoadFromFile(const FileName: AnsiString); // @addr $835544
    function GetActiveManager: TOSWSoundManager; // @addr $8351CC
    procedure DoProgress(const Times: TProgressTimes); // @addr $835528
  published
    property SoundInterface: TXSoundInterface read GetSoundInterface write SetSoundInterface;
    property ActiveManager: TOSWSoundManager read GetActiveManager;
    property Active: Boolean read GetActive write SetActive;
    property MaxChannels: Integer read GetMaxChannels write SetMaxChannels;
    property MasterVolume: Single read GetMasterVolume write SetMasterVolume;
    property Listener: TOSWBaseSceneObject read GetListener write SetListener;
    property Environment: TOSWSoundEnvironment read GetSoundEnvironment write SetSoundEnvironment;
    property OutputFrequency: Integer read GetOutputFrequency write SetOutputFrequency;
    property UpdateFrequency: Single read GetUpdateFrequency write SetUpdateFrequency;
    property DistanceFactor: Single read GetDistanceFactor write SetDistanceFactor;
    property RollOffFactor: Single read GetRollOffFactor write SetRollOffFactor;
    property DopplerFactor: Single read GetDopplerFactor write SetDopplerFactor;
    property HeightFactor: Single read GetHeightFactor write SetHeightFactor;
    property ScaleFactor: Single read GetScaleFactor write SetScaleFactor;
  end;

function ValidateSoundInterface: TXSoundInterface; // @addr $833A28

const
  cTOSWSoundEnvironment: array[TOSWSoundEnvironment] of AnsiString = (
    'seDefault', 'sePaddedCell', 'seRoom',
    'seBathroom', 'seLivingRoom', 'seStoneroom',
    'seAuditorium', 'seConcertHall', 'seCave',
    'seArena', 'seHangar', 'seCarpetedHallway',
    'seHallway', 'seStoneCorridor', 'seAlley',
    'seForest', 'seCity', 'seMountains',
    'seQuarry', 'sePlain', 'seParkingLot',
    'seSewerPipe', 'seUnderWater', 'seDrugged',
    'seDizzy', 'sePsychotic'); // @addr $8FA75C

implementation

uses OSWState, OSWTexture, debug, {$IFNDEF CPUX86_64}OSWSMFMOD, {$ENDIF}OSWSMOpenAL, OSWGeometry, XCamera, XProject, OSWApplicationFileIO, XMisc;

{ @routine $833A28 ValidateSoundInterface }
function ValidateSoundInterface: TXSoundInterface;
begin
  if IsOpenALExists then Result := smiOpenAL
{$IFNDEF CPUX86_64}
  else if IsFMODExists then Result := smiFMOD
{$ENDIF}
  else Result := smiNone;
end;
{ @end $833A28 }

{ @routine $833A44 TXSoundVolume_GetSoundLibrary }
function TXSoundVolume.GetSoundLibrary: TXSoundLibrary;
begin
  Result := TXSoundLibrary(GetSoundSource.GetSoundLibrary);
end;
{ @end $833A44 }

{ @routine $833A58 TXSoundVolume_SetSoundLibrary }
procedure TXSoundVolume.SetSoundLibrary(Value: TXSoundLibrary);
begin
  GetSoundSource.SetSoundLibrary(Value);
end;
{ @end $833A58 }

{ @routine $833A70 TXSoundVolume_GetVolumeRadius }
function TXSoundVolume.GetVolumeRadius: Single;
begin
  Result := GetSoundSource.FRadius;
end;
{ @end $833A70 }

{ @routine $833A88 TXSoundVolume_SetVolumeRadius }
procedure TXSoundVolume.SetVolumeRadius(Value: Single);
begin
  GetSoundSource.SetVolumeRadius(Value);
  inherited SetRadius(Value);
end;
{ @end $833A88 }

{ @routine $833AAC TXSoundVolume_GetMaxVolumeRadius }
function TXSoundVolume.GetMaxVolumeRadius: Single;
begin
  Result := GetSoundSource.FMaxRadius;
end;
{ @end $833AAC }

{ @routine $833AC4 TXSoundVolume_SetMaxVolumeRadius }
procedure TXSoundVolume.SetMaxVolumeRadius(Value: Single);
begin
  GetSoundSource.SetMaxVolumeRadius(Value);
  inherited SetRadius(Value);
end;
{ @end $833AC4 }

{ @routine $833AE8 TXSoundVolume_GetSoundName }
function TXSoundVolume.GetSoundName: AnsiString;
begin
  Result := GetSoundSource.FSourceName;
end;
{ @end $833AE8 }

{ @routine $833B04 TXSoundVolume_SetSoundName }
procedure TXSoundVolume.SetSoundName(const Value: AnsiString);
begin
  GetSoundSource.SetSoundName(Value);
  if GetSoundSource.Sample <> nil then GetSoundSource.Sample.FRequested := True;
end;
{ @end $833B04 }

{ @routine $833B3C TXSoundVolume_GetPlaying }
function TXSoundVolume.GetPlaying: Boolean;
begin
  Result := GetSoundEmitter.GetPlaying;
end;
{ @end $833B3C }

{ @routine $833B50 TXSoundVolume_SetPlaying }
procedure TXSoundVolume.SetPlaying(Value: Boolean);
begin
  GetSoundEmitter.SetPlaying(Value, False, 0);
end;
{ @end $833B50 }

{ @routine $833B6C TXSoundVolume_GetPriority }
function TXSoundVolume.GetPriority: Integer;
begin
  Result := GetSoundSource.FPriority;
end;
{ @end $833B6C }

{ @routine $833B7C TXSoundVolume_SetPriority }
procedure TXSoundVolume.SetPriority(Value: Integer);
begin
  GetSoundSource.SetPriority(Value);
end;
{ @end $833B7C }

{ @routine $833B94 TXSoundVolume_GetVolume }
function TXSoundVolume.GetVolume: Single;
begin
  Result := GetSoundSource.FVolume;
end;
{ @end $833B94 }

{ @routine $833BAC TXSoundVolume_SetVolume }
procedure TXSoundVolume.SetVolume(Value: Single);
begin
  GetSoundSource.SetVolume(Value);
end;
{ @end $833BAC }

{ @routine $833BC8 TXSoundVolume_GetMinDistance }
function TXSoundVolume.GetMinDistance: Single;
begin
  Result := GetSoundSource.FMinDist;
end;
{ @end $833BC8 }

{ @routine $833BE0 TXSoundVolume_SetMinDistance }
procedure TXSoundVolume.SetMinDistance(Value: Single);
begin
  GetSoundSource.SetMinDistance(Value);
end;
{ @end $833BE0 }

{ @routine $833BFC TXSoundVolume_GetMaxDistance }
function TXSoundVolume.GetMaxDistance: Single;
begin
  Result := GetSoundSource.FMaxDist;
end;
{ @end $833BFC }

{ @routine $833C14 TXSoundVolume_SetMaxDistance }
procedure TXSoundVolume.SetMaxDistance(Value: Single);
begin
  GetSoundSource.SetMaxDistance(Value);
end;
{ @end $833C14 }

{ @routine $833C30 TXSoundVolume_GetInsideConeAngle }
function TXSoundVolume.GetInsideConeAngle: Single;
begin
  Result := GetSoundSource.FInsideConeAngle;
end;
{ @end $833C30 }

{ @routine $833C48 TXSoundVolume_SetInsideConeAngle }
procedure TXSoundVolume.SetInsideConeAngle(Value: Single);
begin
  GetSoundSource.SetInsideConeAngle(Value);
end;
{ @end $833C48 }

{ @routine $833C64 TXSoundVolume_GetOutsideConeAngle }
function TXSoundVolume.GetOutsideConeAngle: Single;
begin
  Result := GetSoundSource.FOutsideConeAngle;
end;
{ @end $833C64 }

{ @routine $833C7C TXSoundVolume_SetOutsideConeAngle }
procedure TXSoundVolume.SetOutsideConeAngle(Value: Single);
begin
  GetSoundSource.SetOutsideConeAngle(Value);
end;
{ @end $833C7C }

{ @routine $833C98 TXSoundVolume_GetConeOutsideVolume }
function TXSoundVolume.GetConeOutsideVolume: Single;
begin
  Result := GetSoundSource.FConeOutsideVolume;
end;
{ @end $833C98 }

{ @routine $833CB0 TXSoundVolume_SetConeOutsideVolume }
procedure TXSoundVolume.SetConeOutsideVolume(Value: Single);
begin
  GetSoundSource.SetConeOutsideVolume(Value);
end;
{ @end $833CB0 }

{ @routine $833CCC TXSoundVolume_GetNbLoops }
function TXSoundVolume.GetNbLoops: Integer;
begin
  Result := GetSoundSource.FLoops;
end;
{ @end $833CCC }

{ @routine $833CDC TXSoundVolume_SetNbLoops }
procedure TXSoundVolume.SetNbLoops(Value: Integer);
begin
  GetSoundSource.SetNbLoops(Value);
end;
{ @end $833CDC }

{ @routine $833CF4 TXSoundVolume_GetFrequency }
function TXSoundVolume.GetFrequency: Integer;
begin
  Result := GetSoundSource.FFrequency;
end;
{ @end $833CF4 }

{ @routine $833D04 TXSoundVolume_SetFrequency }
procedure TXSoundVolume.SetFrequency(Value: Integer);
begin
  GetSoundSource.SetFrequency(Value);
end;
{ @end $833D04 }

{ @routine $833D1C TXSoundVolume_GetSoundEmitter }
function TXSoundVolume.GetSoundEmitter: TOSWBSoundEmitter;
begin
  Result := GetOrCreateSoundEmitter(Behaviours);
end;
{ @end $833D1C }

{ @routine $833D30 TXSoundVolume_GetSoundSource }
function TXSoundVolume.GetSoundSource: TOSWBaseSoundSource;
begin
  Result := GetSoundEmitter.FSource;
end;
{ @end $833D30 }

{ @routine $833D40 TXSoundVolume_GetMute }
function TXSoundVolume.GetMute: Boolean;
begin
  Result := GetSoundEmitter.FMute;
end;
{ @end $833D40 }

{ @routine $833D50 TXSoundVolume_SetMute }
procedure TXSoundVolume.SetMute(Value: Boolean);
begin
  GetSoundEmitter.SetMute(Value);
end;
{ @end $833D50 }

{ @routine $833D68 TXSoundVolume_GetKillSndOutOfRad }
function TXSoundVolume.GetKillSndOutOfRad: Boolean;
begin
  Result := GetSoundEmitter.FSource.FKillSndOutRad;
end;
{ @end $833D68 }

{ @routine $833D7C TXSoundVolume_SetKillSndOutOfRad }
procedure TXSoundVolume.SetKillSndOutOfRad(Value: Boolean);
begin
  GetSoundEmitter.FSource.SetKillSndOutOfRad(Value);
end;
{ @end $833D7C }

{ @routine $833D98 TXSoundVolume_GetPause }
function TXSoundVolume.GetPause: Boolean;
begin
  Result := GetSoundEmitter.FPause;
end;
{ @end $833D98 }

{ @routine $833DA8 TXSoundVolume_SetPause }
procedure TXSoundVolume.SetPause(Value: Boolean);
begin
  GetSoundEmitter.SetPause(Value);
end;
{ @end $833DA8 }

{ @routine $833DC0 TXSoundVolume_GetRandomOffset }
function TXSoundVolume.GetRandomOffset: Integer;
begin
  Result := GetSoundEmitter.FSource.FRandomOffset;
end;
{ @end $833DC0 }

{ @routine $833DD4 TXSoundVolume_SetRandomOffset }
procedure TXSoundVolume.SetRandomOffset(Value: Integer);
begin
  GetSoundEmitter.FSource.SetRandomOffset(Value);
end;
{ @end $833DD4 }

{ @routine $833DF0 TXSoundVolume_Create }
constructor TXSoundVolume.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVolumeName := '';
  inherited SetRadius(1);
  Material.BackProperties.SetPolygonMode(pmLines);
  Material.FrontProperties.SetPolygonMode(pmLines);
  ObjectStyle := [osDirectDraw];
end;
{ @end $833DF0 }

{ @routine $833E6C TXSoundVolume_Destroy }
destructor TXSoundVolume.Destroy;
begin
  inherited Destroy;
end;
{ @end $833E6C }

{ @routine $833E94 TXSoundVolume_Assign }
procedure TXSoundVolume.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXSoundVolume then
    with TXSoundVolume(Source) do
    begin
      Self.FVolumeName := FVolumeName;
      Self.SetSoundLibrary(GetSoundLibrary);
      Self.SetSoundName(GetSoundName);
      Self.SetPlaying(GetPlaying);
      Self.SetPriority(GetPriority);
      Self.SetVolume(GetVolume);
      Self.SetMinDistance(GetMinDistance);
      Self.SetMaxDistance(GetMaxDistance);
      Self.SetInsideConeAngle(GetInsideConeAngle);
      Self.SetOutsideConeAngle(GetOutsideConeAngle);
      Self.SetConeOutsideVolume(GetConeOutsideVolume);
      Self.SetNbLoops(GetNbLoops);
      Self.SetFrequency(GetFrequency);
      Self.SetMute(GetMute);
      Self.SetPause(GetPause);
      Self.SetVolumeRadius(GetVolumeRadius);
      Self.SetMaxVolumeRadius(GetMaxVolumeRadius);
      Self.SetKillSndOutOfRad(GetKillSndOutOfRad);
      Self.SetRandomOffset(GetRandomOffset);
    end;
end;
{ @end $833E94 }

{ @routine $834050 TXSoundVolume_SaveToBinStream }
procedure TXSoundVolume.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Number: Integer;
  Level: Single;
  X, Y, Z: Single;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, FVolumeName);
    if GetSoundLibrary <> nil then
    begin
      SaveStrStream(Stream, GetSoundLibrary.FNameLibrary);
      SaveStrStream(Stream, GetSoundLibrary.FFileNameLibrary);
    end
    else
    begin
      SaveStrStream(Stream, '');
      SaveStrStream(Stream, '');
    end;
    SaveStrStream(Stream, GetSoundName);
    Flag := GetPlaying;
    Stream.Write(Flag, SizeOf(Flag));
    Number := GetPriority;
    Stream.Write(Number, SizeOf(Number));
    Level := GetVolume;
    Stream.Write(Level, SizeOf(Level));
    Level := GetMinDistance;
    Stream.Write(Level, SizeOf(Level));
    Level := GetMaxDistance;
    Stream.Write(Level, SizeOf(Level));
    Level := GetInsideConeAngle;
    Stream.Write(Level, SizeOf(Level));
    Level := GetOutsideConeAngle;
    Stream.Write(Level, SizeOf(Level));
    Level := GetConeOutsideVolume;
    Stream.Write(Level, SizeOf(Level));
    Number := GetNbLoops;
    Stream.Write(Number, SizeOf(Number));
    Number := GetFrequency;
    Stream.Write(Number, SizeOf(Number));
    Flag := GetMute;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := GetPause;
    Stream.Write(Flag, SizeOf(Flag));
    X := FPosition.FCoords[0];
    Y := FPosition.FCoords[1];
    Z := FPosition.FCoords[2];
    Stream.Write(X, SizeOf(X));
    Stream.Write(Y, SizeOf(Y));
    Stream.Write(Z, SizeOf(Z));
    Level := GetVolumeRadius;
    Stream.Write(Level, SizeOf(Level));
    Number := GetRandomOffset;
    Stream.Write(Number, SizeOf(Number));
    Flag := GetKillSndOutOfRad;
    Stream.Write(Flag, SizeOf(Flag));
    Level := GetMaxVolumeRadius;
    Stream.Write(Level, SizeOf(Level));
  end;
end;
{ @end $834050 }

{ @routine $8342E0 TXSoundVolume_LoadFromBinStream }
procedure TXSoundVolume.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Number: Integer;
  Level: Single;
  Text: AnsiString;
  X, Y, Z: Single;
begin
  if Assigned(Stream) then
  begin
    Flag := False;
    Number := 0;
    Level := 0;
    X := 0;
    Y := 0;
    Z := 0;
    FVolumeName := LoadStrStream(Stream);
    Text := LoadStrStream(Stream);
    Text := LoadStrStream(Stream);
    Text := LoadStrStream(Stream);
    SetSoundName(Text);
    Stream.Read(Flag, SizeOf(Flag));
    SetPlaying(Flag);
    Stream.Read(Number, SizeOf(Number));
    SetPriority(Number);
    Stream.Read(Level, SizeOf(Level));
    SetVolume(Level);
    Stream.Read(Level, SizeOf(Level));
    SetMinDistance(Level);
    Stream.Read(Level, SizeOf(Level));
    SetMaxDistance(Level);
    Stream.Read(Level, SizeOf(Level));
    SetInsideConeAngle(Level);
    Stream.Read(Level, SizeOf(Level));
    SetOutsideConeAngle(Level);
    Stream.Read(Level, SizeOf(Level));
    SetConeOutsideVolume(Level);
    Stream.Read(Number, SizeOf(Number));
    SetNbLoops(Number);
    Stream.Read(Number, SizeOf(Number));
    SetFrequency(Number);
    Stream.Read(Flag, SizeOf(Flag));
    SetMute(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    SetPause(Flag);
    Stream.Read(X, SizeOf(X));
    Stream.Read(Y, SizeOf(Y));
    Stream.Read(Z, SizeOf(Z));
    FPosition.SetCoordinate(0, X);
    FPosition.SetCoordinate(1, Y);
    FPosition.SetCoordinate(2, Z);
    Stream.Read(Level, SizeOf(Level));
    SetVolumeRadius(Level);
    Stream.Read(Number, SizeOf(Number));
    SetRandomOffset(Number);
    Stream.Read(Flag, SizeOf(Flag));
    SetKillSndOutOfRad(Flag);
    Stream.Read(Level, SizeOf(Level));
    SetMaxVolumeRadius(Level);
  end;
end;
{ @end $8342E0 }

{ @routine $834564 TXSoundVolumes_GetSoundLibrary }
function TXSoundVolumes.GetSoundLibrary: TXSoundLibrary;
begin
  Result := FLibrary;
end;
{ @end $834564 }

{ @routine $83456C TXSoundVolumes_SetSoundLibrary }
procedure TXSoundVolumes.SetSoundLibrary(Value: TXSoundLibrary);
var
  I: Integer;
begin
  FLibrary := Value;
  for I := 0 to GetCount - 1 do
    if Get(I) is TXSoundVolume then
      TXSoundVolume(Get(I)).SetSoundLibrary(FLibrary);
end;
{ @end $83456C }

{ @routine $8345BC TXSoundVolumes_GetPlaying }
function TXSoundVolumes.GetPlaying: Boolean;
begin
  Result := FPlaying;
end;
{ @end $8345BC }

{ @routine $8345C4 TXSoundVolumes_SetPlaying }
procedure TXSoundVolumes.SetPlaying(Value: Boolean);
var
  I: Integer;
begin
  FPlaying := Value;
  for I := 0 to GetCount - 1 do
    if Get(I) is TXSoundVolume then
      TXSoundVolume(Get(I)).SetPlaying(FPlaying);
end;
{ @end $8345C4 }

{ @routine $834614 TXSoundVolumes_GetMute }
function TXSoundVolumes.GetMute: Boolean;
begin
  Result := FMute;
end;
{ @end $834614 }

{ @routine $83461C TXSoundVolumes_SetMute }
procedure TXSoundVolumes.SetMute(Value: Boolean);
var
  I: Integer;
begin
  FMute := Value;
  for I := 0 to GetCount - 1 do
    if Get(I) is TXSoundVolume then
      TXSoundVolume(Get(I)).SetMute(FMute);
end;
{ @end $83461C }

{ @routine $83466C TXSoundVolumes_GetPause }
function TXSoundVolumes.GetPause: Boolean;
begin
  Result := FPause;
end;
{ @end $83466C }

{ @routine $834674 TXSoundVolumes_SetPause }
procedure TXSoundVolumes.SetPause(Value: Boolean);
var
  I: Integer;
begin
  FPause := Value;
  for I := 0 to GetCount - 1 do
    if Get(I) is TXSoundVolume then
      TXSoundVolume(Get(I)).SetPause(FPause);
end;
{ @end $834674 }

{ @routine $8346C4 TXSoundVolumes_Create }
constructor TXSoundVolumes.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPlaying := True;
  FMute := False;
  FPause := False;
end;
{ @end $8346C4 }

{ @routine $834710 TXSoundVolumes_Destroy }
destructor TXSoundVolumes.Destroy;
begin
  inherited Destroy;
end;
{ @end $834710 }

{ @routine $834738 TXSoundVolumes_Assign }
procedure TXSoundVolumes.Assign(Source: TPersistent);
var
  Volume: TXSoundVolume;
  Index: Integer;
begin
  inherited;
  if Source is TXSoundVolumes then
  begin
    ClearSoundVolume;
    with TXSoundVolumes(Source) do
    begin
      Self.SetSoundLibrary(GetSoundLibrary);
      for Index := 0 to GetCount - 1 do
        if TXSoundVolumes(Source).Get(Index) is TXSoundVolume then
        begin
          Volume := Self.AddSoundVolume;
          Volume.Assign(TXSoundVolumes(Source).Get(Index));
          Volume.SetSoundLibrary(Self.GetSoundLibrary);
        end;
    end;
    with TXSoundVolumes(Source) do
    begin
      Self.FPlaying := FPlaying;
      Self.FMute := FMute;
      Self.FPause := FPause;
    end;
  end;
end;
{ @end $834738 }

{ @routine $834800 TXSoundVolumes_AddSoundVolume }
function TXSoundVolumes.AddSoundVolume: TXSoundVolume;
begin
  Result := TXSoundVolume(AddNewChild(TXSoundVolume));
  Result.Name := 'soundvolume' + IntToStr(Result.GetIndex);
  Result.SetSoundLibrary(GetSoundLibrary);
end;
{ @end $834800 }

{ @routine $834890 TXSoundVolumes_ClearSoundVolume }
procedure TXSoundVolumes.ClearSoundVolume;
begin
  DeleteChildren;
end;
{ @end $834890 }

function TXSoundVolumes.GetSoundVolumeByIndex(Index: Integer): TXSoundVolume;
var
  I, VolumeIndex: Integer;
begin
  VolumeIndex := 0;
  Result := nil;
  if (Index >= 0) and (Index < CountOfSoundVolume) then
    for I := 0 to GetCount - 1 do
      if Get(I) is TXSoundVolume then
      begin
        if VolumeIndex = Index then
        begin
          Result := TXSoundVolume(Get(I));
          Break;
        end;
        VolumeIndex := VolumeIndex + 1;
      end;
end;

function TXSoundVolumes.GetSoundVolumeByName(AName: AnsiString): TXSoundVolume;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetCount - 1 do
    if (Get(I) is TXSoundVolume) and SameText(TXSoundVolume(Get(I)).FVolumeName, AName) then
    begin
      Result := TXSoundVolume(Get(I));
      Break;
    end;
end;

procedure TXSoundVolumes.RemoveSoundVolume(Index: Integer);
var
  I, VolumeIndex: Integer;
begin
  VolumeIndex := 0;
  if (Index >= 0) and (Index < CountOfSoundVolume) then
    for I := 0 to GetCount - 1 do
      if Get(I) is TXSoundVolume then
      begin
        if VolumeIndex = Index then
        begin
          Get(I).Destroy;
          Break;
        end;
        VolumeIndex := VolumeIndex + 1;
      end;
end;

{ @routine $834898 TXSoundVolumes_CountOfSoundVolume }
function TXSoundVolumes.CountOfSoundVolume: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to GetCount - 1 do
    if Get(I) is TXSoundVolume then Result := Result + 1;
end;
{ @end $834898 }

{ @routine $8348D8 TXSoundVolumes_SaveToBinStream }
procedure TXSoundVolumes.SaveToBinStream(Stream: TStream);
var
  Count, I: Integer;
begin
  if Assigned(Stream) then
  begin
    if GetSoundLibrary <> nil then
    begin
      SaveStrStream(Stream, GetSoundLibrary.FNameLibrary);
      SaveStrStream(Stream, GetSoundLibrary.FFileNameLibrary);
    end
    else
    begin
      SaveStrStream(Stream, '');
      SaveStrStream(Stream, '');
    end;
    Stream.Write(FPlaying, SizeOf(FPlaying));
    Stream.Write(FMute, SizeOf(FMute));
    Stream.Write(FPause, SizeOf(FPause));
    Count := CountOfSoundVolume;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to GetCount - 1 do
      if Get(I) is TXSoundVolume then
        TXSoundVolume(Get(I)).SaveToBinStream(Stream);
  end;
end;
{ @end $8348D8 }

{ @routine $8349BC TXSoundVolumes_LoadFromBinStream }
procedure TXSoundVolumes.LoadFromBinStream(Stream: TStream);
var
  I: Integer;
  LibraryName, LibraryFileName: AnsiString;
begin
  if Assigned(Stream) then
  begin
    ClearSoundVolume;
    LibraryName := LoadStrStream(Stream);
    LibraryFileName := LoadStrStream(Stream);
    Stream.Read(FPlaying, SizeOf(FPlaying));
    Stream.Read(FMute, SizeOf(FMute));
    Stream.Read(FPause, SizeOf(FPause));
    I := 0;
    Stream.Read(I, SizeOf(I));
    for I := I - 1 downto 0 do
      AddSoundVolume.LoadFromBinStream(Stream);
  end;
end;
{ @end $8349BC }

procedure TXSoundVolumes.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    if Stream <> nil then
      try
        SaveToBinStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;

{ @routine $834A90 TXSoundVolumes_LoadFromBinFile }
procedure TXSoundVolumes.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    if Stream <> nil then
      try
        LoadFromBinStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;
{ @end $834A90 }

{ @routine $834AF0 TXSoundItem_Create }
constructor TXSoundItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := '';
  FDelay := 0;
  FVolume := 1;
  FFrequency := -1;
end;
{ @end $834AF0 }

{ @routine $834B40 TXSoundItem_Destroy }
destructor TXSoundItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $834B40 }

{ @routine $834B68 TXSoundItem_SetDelay }
procedure TXSoundItem.SetDelay(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if FDelay <> Value then
  begin
    FChanges := FChanges + [sscStatus];
    FDelay := Value;
  end;
end;
{ @end $834B68 }

{ @routine $834BAC TXSoundItem_SetFrequency }
procedure TXSoundItem.SetFrequency(Value: Integer);
begin
  if Value <> FFrequency then
  begin
    FChanges := FChanges + [sscStatus];
    FFrequency := Value;
  end;
end;
{ @end $834BAC }

{ @routine $834BCC TXSoundItem_SetSoundName }
procedure TXSoundItem.SetSoundName(const Value: AnsiString);
begin
  if FName <> Value then
  begin
    FChanges := FChanges + [sscSample];
    FName := Value;
  end;
end;
{ @end $834BCC }

{ @routine $834BFC TXSoundItem_SetVolume }
procedure TXSoundItem.SetVolume(Value: Single);
begin
  if FVolume <> Value then
  begin
    FChanges := FChanges + [sscStatus];
    FVolume := Value;
  end;
end;
{ @end $834BFC }

{ @routine $834C28 TXSoundItem_Assign }
procedure TXSoundItem.Assign(Source: TPersistent);
begin
  if Source is TXSoundItem then
    with TXSoundItem(Source) do
    begin
      Self.FName := FName;
      Self.FDelay := FDelay;
      Self.FVolume := FVolume;
      Self.FFrequency := FFrequency;
    end;
end;
{ @end $834C28 }

{ @routine $834C64 TXSoundItem_LoadFromBinStream }
procedure TXSoundItem.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    FName := LoadStrStream(Stream);
    Stream.Read(FDelay, SizeOf(FDelay));
    Stream.Read(FVolume, SizeOf(FVolume));
    Stream.Read(FFrequency, SizeOf(FFrequency));
  end;
end;
{ @end $834C64 }

{ @routine $834CE8 TXSoundItem_SaveToBinStream }
procedure TXSoundItem.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, FName);
    Stream.Write(FDelay, SizeOf(FDelay));
    Stream.Write(FVolume, SizeOf(FVolume));
    Stream.Write(FFrequency, SizeOf(FFrequency));
  end;
end;
{ @end $834CE8 }

{ @routine $834D30 TXSoundItem_LoadFromStruct }
procedure TXSoundItem.LoadFromStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    FName := Parser.ReadAsString('SoundName', '');
    FDelay := Parser.ReadAsSingle('Delay', 0);
    FVolume := Parser.ReadAsSingle('Volume', 0);
    FFrequency := Parser.ReadAsInteger('Frequency', 0);
  end;
end;
{ @end $834D30 }

procedure TXSoundItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('SoundName', FName);
  Node.WriteAsSingle('Delay', FDelay);
  Node.WriteAsSingle('Volume', FVolume);
  Node.WriteAsInteger('Frequency', FFrequency);
end;

procedure TXSoundCollection.SetItems(Index: Integer; Value: TXSoundItem);
begin
  if (Index >= 0) and (Index < Count) then inherited Items[Index] := Value;
end;

{ @routine $834E0C TXSoundCollection_GetItems }
function TXSoundCollection.GetItems(Index: Integer): TXSoundItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXSoundItem(Items[Index])
  else
    Result := nil;
end;
{ @end $834E0C }

{ @routine $834E34 TXSoundCollection_GetItemByName }
function TXSoundCollection.GetItemByName(AName: AnsiString): TXSoundItem;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
  begin
    Result := GetItems(Index);
    if SameText(Result.FName, AName) then
      Exit;
  end;
  Result := nil;
end;
{ @end $834E34 }

{ @routine $834EB4 TXSoundCollection_Notify }
procedure TXSoundCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
begin
  if (Action <> cnAdded) and Assigned(FOnRemoving) then FOnRemoving(Item);
  inherited Notify(Item, Action);
  if (Action = cnAdded) and Assigned(FOnAdded) then FOnAdded(Item);
end;
{ @end $834EB4 }

{ @routine $834EF4 TXSoundCollection_Create }
constructor TXSoundCollection.Create;
begin
  inherited Create(TXSoundItem);
  FOnRemoving := nil;
  FOnAdded := nil;
end;
{ @end $834EF4 }

{ @routine $834F40 TXSoundCollection_Destroy }
destructor TXSoundCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $834F40 }

{ @routine $834F68 TXSoundCollection_Assign }
procedure TXSoundCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $834F68 }

{ @routine $834F70 TXSoundCollection_Add }
function TXSoundCollection.Add(AName: AnsiString): TXSoundItem;
begin
  Result := inherited Add as TXSoundItem;
  Result.FName := AName;
end;
{ @end $834F70 }

function TXSoundCollection.FindItemID(ID: Integer): TXSoundItem;
begin
  Result := inherited FindItemID(ID) as TXSoundItem;
end;

function TXSoundCollection.FindName(const AName: AnsiString): TXSoundItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, AName) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;

function TXSoundCollection.FindIndex(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $834FD4 TXSoundCollection_SaveToBinStream }
procedure TXSoundCollection.SaveToBinStream(Stream: TStream);
var
  ItemCount, Index: Integer;
begin
  if Assigned(Stream) then
  begin
    ItemCount := Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for Index := 0 to Count - 1 do
      GetItems(Index).SaveToBinStream(Stream);
  end;
end;
{ @end $834FD4 }

{ @routine $835030 TXSoundCollection_LoadFromStruct }
procedure TXSoundCollection.LoadFromStruct(Parser: TOSWParserStruct);
var
  Index: Integer;
begin
  if Assigned(Parser) then
  begin
    Clear;
    for Index := 0 to Parser.GetCount - 1 do
      Add('').LoadFromStruct(Parser.GetChildByIndex(Index));
  end;
end;
{ @end $835030 }

procedure TXSoundCollection.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do GetItems(I).SaveToStruct(Node.AddChild('*'));
end;

{ @routine $835078 TXSoundCollection_LoadFromBinStream }
procedure TXSoundCollection.LoadFromBinStream(Stream: TStream);
var
  ItemCount: Integer;
begin
  if Assigned(Stream) then
  begin
    Clear;
    ItemCount := 0;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for ItemCount := ItemCount - 1 downto 0 do
      Add('').LoadFromBinStream(Stream);
  end;
end;
{ @end $835078 }

{ @routine $8350C4 TXSoundManager_SetSoundInterface }
procedure TXSoundManager.SetSoundInterface(Value: TXSoundInterface);
var
  Manager: TOSWSoundManager;
begin
{$IFDEF CPUX86_64}
  { Never attempt to load 32-bit fmod.dll on Win64; route to OpenAL Soft x64 or none }
  if Value = smiFMOD then
  begin
    if IsOpenALExists then
      Value := smiOpenAL
    else
      Value := smiNone;
  end;
{$ENDIF}
  if Value <> GetSoundInterface then
  begin
    if ActiveSoundManager <> nil then ActiveSoundManager.Free;
{$IFDEF CPUX86_64}
    if Value = smiOpenAL then Manager := TOSWSMOpenAL.Create
    else Manager := nil;
{$ELSE}
    if Value = smiFMOD then Manager := TOSWSMFMOD.Create
    else if Value = smiOpenAL then Manager := TOSWSMOpenAL.Create
    else if Value = smiBASS then Manager := nil
    else Manager := nil;
{$ENDIF}
    if Manager <> nil then
    begin
      Manager.SetActive(True);
      if Manager.FActive then FBackend := Value
      else
      begin
        {$IFDEF CPUX86_64}Manager.Free;{$ENDIF}
        FBackend := smiNone;
      end;
    end
    else FBackend := smiNone;
  end;
end;
{ @end $8350C4 }

{ @routine $835144 TXSoundManager_GetSoundInterface }
function TXSoundManager.GetSoundInterface: TXSoundInterface;
begin
  if ActiveSoundManager = nil then
  begin
    Result := smiNone;
    Exit;
  end;
{$IFNDEF CPUX86_64}
  if ActiveSoundManager.ClassType = TOSWSMFMOD then Result := smiFMOD
  else
{$ENDIF}
  if ActiveSoundManager.ClassType = TOSWSMOpenAL then Result := smiOpenAL
  else Result := smiNone;
end;
{ @end $835144 }

{ @routine $835180 TXSoundManager_SetActive }
procedure TXSoundManager.SetActive(Value: Boolean);
begin
  if not Value and (ActiveSoundManager <> nil) then ActiveSoundManager.Free
  else if Value then SetSoundInterface(FBackend);
end;
{ @end $835180 }

{ @routine $8351B4 TXSoundManager_GetActive }
function TXSoundManager.GetActive: Boolean;
begin
  if ActiveSoundManager <> nil then Result := ActiveSoundManager.FActive
  else Result := False;
end;
{ @end $8351B4 }

{ @routine $8351CC TXSoundManager_GetActiveManager }
function TXSoundManager.GetActiveManager: TOSWSoundManager;
begin
  Result := ActiveSoundManager;
end;
{ @end $8351CC }

{ @routine $8351D4 TXSoundManager_SetMaxChannels }
procedure TXSoundManager.SetMaxChannels(Value: Integer);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetMaxChannels(Value);
end;
{ @end $8351D4 }

{ @routine $8351F0 TXSoundManager_GetMaxChannels }
function TXSoundManager.GetMaxChannels: Integer;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FMaxChannels
  else
    Result := 8;
end;
{ @end $8351F0 }

{ @routine $835208 TXSoundManager_SetMasterVolume }
procedure TXSoundManager.SetMasterVolume(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetMasterVolume(Value);
end;
{ @end $835208 }

{ @routine $835228 TXSoundManager_GetMasterVolume }
function TXSoundManager.GetMasterVolume: Single;
begin
  if ActiveSoundManager <> nil then Result := ActiveSoundManager.FMasterVolume
  else Result := 0;
end;
{ @end $835228 }

{ @routine $83524C TXSoundManager_SetListener }
procedure TXSoundManager.SetListener(Value: TOSWBaseSceneObject);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetListener(Value);
end;
{ @end $83524C }

{ @routine $835268 TXSoundManager_GetListener }
function TXSoundManager.GetListener: TOSWBaseSceneObject;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FListenerHandle
  else
    Result := nil;
end;
{ @end $835268 }

{ @routine $835280 TXSoundManager_SetSoundEnvironment }
procedure TXSoundManager.SetSoundEnvironment(Value: TOSWSoundEnvironment);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetSoundEnvironment(Value);
end;
{ @end $835280 }

{ @routine $83529C TXSoundManager_GetSoundEnvironment }
function TXSoundManager.GetSoundEnvironment: TOSWSoundEnvironment;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FEnvironment
  else
    Result := seDefault;
end;
{ @end $83529C }

{ @routine $8352B4 TXSoundManager_GetOutputFrequency }
function TXSoundManager.GetOutputFrequency: Integer;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FOutputFrequency
  else
    Result := 44100;
end;
{ @end $8352B4 }

{ @routine $8352CC TXSoundManager_SetOutputFrequency }
procedure TXSoundManager.SetOutputFrequency(Value: Integer);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetOutputFrequency(Value);
end;
{ @end $8352CC }

{ @routine $8352E8 TXSoundManager_GetUpdateFrequency }
function TXSoundManager.GetUpdateFrequency: Single;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FUpdateFrequency
  else
    Result := 10;
end;
{ @end $8352E8 }

{ @routine $83530C TXSoundManager_SetUpdateFrequency }
procedure TXSoundManager.SetUpdateFrequency(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetUpdateFrequency(Value);
end;
{ @end $83530C }

{ @routine $83532C TXSoundManager_GetDistanceFactor }
function TXSoundManager.GetDistanceFactor: Single;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FDistanceFactor
  else
    Result := 1;
end;
{ @end $83532C }

{ @routine $835350 TXSoundManager_SetDistanceFactor }
procedure TXSoundManager.SetDistanceFactor(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetDistanceFactor(Value);
end;
{ @end $835350 }

{ @routine $835370 TXSoundManager_GetRollOffFactor }
function TXSoundManager.GetRollOffFactor: Single;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FRollOffFactor
  else
    Result := 1;
end;
{ @end $835370 }

{ @routine $835394 TXSoundManager_SetRollOffFactor }
procedure TXSoundManager.SetRollOffFactor(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetRollOffFactor(Value);
end;
{ @end $835394 }

{ @routine $8353B4 TXSoundManager_GetDopplerFactor }
function TXSoundManager.GetDopplerFactor: Single;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FDopplerFactor
  else
    Result := 1;
end;
{ @end $8353B4 }

{ @routine $8353D8 TXSoundManager_SetDopplerFactor }
procedure TXSoundManager.SetDopplerFactor(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetDopplerFactor(Value);
end;
{ @end $8353D8 }

{ @routine $8353F8 TXSoundManager_GetHeightFactor }
function TXSoundManager.GetHeightFactor: Single;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FHeightFactor
  else
    Result := 1;
end;
{ @end $8353F8 }

{ @routine $83541C TXSoundManager_SetHeightFactor }
procedure TXSoundManager.SetHeightFactor(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.FHeightFactor := Value;
end;
{ @end $83541C }

{ @routine $835438 TXSoundManager_GetScaleFactor }
function TXSoundManager.GetScaleFactor: Single;
begin
  if ActiveSoundManager <> nil then
    Result := ActiveSoundManager.FScaleFactor
  else
    Result := 1;
end;
{ @end $835438 }

{ @routine $83545C TXSoundManager_SetScaleFactor }
procedure TXSoundManager.SetScaleFactor(Value: Single);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.FScaleFactor := Value;
end;
{ @end $83545C }

{ @routine $835478 TXSoundManager_Create }
constructor TXSoundManager.Create;
begin
  inherited Create;
  SetSoundInterface(ValidateSoundInterface);
  SetMasterVolume(1);
{$IFDEF CPUX86_64}
  if (ActiveSoundManager <> nil) and not (ActiveSoundManager is TOSWSMOpenAL) then
    SetMaxChannels(32);
{$ELSE}
  SetMaxChannels(32);
{$ENDIF}
end;
{ @end $835478 }

{ @routine $8354CC TXSoundManager_Destroy }
destructor TXSoundManager.Destroy;
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.Free;
  inherited Destroy;
end;
{ @end $8354CC }

{ @routine $835508 TXSoundManager_SetSoundGroupInfo }
procedure TXSoundManager.SetSoundGroupInfo(Index: Integer; const Settings: TOSWSoundGroupInfo);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.SetSoundGroupInfo(Index, Settings);
end;
{ @end $835508 }

{ @routine $835528 TXSoundManager_DoProgress }
procedure TXSoundManager.DoProgress(const Times: TProgressTimes);
begin
  if ActiveSoundManager <> nil then
    ActiveSoundManager.DoProgress(Times);
end;
{ @end $835528 }

{ @routine $835544 TXSoundManager_LoadFromFile }
procedure TXSoundManager.LoadFromFile(const FileName: AnsiString);
var
  Index, GroupIndex: Integer;
  Root, Groups, Group: TOSWParserStruct;
  Parser: TOSWParserEx;
  Settings: TOSWSoundGroupInfo;
begin
  Parser := TOSWParserEx.Create;
  try
    if Parser.LoadFromFile(FileName) and (Parser.GetCount > 0) then
    begin
      Root := Parser.GetSection(0);
      if Root <> nil then
      begin
        SetMaxChannels(Root.ReadAsInteger('MaxChannels', GetMaxChannels));
        SetSoundEnvironment(TOSWSoundEnvironment(GetEnumByName(cTOSWSoundEnvironment,
          Root.ReadAsString('Environment', cTOSWSoundEnvironment[GetSoundEnvironment]), Ord(GetSoundEnvironment))));
        SetOutputFrequency(Root.ReadAsInteger('OutputFrequency', GetOutputFrequency));
        SetUpdateFrequency(Root.ReadAsSingle('UpdateFrequency', GetUpdateFrequency));
        SetDistanceFactor(Root.ReadAsSingle('DistanceFactor', GetDistanceFactor));
        SetRollOffFactor(Root.ReadAsSingle('RollOffFactor', GetRollOffFactor));
        SetDopplerFactor(Root.ReadAsSingle('DopplerFactor', GetDopplerFactor));
        SetHeightFactor(Root.ReadAsSingle('HeightFactor', GetHeightFactor));
        SetScaleFactor(Root.ReadAsSingle('ScaleFactor', GetScaleFactor));
        Groups := Root.GetChild('groups');
        if Groups <> nil then
          for Index := 0 to Groups.GetCount - 1 do
          begin
            Group := Groups.GetChildByIndex(Index);
            if Group <> nil then
            begin
              FillChar(Settings, SizeOf(Settings), 0);
              Settings.Enabled := Group.ReadAsBoolean('enabled', False);
              Settings.Power := Group.ReadAsSingle('power', 0);
              GroupIndex := StrToIntDef(Group.Name, 0);
              if GroupIndex >= 0 then
                SetSoundGroupInfo(GroupIndex, Settings);
            end;
          end;
      end;
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $835544 }

{ @routine $8358B4 TXAmbientThreadItem_Create }
constructor TXAmbientThreadItem.Create(AOwner: TXAmbientThreadCollection);
begin
  inherited Create;
  FOwner := AOwner;
  if FOwner <> nil then FOwner.FItems.Add(Self);
  FSounds := TXSoundCollection.Create;
  FSounds.FOnRemoving := OnDelSound;
  FSounds.FOnAdded := OnAddSound;
  FEmitter := nil;
  FActiveSound := nil;
  FPlaying := False;
  FMute := False;
  FPause := False;
  FFadeOnClear := False;
  FLoop := True;
  FPriority := 0;
  FRemainingDelay := -1;
  FName := '<noname>';
  FDetached := False;
  FLowRange := -100;
  FHighRange := 100;
  FUseRanges := False;
  FCurrentRange := 255;
  FCurrentRangeFloat := 255.0;
  FFadeIn := False;
  FFadeTime := 0;
end;
{ @end $8358B4 }

{ @routine $8359A0 TXAmbientThreadItem_Destroy }
destructor TXAmbientThreadItem.Destroy;
begin
  if FEmitter <> nil then FEmitter.Free;
  if FSounds <> nil then FSounds.Free;
  if (FOwner <> nil) and not FOwner.FClearing then FOwner.FItems.Remove(Self);
  inherited Destroy;
end;
{ @end $8359A0 }

function TXAmbientThreadItem.GetIndex: Integer;
begin
  if Assigned(FOwner) then Result := FOwner.FItems.IndexOf(Self) else Result := -1;
end;

{ @routine $8359F4 TXAmbientThreadItem_DoProgress }
procedure TXAmbientThreadItem.DoProgress(DeltaTime: Double);
var
  RangeValue, LerpT: Single;
  NextIndex, RangeInt: Integer;
begin
  if FPlaying then
  begin
    if FActiveSound = nil then Exit;
    if FRemainingDelay > 0 then
    begin
      FRemainingDelay := FRemainingDelay - DeltaTime;
      if FRemainingDelay <= 0 then
      begin
        FRemainingDelay := -1;
        UpdateActiveSound;
      end;
    end
    else
    begin
      if FUseRanges and (FOwner <> nil) and (FOwner.FProject <> nil) and (TXProject(FOwner.FProject).Camera <> nil) then
      begin
        RangeValue := TXProject(FOwner.FProject).Camera.GetCurrentTrnHeight;
        if RangeValue <= FLowRange then RangeValue := 0
        else if RangeValue >= FHighRange then RangeValue := 0
        else
        begin
          RangeValue := (Exp(Sqr((2 * RangeValue - FLowRange - FHighRange) * 3 /
            (FHighRange - FLowRange)) * -0.5) - Exp(-4.5)) / (1 - Exp(-4.5));
          if RangeValue < 0 then RangeValue := 0
          else if RangeValue > 1 then RangeValue := 1;
        end;
        if OSWGeometry.Round(FCurrentRangeFloat) <> FCurrentRange then
          FCurrentRangeFloat := FCurrentRange;
        if DeltaTime <= 0 then
          LerpT := 0
        else if DeltaTime >= 1 then
          LerpT := 1
        else
          LerpT := DeltaTime;
        FCurrentRangeFloat := OSWGeometry.Lerp(FCurrentRangeFloat, RangeValue * 255.0, LerpT);
        RangeInt := OSWGeometry.Round(FCurrentRangeFloat);
        if RangeInt < 0 then RangeInt := 0
        else if RangeInt > 255 then RangeInt := 255;
        FCurrentRange := Byte(RangeInt);
      end;
      if FEmitter <> nil then
      begin
        if not FEmitter.GetPlaying then
        begin
          FRemainingDelay := 1;
          if FLoop and not FDetached then
          begin
            NextIndex := GetActiveSoundIndex + 1;
            if NextIndex >= FSounds.Count then NextIndex := 0;
            FActiveSound := nil;
            SetActiveSoundIndex(NextIndex);
            if (FActiveSound <> nil) and (FActiveSound.FDelay > 0) then
              FRemainingDelay := FActiveSound.FDelay
            else
              FRemainingDelay := -1;
          end
          else
            SetPlaying(False, False, 0);
          UpdateActiveSound;
        end
        else
        begin
          if FActiveSound.FChanges <> [] then
          begin
            if sscSample in FActiveSound.FChanges then
            begin
              FEmitter.SetPlaying(False, False, 0);
              FEmitter.FSource.SetSoundName(GetActiveSoundName);
              UpdateActiveSound;
            end
            else
            begin
              FEmitter.FSource.SetVolume(FActiveSound.FVolume);
              FEmitter.FSource.SetFrequency(FActiveSound.FFrequency);
            end;
            FActiveSound.FChanges := [];
            SetLoops(FLoop);
          end;
          FEmitter.FCurrentRange := FCurrentRange;
        end;
      end;
    end;
  end
  else if FDetached and ((FEmitter = nil) or not FEmitter.GetPlaying) then Free;
end;
{ @end $8359F4 }

{ @routine $835D10 TXAmbientThreadItem_SetMute }
procedure TXAmbientThreadItem.SetMute(Value: Boolean);
begin
  FMute := Value;
  if FEmitter <> nil then
    FEmitter.SetMute(FMute);
end;
{ @end $835D10 }

{ @routine $835D28 TXAmbientThreadItem_SetLoops }
procedure TXAmbientThreadItem.SetLoops(Value: Boolean);
begin
  FLoop := Value;
  if FEmitter <> nil then
  begin
    if FSounds.Count > 1 then FEmitter.FSource.SetNbLoops(1)
    else if (FActiveSound <> nil) and FLoop and (FActiveSound.FDelay < 0.005) then
      FEmitter.FSource.SetNbLoops(2)
    else
      FEmitter.FSource.SetNbLoops(1);
  end;
end;
{ @end $835D28 }

{ @routine $835D9C TXAmbientThreadItem_SetPause }
procedure TXAmbientThreadItem.SetPause(Value: Boolean);
begin
  FPause := Value;
  if FEmitter <> nil then
    FEmitter.SetPause(FPause);
end;
{ @end $835D9C }

{ @routine $835DB4 TXAmbientThreadItem_SetPriority }
procedure TXAmbientThreadItem.SetPriority(Value: Integer);
begin
  FPriority := Value;
  if FEmitter <> nil then
    FEmitter.FSource.SetPriority(FPriority);
end;
{ @end $835DB4 }

{ @routine $835DCC TXAmbientThreadItem_UpdateActiveSound }
procedure TXAmbientThreadItem.UpdateActiveSound;
begin
  if (FEmitter = nil) or (FActiveSound = nil) or not FPlaying or (FRemainingDelay > 0) then Exit;
  FEmitter.FCurrentRange := FCurrentRange;
  FEmitter.FSource.SetSoundName(GetActiveSoundName);
  FEmitter.FSource.SetFrequency(FActiveSound.FFrequency);
  FEmitter.FSource.SetPriority(FPriority);
  FEmitter.FSource.SetVolume(FActiveSound.FVolume);
  FEmitter.SetPlaying(True, FFadeIn, FFadeTime);
  FEmitter.SetMute(FMute);
  FEmitter.SetPause(FPause);
  FFadeIn := False;
  FFadeTime := 0;
  SetLoops(FLoop);
  FActiveSound.FChanges := [];
end;
{ @end $835DCC }

{ @routine $835ED0 TXAmbientThreadItem_GetActiveSoundIndex }
function TXAmbientThreadItem.GetActiveSoundIndex: Integer;
begin
  if Assigned(FActiveSound) then
    Result := FActiveSound.Index
  else
    Result := -1;
end;
{ @end $835ED0 }

{ @routine $835EE4 TXAmbientThreadItem_GetActiveSoundName }
function TXAmbientThreadItem.GetActiveSoundName: AnsiString;
begin
  if FActiveSound <> nil then Result := FActiveSound.FName
  else Result := '';
end;
{ @end $835EE4 }

{ @routine $835F0C TXAmbientThreadItem_SetActiveSound }
procedure TXAmbientThreadItem.SetActiveSound(Item: TXSoundItem);
begin
  if (Item <> FActiveSound) and ((Item = nil) or (Item.Collection = FSounds)) then
  begin
    FActiveSound := Item;
    UpdateActiveSound;
  end;
end;
{ @end $835F0C }

{ @routine $835F28 TXAmbientThreadItem_SetActiveSoundIndex }
procedure TXAmbientThreadItem.SetActiveSoundIndex(Index: Integer);
begin
  if (Index >= 0) and (Index < FSounds.Count) then
    SetActiveSound(FSounds.GetItems(Index))
  else
    SetActiveSound(nil);
end;
{ @end $835F28 }

procedure TXAmbientThreadItem.SetActiveSoundName(const AName: AnsiString);
begin
  SetActiveSound(FSounds.FindName(AName));
end;

{ @routine $835F60 TXAmbientThreadItem_OnDelSound }
procedure TXAmbientThreadItem.OnDelSound(Item: TObject);
var
  Index: Integer;
  Sound: TXSoundItem;
begin
  if (FOwner = nil) or not FOwner.FClearing then
  begin
    if Item = FActiveSound then
    begin
      if FEmitter <> nil then
        FEmitter.SetPlaying(False, False, 0);
      if FSounds.Count < 2 then Index := -1
      else
      begin
        Index := GetActiveSoundIndex + 1;
        if Index >= FSounds.Count then
        begin
          if FLoop then Index := 0
          else Index := -1;
        end;
      end;
      SetActiveSoundIndex(Index);
    end;
    if FSounds.Count = 2 then
    begin
      Sound := FActiveSound;
      if (Sound <> nil) and (Sound.FDelay < 0.005) and (FEmitter <> nil) and (FEmitter.FSource <> nil) then
        FEmitter.FSource.SetNbLoops(2);
    end;
  end;
end;
{ @end $835F60 }

{ @routine $836008 TXAmbientThreadItem_UpdateListener }
procedure TXAmbientThreadItem.UpdateListener;
begin
  if FEmitter <> nil then
  begin
    FEmitter.Free;
    FEmitter := nil;
  end;
  if (FOwner <> nil) and (FOwner.GetListener <> nil) then
  begin
    FEmitter := AddNewSoundEmitter(FOwner.GetListener);
    if FEmitter <> nil then
    begin
      FEmitter.FSource.SetSoundLibrary(FOwner.FLibrary);
      UpdateActiveSound;
    end;
  end;
end;
{ @end $836008 }

{ @routine $836058 TXAmbientThreadItem_UpdateSoundLibrary }
procedure TXAmbientThreadItem.UpdateSoundLibrary;
begin
  if (FEmitter <> nil) and (FOwner <> nil) then FEmitter.FSource.SetSoundLibrary(FOwner.FLibrary);
end;
{ @end $836058 }

{ @routine $836070 TXAmbientThreadCollection_Create }
constructor TXAmbientThreadCollection.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FClearing := False;
end;
{ @end $836070 }

{ @routine $8360B8 TXAmbientThreadCollection_Destroy }
destructor TXAmbientThreadCollection.Destroy;
begin
  FClearing := True;
  FItems.CleanFree;
  inherited Destroy;
end;
{ @end $8360B8 }

{ @routine $8360E0 TXAmbientThreadCollection_AddThread }
function TXAmbientThreadCollection.AddThread(AName: AnsiString): TXAmbientThreadItem;
begin
  if AName = '' then AName := '<noname>';
  Result := TXAmbientThreadItem.Create(Self);
  Result.FName := AName;
  Result.UpdateListener;
end;
{ @end $8360E0 }

{ @routine $83616C TXAmbientThreadCollection_Clear }
procedure TXAmbientThreadCollection.Clear;
var
  I: Integer;
begin
  FClearing := True;
  for I := GetCount - 1 downto 0 do
    Delete(I);
  FClearing := False;
end;
{ @end $83616C }

{ @routine $83619C TXAmbientThreadCollection_Delete }
procedure TXAmbientThreadCollection.Delete(Index: Integer);
begin
  if (Index < 0) or (Index >= GetCount) then Exit;
  if GetItem(Index).FFadeOnClear and GetItem(Index).FPlaying then
  begin
    GetItem(Index).FDetached := True;
    GetItem(Index).FName := '@DDS';
    GetItem(Index).SetPlaying(False, True, 5);
    if Assigned(GetItem(Index).FEmitter) and Assigned(GetItem(Index).FEmitter.FSource) and
       (GetItem(Index).FEmitter.FSource.Sample <> nil) then
      GetItem(Index).FEmitter.FSource.Sample.FRequested := True;
    FItems.Delete(Index);
  end
  else
    FItems.DeleteAndFree(Index);
end;
{ @end $83619C }

{ @routine $836280 TXAmbientThreadCollection_GetItem }
function TXAmbientThreadCollection.GetItem(Index: Integer): TXAmbientThreadItem;
begin
  Result := TXAmbientThreadItem(FItems.Get(Index));
end;
{ @end $836280 }

{ @routine $836294 TXAmbientThreadCollection_GetItemByName }
function TXAmbientThreadCollection.GetItemByName(AName: AnsiString): TXAmbientThreadItem;
var
  Index: Integer;
begin
  for Index := 0 to GetCount - 1 do
  begin
    Result := GetItem(Index);
    if SameText(Result.FName, AName) then
      Exit;
  end;
  Result := nil;
end;
{ @end $836294 }

{ @routine $836314 TXAmbientThreadCollection_GetListener }
function TXAmbientThreadCollection.GetListener: TOSWBaseSceneObject;
begin
  if (FProject <> nil) and (TXProject(FProject).FSoundManager <> nil) then
    Result := TXProject(FProject).FSoundManager.GetListener
  else
    Result := nil;
end;
{ @end $836314 }

{ @routine $83632C TXAmbientThreadCollection_DoProgress }
procedure TXAmbientThreadCollection.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double);
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    GetItem(I).DoProgress(DeltaTime);
end;
{ @end $83632C }

procedure TXAmbientThreadCollection.UpdateListener;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do GetItem(I).UpdateListener;
end;

{ @routine $836364 TXAmbientThreadCollection_SetSoundLibrary }
procedure TXAmbientThreadCollection.SetSoundLibrary(Value: TXSoundLibrary);
var
  I: Integer;
begin
  if Value = FLibrary then Exit;
  FLibrary := Value;
  for I := GetCount - 1 downto 0 do GetItem(I).UpdateSoundLibrary;
end;
{ @end $836364 }

procedure TXAmbientThreadCollection.OnGroupChanged(Item: TXAmbientThreadItem);
begin
end;

{ @routine $836398 TXAmbientThreadCollection_Assign }
procedure TXAmbientThreadCollection.Assign(Source: TXAmbientThreadCollection);
begin
  debug.Assert(False, '');
  if Source <> nil then
  begin
  end;
end;
{ @end $836398 }

{ @routine $8363A8 TXAmbientThreadCollection_LoadFromBinStream }
procedure TXAmbientThreadCollection.LoadFromBinStream(Stream: TStream);
var
  I: Integer;
begin
  if not Assigned(Stream) then Exit;
  Clear;
  I := 0;
  Stream.Read(I, SizeOf(I));
  for I := I - 1 downto 0 do
    AddThread('').LoadFromBinStream(Stream);
end;
{ @end $8363A8 }

{ @routine $8363F4 TXAmbientThreadCollection_LoadFromStruct }
procedure TXAmbientThreadCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  Index: Integer;
begin
  if Node = nil then Exit;
  Clear;
  for Index := 0 to Node.GetCount - 1 do
    AddThread('').LoadFromStruct(Node.GetChildByIndex(Index));
end;
{ @end $8363F4 }

procedure TXAmbientThreadCollection.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to GetCount - 1 do
    if not GetItem(I).FDetached then GetItem(I).SaveToStruct(Node.AddChild('*'));
end;

{ @routine $83643C TXAmbientThreadCollection_SaveToBinStream }
procedure TXAmbientThreadCollection.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  if not Assigned(Stream) then Exit;
  I := GetCount;
  Stream.Write(I, SizeOf(I));
  for I := 0 to GetCount - 1 do
    if not GetItem(I).FDetached then
      GetItem(I).SaveToBinStream(Stream);
end;
{ @end $83643C }

{ @routine $8364A4 TXAmbientThreadCollection_GetCount }
function TXAmbientThreadCollection.GetCount: Integer;
begin
  Result := FItems.Count;
end;
{ @end $8364A4 }

{ @routine $8364AC TXAmbientThreadItem_OnAddSound }
procedure TXAmbientThreadItem.OnAddSound(Item: TObject);
begin
  SetLoops(FLoop);
  if FSounds.Count = 1 then SetActiveSoundIndex(0);
end;
{ @end $8364AC }

{ @routine $8364D0 TXAmbientThreadItem_SetPlaying }
procedure TXAmbientThreadItem.SetPlaying(Value, Fading: Boolean; FadeTime: Single);
begin
  if Value <> FPlaying then
  begin
    FRemainingDelay := -1;
    FFadeTime := 0;
    FFadeIn := False;
    FPlaying := Value;
    if FadeTime <= 0 then
    begin
      FadeTime := 0;
      Fading := False;
    end;
    if FPlaying then
    begin
      if FActiveSound = nil then FActiveSound := FSounds.GetItems(0);
      if (FActiveSound <> nil) and (FActiveSound.FDelay > 0) then
        FRemainingDelay := FActiveSound.FDelay;
      FFadeIn := Fading;
      FFadeTime := FadeTime;
    end;
    if FEmitter <> nil then
    begin
      if not FPlaying or (FRemainingDelay <= 0) then
        FEmitter.SetPlaying(FPlaying, Fading, FadeTime);
    end;
    if not FPlaying then
    begin
      SetActiveSoundIndex(GetActiveSoundIndex + 1);
      if FActiveSound = nil then FActiveSound := FSounds.GetItems(0);
    end;
    UpdateActiveSound;
  end;
end;
{ @end $8364D0 }

{ @routine $8365B0 TXAmbientThreadItem_LoadFromBinStream }
procedure TXAmbientThreadItem.LoadFromBinStream(Stream: TStream);
var
  ActiveIndex: Integer;
  Sample: TOSWSoundSample;
begin
  if Assigned(Stream) then
  begin
    FSounds.LoadFromBinStream(Stream);
    if (FOwner <> nil) and (FOwner.FLibrary <> nil) then
      for ActiveIndex := FSounds.Count - 1 downto 0 do
      begin
        Sample := FOwner.FLibrary.FSamples.GetByName(FSounds.GetItems(ActiveIndex).FName);
        if Assigned(Sample) then Sample.FRequested := True;
      end;
    ActiveIndex := -1;
    Stream.Read(ActiveIndex, SizeOf(ActiveIndex));
    FName := LoadStrStream(Stream);
    Stream.Read(FMute, SizeOf(FMute));
    Stream.Read(FPause, SizeOf(FPause));
    Stream.Read(FPriority, SizeOf(FPriority));
    Stream.Read(FLoop, SizeOf(FLoop));
    Stream.Read(FPlaying, SizeOf(FPlaying));
    Stream.Read(FFadeOnClear, SizeOf(FFadeOnClear));
    Stream.Read(FLowRange, SizeOf(FLowRange));
    Stream.Read(FHighRange, SizeOf(FHighRange));
    Stream.Read(FUseRanges, SizeOf(FUseRanges));
    Stream.Read(FCurrentRange, SizeOf(FCurrentRange));
    FCurrentRangeFloat := FCurrentRange;
    FFadeIn := True;
    FFadeTime := 2;
    SetActiveSoundIndex(ActiveIndex);
    SetMute(FMute);
    SetPause(FPause);
    SetPriority(FPriority);
    SetLoops(FLoop);
    FPlaying := not FPlaying;
    SetPlaying(not FPlaying, False, 0);
  end;
end;
{ @end $8365B0 }

{ @routine $83675C TXAmbientThreadItem_LoadFromStruct }
procedure TXAmbientThreadItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    FSounds.LoadFromStruct(Node.GetChild('SoundCollection'));
    FName := Node.ReadAsString('ThreadName', '');
    FMute := Node.ReadAsBoolean('Mute', False);
    FPause := Node.ReadAsBoolean('Pause', False);
    FPriority := Node.ReadAsInteger('Priority', 0);
    FLoop := Node.ReadAsBoolean('Loops', False);
    FPlaying := Node.ReadAsBoolean('Playing', False);
    FFadeOnClear := Node.ReadAsBoolean('DeferredDestroying', False);
    FLowRange := Node.ReadAsSingle('RangeLow', 0);
    FHighRange := Node.ReadAsSingle('RangeHigh', 0);
    FUseRanges := Node.ReadAsBoolean('RangeUse', False);
    FCurrentRange := Node.ReadAsByte('RangeVolume', 0);
    FCurrentRangeFloat := FCurrentRange;
    FFadeIn := True;
    FFadeTime := 2;
    SetActiveSoundIndex(Node.ReadAsInteger('ActiveSoundIndex', -1));
    SetMute(FMute);
    SetPause(FPause);
    SetPriority(FPriority);
    SetLoops(FLoop);
    FPlaying := not FPlaying;
    SetPlaying(not FPlaying, False, 0);
  end;
end;
{ @end $83675C }

procedure TXAmbientThreadItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  FSounds.SaveToStruct(Node.AddChild('SoundCollection'));
  Node.WriteAsInteger('ActiveSoundIndex', GetActiveSoundIndex);
  Node.WriteAsString('ThreadName', FName);
  Node.WriteAsBoolean('Mute', FMute);
  Node.WriteAsBoolean('Pause', FPause);
  Node.WriteAsInteger('Priority', FPriority);
  Node.WriteAsBoolean('Loops', FLoop);
  Node.WriteAsBoolean('Playing', FPlaying);
  Node.WriteAsBoolean('DeferredDestroying', FFadeOnClear);
  Node.WriteAsSingle('RangeLow', FLowRange);
  Node.WriteAsSingle('RangeHigh', FHighRange);
  Node.WriteAsBoolean('RangeUse', FUseRanges);
  Node.WriteAsByte('RangeVolume', FCurrentRange);
end;

{ @routine $8369EC TXAmbientThreadItem_SaveToBinStream }
procedure TXAmbientThreadItem.SaveToBinStream(Stream: TStream);
var
  ActiveIndex: Integer;
begin
  if not Assigned(Stream) then Exit;
  FSounds.SaveToBinStream(Stream);
  ActiveIndex := GetActiveSoundIndex;
  Stream.Write(ActiveIndex, SizeOf(ActiveIndex));
  SaveStrStream(Stream, FName);
  Stream.Write(FMute, SizeOf(FMute));
  Stream.Write(FPause, SizeOf(FPause));
  Stream.Write(FPriority, SizeOf(FPriority));
  Stream.Write(FLoop, SizeOf(FLoop));
  Stream.Write(FPlaying, SizeOf(FPlaying));
  Stream.Write(FFadeOnClear, SizeOf(FFadeOnClear));
  Stream.Write(FLowRange, SizeOf(FLowRange));
  Stream.Write(FHighRange, SizeOf(FHighRange));
  Stream.Write(FUseRanges, SizeOf(FUseRanges));
  Stream.Write(FCurrentRange, SizeOf(FCurrentRange));
end;
{ @end $8369EC }

{ @routine $836AC4 TXAmbientThreadItem_SetUseRange }
procedure TXAmbientThreadItem.SetUseRange(Value: Boolean);
begin
  if Value <> FUseRanges then
  begin
    FUseRanges := Value;
    if FUseRanges then
      FCurrentRange := 0
    else
      FCurrentRange := 255;
    FCurrentRangeFloat := FCurrentRange;
    if FEmitter <> nil then
      FEmitter.FCurrentRange := FCurrentRange;
  end;
end;
{ @end $836AC4 }

{ @routine $836AEC TXAmbientThreadItem_ResetDelay }
procedure TXAmbientThreadItem.ResetDelay;
begin
  if (FActiveSound <> nil) and FPlaying and (FRemainingDelay > 0) then
    FRemainingDelay := 0.0001;
end;
{ @end $836AEC }

// @unit-initialization $836B64
// @unit-finalization $836B1C
initialization
finalization
end.
