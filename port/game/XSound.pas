unit XSound;
{$I oc3.inc}

{ Sound objects of the game (native unit XSound, 0x833A28..0x836B6C): the scene sound volumes (TXSoundVolume, a
  wire sphere carrying a sound emitter, and their container TXSoundVolumes), the ambient sound threads
  (TXAmbientThreadItem with its TXSoundCollection of TXSoundItem cues, kept by TXAmbientThreadCollection) and the
  sound interface manager TXSoundManager (FMOD / OpenAL driver selection and the 3D settings file).
  Ported from this repository's decomp/ recovery, every body checked against the disassembly of the game binary.
  Stream layouts (map save: sound volumes 0x8348D8/0x8349BC, ambient threads 0x83643C/0x8363A8) keep the original
  field order and sizes. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWSound, OSWScene, OSWObjects, XSoundLibrary, OSWPersistentClasses, OSWSerializer;

type
  TXSoundVolume = class;

  { 0x8331FC, InstanceSize $20 }
  TXSoundItem = class(TCollectionItem)
  public
    FChanges: TOSWSoundSourceChanges;                                   { 0C }
    FSoundName: AnsiString;                                             { 10 }
    FDelay: Single;                                                     { 14 }
    FVolume: Single;                                                    { 18 }
    FFrequency: Integer;                                                { 1C }
    constructor Create(ACollection: TCollection); override;             { 0x834AF0 }
    destructor Destroy; override;                                       { 0x834B40 }
    procedure Assign(Source: TPersistent); override;                    { 0x834C28 }
    procedure dep_00834B68(Value: Single);                              { SetDelay }
    procedure dep_00834BAC(Value: Integer);                             { SetFrequency }
    procedure dep_00834BCC(const Value: AnsiString);                    { SetSoundName }
    procedure dep_00834BFC(Value: Single);                              { SetVolume }
    procedure Sub_00834C64(Stream: TStream);                            { Load }
    procedure Sub_00834CE8(Stream: TStream);                            { Save }
    procedure Sub_00834D30(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property SoundName: AnsiString read FSoundName write dep_00834BCC;
    property Delay: Single read FDelay write dep_00834B68;
    property Volume: Single read FVolume write dep_00834BFC;
    property Frequency: Integer read FFrequency write dep_00834BAC;
    property Changes: TOSWSoundSourceChanges read FChanges;
  end;

  { 0x8333A4, InstanceSize $28 }
  TXSoundCollection = class(TCollection)
  public
    FOnRemoveItem: TNotifyEvent;                                        { 18 before an item leaves }
    FOnAddItem: TNotifyEvent;                                           { 20 after an item is added }
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override; { 0x834EB4 }
    constructor Create;                                                 { 0x834EF4 }
    destructor Destroy; override;                                       { 0x834F40 }
    procedure Assign(Source: TPersistent); override;                    { 0x834F68 }
    function Sub_00834E0C(Index: Integer): TXSoundItem;                 { item or nil }
    function Sub_00834E34(const AName: AnsiString): TXSoundItem;        { by sound name }
    function Sub_00834F70(const AName: AnsiString): TXSoundItem;        { add }
    procedure Sub_00834FD4(Stream: TStream);                            { Save }
    procedure Sub_00835030(Node: TOSWParserStruct);                     { LoadFromStruct }
    procedure Sub_00835078(Stream: TStream);                            { Load }
  end;

  { 0x8335BC, InstanceSize 8 }
  TXSoundManager = class(TObject)
  public
    FSoundInterface: Byte;                                              { 04 }
    constructor Create;                                                 { 0x835478 }
    destructor Destroy; override;                                       { 0x8354CC }
    procedure SetSoundInterface(Value: Byte);                           { 0x8350C4 }
    function GetSoundInterface: Byte;                                   { 0x835144 }
    procedure SetActive(Value: Boolean);                                { 0x835180 }
    function GetActive: Boolean;                                        { 0x8351B4 }
    function GetActiveManager: TOSWSoundManager;                        { 0x8351CC }
    procedure SetMaxChannels(Value: Integer);                           { 0x8351D4 }
    function GetMaxChannels: Integer;                                   { 0x8351F0 }
    procedure SetMasterVolume(Value: Single);                           { 0x835208 }
    function GetMasterVolume: Single;                                   { 0x835228 }
    procedure SetListener(Value: TOSWBaseSceneObject);                  { 0x83524C }
    function GetListener: TOSWBaseSceneObject;                          { 0x835268 }
    procedure SetEnvironment(Value: TOSWSoundEnvironment);              { 0x835280 }
    function GetEnvironment: TOSWSoundEnvironment;                      { 0x83529C }
    function GetOutputFrequency: Integer;                               { 0x8352B4 }
    procedure SetOutputFrequency(Value: Integer);                       { 0x8352CC }
    function GetUpdateFrequency: Single;                                { 0x8352E8 }
    procedure SetUpdateFrequency(Value: Single);                        { 0x83530C }
    function GetDistanceFactor: Single;                                 { 0x83532C }
    procedure SetDistanceFactor(Value: Single);                         { 0x835350 }
    function GetRollOffFactor: Single;                                  { 0x835370 }
    procedure SetRollOffFactor(Value: Single);                          { 0x835394 }
    function GetDopplerFactor: Single;                                  { 0x8353B4 }
    procedure SetDopplerFactor(Value: Single);                          { 0x8353D8 }
    function GetHeightFactor: Single;                                   { 0x8353F8 }
    procedure SetHeightFactor(Value: Single);                           { 0x83541C }
    function GetScaleFactor: Single;                                    { 0x835438 }
    procedure SetScaleFactor(Value: Single);                            { 0x83545C }
    procedure Sub_00835508(Index: Integer; const Info: TOSWSoundGroupInfo); { set a sound group }
    procedure Sub_00835528(const ProgressTime: TProgressTimes); overload; { manager DoProgress }
    procedure Sub_00835528(DeltaTime, NewTime: Double); overload;
    procedure Sub_00835544(const FileName: AnsiString);                 { load the sound settings file }
    property SoundInterface: Byte read GetSoundInterface write SetSoundInterface;
    property Active: Boolean read GetActive write SetActive;
  end;

  TXAmbientThreadCollection = class;

  { 0x83340C, InstanceSize $44 }
  TXAmbientThreadItem = class(TObject)
  public
    FName: AnsiString;                                                  { 04 }
    FSounds: TXSoundCollection;                                         { 08 }
    FEmitter: TOSWBSoundEmitter;                                        { 0C }
    FPlaying: Boolean;                                                  { 10 }
    FMute: Boolean;                                                     { 11 }
    FPause: Boolean;                                                    { 12 }
    FLoop: Boolean;                                                     { 13 }
    FPriority: Integer;                                                 { 14 }
    FDeferredDestroying: Boolean;                                       { 18 }
    FDelay: Double;                                                     { 20 delay countdown before the next cue }
    FActiveSound: TXSoundItem;                                          { 28 }
    FOwner: TXAmbientThreadCollection;                                  { 2C }
    FRangeLow: Single;                                                  { 30 }
    FRangeHigh: Single;                                                 { 34 }
    FUseRanges: Boolean;                                                { 38 }
    FCurrentRange: Byte;                                                { 39 range volume 0..255 }
    FFadeIn: Boolean;                                                   { 3A }
    FFadeTime: Single;                                                  { 3C }
    FDetached: Boolean;                                                 { 40 deleted, destroyed after its fade }
    constructor Create(AOwner: TXAmbientThreadCollection); virtual;     { 0x8358B4 }
    destructor Destroy; override;                                       { 0x8359A0 }
    procedure Sub_008359F4(DeltaTime: Double);                          { DoProgress }
    procedure Sub_00835D10(Value: Boolean);                             { SetMute }
    procedure Sub_00835D28(Value: Boolean);                             { SetLoop }
    procedure Sub_00835D9C(Value: Boolean);                             { SetPause }
    procedure Sub_00835DB4(Value: Integer);                             { SetPriority }
    procedure Sub_00835DCC;                                             { start the active cue }
    function Sub_00835ED0: Integer;                                     { active cue index }
    function Sub_00835EE4: AnsiString;                                  { active cue sound name }
    procedure Sub_00835F0C(Item: TXSoundItem);                          { SetActiveSound }
    procedure Sub_00835F28(Index: Integer);                             { SetActiveSoundIndex }
    procedure Sub_00835F60(Sender: TObject);                            { cue removed }
    procedure Sub_00836008;                                             { (re)create the emitter }
    procedure Sub_00836058;                                             { library changed }
    procedure Sub_008364AC(Sender: TObject);                            { cue added }
    procedure Sub_008364D0(Value, Fade: Boolean; FadeTime: Single);     { SetPlaying }
    procedure Sub_008365B0(Stream: TStream);                            { Load }
    procedure Sub_0083675C(Node: TOSWParserStruct);                     { LoadFromStruct }
    procedure Sub_008369EC(Stream: TStream);                            { Save }
    procedure Sub_00836AC4(Value: Boolean);                             { SetUseRanges }
    procedure Sub_00836AEC;                                             { skip the delay }
  end;

  { 0x833484, InstanceSize $14 }
  TXAmbientThreadCollection = class(TObject)
  public
    FProject: TObject;                                                  { 04 TXProject }
    FClearing: Boolean;                                                 { 08 }
    FItems: TPersistentObjectList;                                      { 0C }
    FLibrary: TXSoundLibrary;                                           { 10 }
    procedure Sub_00836398(Value: Pointer); virtual;                    { first own slot: assertion }
    constructor Create;                                                 { 0x836070 }
    destructor Destroy; override;                                       { 0x8360B8 }
    function Sub_008360E0(const AName: AnsiString): TXAmbientThreadItem; { add }
    procedure Sub_0083616C;                                             { Clear }
    procedure Sub_0083619C(Index: Integer);                             { Delete }
    function Sub_00836280(Index: Integer): TXAmbientThreadItem;         { item }
    function Sub_00836294(const AName: AnsiString): TXAmbientThreadItem; { by name }
    function Sub_00836314: TOSWBaseSceneObject;                         { listener }
    procedure Sub_0083632C(Sender: TObject; DeltaTime, NewTime: Double); { DoProgress }
    procedure Sub_00836364(Value: TXSoundLibrary);                      { SetLibrary }
    procedure Sub_008363A8(Stream: TStream);                            { Load }
    procedure Sub_008363F4(Node: TOSWParserStruct);                     { LoadFromStruct }
    procedure Sub_0083643C(Stream: TStream);                            { Save }
    function Sub_008364A4: Integer;                                     { count }
  end;

  { 0x832BEC, InstanceSize $CC }
  TXSoundVolume = class(TOSWSphere)
  public
    FReserved_C4: LongInt;                                              { C4 PORT: unused gap of the native layout }
    FVolumeName: AnsiString;                                            { C8 }
    constructor Create(AOwner: TComponent); override;                   { 0x833DF0 }
    destructor Destroy; override;                                       { 0x833E6C }
    procedure Assign(Source: TPersistent); override;                    { 0x833E94 }
    function GetSoundLibrary: TXSoundLibrary;                           { 0x833A44 }
    procedure SetSoundLibrary(Value: TXSoundLibrary);                   { 0x833A58 }
    function GetVolumeRadius: Single;                                   { 0x833A70 }
    procedure SetVolumeRadius(Value: Single);                           { 0x833A88 }
    function GetMaxVolumeRadius: Single;                                { 0x833AAC }
    procedure SetMaxVolumeRadius(Value: Single);                        { 0x833AC4 }
    function GetSoundName: AnsiString;                                  { 0x833AE8 }
    procedure SetSoundName(const Value: AnsiString);                    { 0x833B04 }
    function GetPlaying: Boolean;                                       { 0x833B3C }
    procedure SetPlaying(Value: Boolean);                               { 0x833B50 }
    function GetPriority: Integer;                                      { 0x833B6C }
    procedure SetPriority(Value: Integer);                              { 0x833B7C }
    function GetVolume: Single;                                         { 0x833B94 }
    procedure SetVolume(Value: Single);                                 { 0x833BAC }
    function GetMinDistance: Single;                                    { 0x833BC8 }
    procedure SetMinDistance(Value: Single);                            { 0x833BE0 }
    function GetMaxDistance: Single;                                    { 0x833BFC }
    procedure SetMaxDistance(Value: Single);                            { 0x833C14 }
    function GetInsideConeAngle: Single;                                { 0x833C30 }
    procedure SetInsideConeAngle(Value: Single);                        { 0x833C48 }
    function GetOutsideConeAngle: Single;                               { 0x833C64 }
    procedure SetOutsideConeAngle(Value: Single);                       { 0x833C7C }
    function GetConeOutsideVolume: Single;                              { 0x833C98 }
    procedure SetConeOutsideVolume(Value: Single);                      { 0x833CB0 }
    function GetNbLoops: Integer;                                       { 0x833CCC }
    procedure SetNbLoops(Value: Integer);                               { 0x833CDC }
    function GetFrequency: Integer;                                     { 0x833CF4 }
    procedure SetFrequency(Value: Integer);                             { 0x833D04 }
    function GetSoundEmitter: TOSWBSoundEmitter;                        { 0x833D1C }
    function GetSoundSource: TOSWBaseSoundSource;                       { 0x833D30 }
    function GetMute: Boolean;                                          { 0x833D40 }
    procedure SetMute(Value: Boolean);                                  { 0x833D50 }
    function GetKillSndOutOfRad: Boolean;                               { 0x833D68 }
    procedure SetKillSndOutOfRad(Value: Boolean);                       { 0x833D7C }
    function GetPause: Boolean;                                         { 0x833D98 }
    procedure SetPause(Value: Boolean);                                 { 0x833DA8 }
    function GetRandomOffset: Integer;                                  { 0x833DC0 }
    procedure SetRandomOffset(Value: Integer);                          { 0x833DD4 }
    procedure Sub_00834050(Stream: TStream);                            { Save }
    procedure Sub_008342E0(Stream: TStream);                            { Load }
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

  { 0x833040, InstanceSize $A8 }
  TXSoundVolumes = class(TOSWBaseSceneObject)
  public
    FSoundLibrary: TXSoundLibrary;                                      { A0 }
    FPlaying: Boolean;                                                  { A4 }
    FMute: Boolean;                                                     { A5 }
    FPause: Boolean;                                                    { A6 }
    constructor Create(AOwner: TComponent); override;                   { 0x8346C4 }
    destructor Destroy; override;                                       { 0x834710 }
    procedure Assign(Source: TPersistent); override;                    { 0x834738 }
    function GetSoundLibrary: TXSoundLibrary;                           { 0x834564 }
    procedure SetSoundLibrary(Value: TXSoundLibrary);                   { 0x83456C }
    function GetPlaying: Boolean;                                       { 0x8345BC }
    procedure SetPlaying(Value: Boolean);                               { 0x8345C4 }
    function GetMute: Boolean;                                          { 0x834614 }
    procedure SetMute(Value: Boolean);                                  { 0x83461C }
    function GetPause: Boolean;                                         { 0x83466C }
    procedure SetPause(Value: Boolean);                                 { 0x834674 }
    function Sub_00834800: TXSoundVolume;                               { add a volume }
    procedure Sub_00834890;                                             { delete the children (slot 30) }
    function Sub_00834898: Integer;                                     { volume count }
    procedure Sub_008348D8(Stream: TStream);                            { Save }
    procedure Sub_008349BC(Stream: TStream);                            { Load }
    procedure Sub_00834A90(const FileName: AnsiString);                 { LoadFromFile }
  published
    property SoundLibrary: TXSoundLibrary read GetSoundLibrary write SetSoundLibrary;
    property Playing: Boolean read GetPlaying write SetPlaying;
    property Mute: Boolean read GetMute write SetMute;
    property Pause: Boolean read GetPause write SetPause;
  end;

const
  { 0x8FA75C: names of TOSWSoundEnvironment for the settings file }
  G_008FA75C: array[0..25] of AnsiString = ('seDefault', 'sePaddedCell', 'seRoom', 'seBathroom', 'seLivingRoom',
    'seStoneroom', 'seAuditorium', 'seConcertHall', 'seCave', 'seArena', 'seHangar', 'seCarpetedHallway',
    'seHallway', 'seStoneCorridor', 'seAlley', 'seForest', 'seCity', 'seMountains', 'seQuarry', 'sePlain',
    'seParkingLot', 'seSewerPipe', 'seUnderWater', 'seDrugged', 'seDizzy', 'sePsychotic');

function Sub_00833A28: Byte;                                            { best available sound interface }

implementation

uses
  D7Compare, D7StrFloat,
  D7Math, OSWTexture, OSWState, OSWApplicationFileIO, OSWGeometry, OSWSMFMOD, OSWSMOpenAL, ValueReader, debug, XProject,
  XCamera;

{ ------------------------------------------------------------------ helpers }

function Sub_00833A28: Byte;
begin
  if OSWSMOpenAL.Sub_00570BE8 then
  begin
    Result := 3;
    Exit;
  end;
  if OSWSMFMOD.Sub_0056D870 then
    Result := 1
  else
    Result := 0;
end;

{ ------------------------------------------------------------------ TXSoundVolume }

function TXSoundVolume.GetSoundLibrary: TXSoundLibrary;
begin
  Result := TXSoundLibrary(GetSoundSource.SoundLibrary);
end;

procedure TXSoundVolume.SetSoundLibrary(Value: TXSoundLibrary);
begin
  GetSoundSource.SoundLibrary := Value;
end;

function TXSoundVolume.GetVolumeRadius: Single;
begin
  Result := GetSoundSource.FVolumeRadius;
end;

procedure TXSoundVolume.SetVolumeRadius(Value: Single);
begin
  GetSoundSource.VolumeRadius := Value;
  Radius := Value;
end;

function TXSoundVolume.GetMaxVolumeRadius: Single;
begin
  Result := GetSoundSource.FMaxVolumeRadius;
end;

procedure TXSoundVolume.SetMaxVolumeRadius(Value: Single);
begin
  GetSoundSource.MaxVolumeRadius := Value;
  Radius := Value;
end;

function TXSoundVolume.GetSoundName: AnsiString;
begin
  Result := GetSoundSource.FSoundName;
end;

procedure TXSoundVolume.SetSoundName(const Value: AnsiString);
begin
  GetSoundSource.SoundName := Value;
  if GetSoundSource.Sub_005151E8 <> nil then
    GetSoundSource.Sub_005151E8.FRequested := True;
end;

function TXSoundVolume.GetPlaying: Boolean;
begin
  Result := GetSoundEmitter.Sub_00516980;
end;

procedure TXSoundVolume.SetPlaying(Value: Boolean);
begin
  GetSoundEmitter.Sub_00516B70(Value, False, 0);
end;

function TXSoundVolume.GetPriority: Integer;
begin
  Result := GetSoundSource.FPriority;
end;

procedure TXSoundVolume.SetPriority(Value: Integer);
begin
  GetSoundSource.Priority := Value;
end;

function TXSoundVolume.GetVolume: Single;
begin
  Result := GetSoundSource.FVolume;
end;

procedure TXSoundVolume.SetVolume(Value: Single);
begin
  GetSoundSource.Volume := Value;
end;

function TXSoundVolume.GetMinDistance: Single;
begin
  Result := GetSoundSource.FMinDistance;
end;

procedure TXSoundVolume.SetMinDistance(Value: Single);
begin
  GetSoundSource.MinDistance := Value;
end;

function TXSoundVolume.GetMaxDistance: Single;
begin
  Result := GetSoundSource.FMaxDistance;
end;

procedure TXSoundVolume.SetMaxDistance(Value: Single);
begin
  GetSoundSource.MaxDistance := Value;
end;

function TXSoundVolume.GetInsideConeAngle: Single;
begin
  Result := GetSoundSource.FInsideConeAngle;
end;

procedure TXSoundVolume.SetInsideConeAngle(Value: Single);
begin
  GetSoundSource.InsideConeAngle := Value;
end;

function TXSoundVolume.GetOutsideConeAngle: Single;
begin
  Result := GetSoundSource.FOutsideConeAngle;
end;

procedure TXSoundVolume.SetOutsideConeAngle(Value: Single);
begin
  GetSoundSource.OutsideConeAngle := Value;
end;

function TXSoundVolume.GetConeOutsideVolume: Single;
begin
  { the game reads the outside cone angle (+$2C) here, not the cone outside volume (+$30) }
  Result := GetSoundSource.FOutsideConeAngle;
end;

procedure TXSoundVolume.SetConeOutsideVolume(Value: Single);
begin
  GetSoundSource.ConeOutsideVolume := Value;
end;

function TXSoundVolume.GetNbLoops: Integer;
begin
  Result := GetSoundSource.FNbLoops;
end;

procedure TXSoundVolume.SetNbLoops(Value: Integer);
begin
  GetSoundSource.NbLoops := Value;
end;

function TXSoundVolume.GetFrequency: Integer;
begin
  Result := GetSoundSource.FFrequency;
end;

procedure TXSoundVolume.SetFrequency(Value: Integer);
begin
  GetSoundSource.Frequency := Value;
end;

function TXSoundVolume.GetSoundEmitter: TOSWBSoundEmitter;
begin
  Result := Sub_0051497C(GetBehaviours);
end;

function TXSoundVolume.GetSoundSource: TOSWBaseSoundSource;
begin
  Result := GetSoundEmitter.FSource;
end;

function TXSoundVolume.GetMute: Boolean;
begin
  Result := GetSoundEmitter.FMute;
end;

procedure TXSoundVolume.SetMute(Value: Boolean);
begin
  GetSoundEmitter.Sub_00516C54(Value);
end;

function TXSoundVolume.GetKillSndOutOfRad: Boolean;
begin
  Result := GetSoundEmitter.FSource.FKillSndOutOfRad;
end;

procedure TXSoundVolume.SetKillSndOutOfRad(Value: Boolean);
begin
  GetSoundEmitter.FSource.KillSndOutOfRad := Value;
end;

function TXSoundVolume.GetPause: Boolean;
begin
  Result := GetSoundEmitter.FPause;
end;

procedure TXSoundVolume.SetPause(Value: Boolean);
begin
  GetSoundEmitter.Sub_00516C78(Value);
end;

function TXSoundVolume.GetRandomOffset: Integer;
begin
  Result := GetSoundEmitter.FSource.FRandomOffset;
end;

procedure TXSoundVolume.SetRandomOffset(Value: Integer);
begin
  GetSoundEmitter.FSource.RandomOffset := Value;
end;

constructor TXSoundVolume.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVolumeName := '';
  Radius := 1.0;
  Material.BackProperties.PolygonMode := pmLines;
  Material.FrontProperties.PolygonMode := pmLines;
  ObjectStyle := [TOSWObjectStyle(0)];                 { set constant 0x833E68 = $01 }
end;

destructor TXSoundVolume.Destroy;
begin
  inherited Destroy;
end;

procedure TXSoundVolume.Assign(Source: TPersistent);
var
  S: TXSoundVolume;
begin
  inherited Assign(Source);
  if not (Source is TXSoundVolume) then
    Exit;
  S := TXSoundVolume(Source);
  FVolumeName := S.FVolumeName;
  SetSoundLibrary(S.GetSoundLibrary);
  SetSoundName(S.GetSoundName);
  SetPlaying(S.GetPlaying);
  SetPriority(S.GetPriority);
  SetVolume(S.GetVolume);
  SetMinDistance(S.GetMinDistance);
  SetMaxDistance(S.GetMaxDistance);
  SetInsideConeAngle(S.GetInsideConeAngle);
  SetOutsideConeAngle(S.GetOutsideConeAngle);
  SetConeOutsideVolume(S.GetConeOutsideVolume);
  SetNbLoops(S.GetNbLoops);
  SetFrequency(S.GetFrequency);
  SetMute(S.GetMute);
  SetPause(S.GetPause);
  SetVolumeRadius(S.GetVolumeRadius);
  SetMaxVolumeRadius(S.GetMaxVolumeRadius);
  SetKillSndOutOfRad(S.GetKillSndOutOfRad);
  SetRandomOffset(S.GetRandomOffset);
end;

{ 0x834050: one sound volume of the map save }
procedure TXSoundVolume.Sub_00834050(Stream: TStream);
var
  B: Boolean;
  I: Integer;
  F, X, Y, Z: Single;
begin
  if Stream = nil then
    Exit;
  ValueReader.Sub_00846A88(Stream, FVolumeName);
  if GetSoundLibrary <> nil then
  begin
    ValueReader.Sub_00846A88(Stream, GetSoundLibrary.NameLibrary);
    ValueReader.Sub_00846A88(Stream, GetSoundLibrary.FileNameLibrary);
  end
  else
  begin
    ValueReader.Sub_00846A88(Stream, '');
    ValueReader.Sub_00846A88(Stream, '');
  end;
  ValueReader.Sub_00846A88(Stream, GetSoundName);
  B := GetPlaying;            Stream.Write(B, 1);
  I := GetPriority;           Stream.Write(I, 4);
  F := GetVolume;             Stream.Write(F, 4);
  F := GetMinDistance;        Stream.Write(F, 4);
  F := GetMaxDistance;        Stream.Write(F, 4);
  F := GetInsideConeAngle;    Stream.Write(F, 4);
  F := GetOutsideConeAngle;   Stream.Write(F, 4);
  F := GetConeOutsideVolume;  Stream.Write(F, 4);
  I := GetNbLoops;            Stream.Write(I, 4);
  I := GetFrequency;          Stream.Write(I, 4);
  B := GetMute;               Stream.Write(B, 1);
  B := GetPause;              Stream.Write(B, 1);
  X := Position.FCoords[0];
  Y := Position.FCoords[1];
  Z := Position.FCoords[2];
  Stream.Write(X, 4);
  Stream.Write(Y, 4);
  Stream.Write(Z, 4);
  F := GetVolumeRadius;       Stream.Write(F, 4);
  I := GetRandomOffset;       Stream.Write(I, 4);
  B := GetKillSndOutOfRad;    Stream.Write(B, 1);
  F := GetMaxVolumeRadius;    Stream.Write(F, 4);
end;

{ 0x8342E0 }
procedure TXSoundVolume.Sub_008342E0(Stream: TStream);
var
  B: Boolean;
  I: Integer;
  F, X, Y, Z: Single;
  S: AnsiString;
begin
  if Stream = nil then
    Exit;
  FVolumeName := ValueReader.Sub_00846A44(Stream);
  S := ValueReader.Sub_00846A44(Stream);       { library name, ignored }
  S := ValueReader.Sub_00846A44(Stream);       { library file name, ignored }
  S := ValueReader.Sub_00846A44(Stream);
  SetSoundName(S);
  Stream.Read(B, 1); SetPlaying(B);
  Stream.Read(I, 4); SetPriority(I);
  Stream.Read(F, 4); SetVolume(F);
  Stream.Read(F, 4); SetMinDistance(F);
  Stream.Read(F, 4); SetMaxDistance(F);
  Stream.Read(F, 4); SetInsideConeAngle(F);
  Stream.Read(F, 4); SetOutsideConeAngle(F);
  Stream.Read(F, 4); SetConeOutsideVolume(F);
  Stream.Read(I, 4); SetNbLoops(I);
  Stream.Read(I, 4); SetFrequency(I);
  Stream.Read(B, 1); SetMute(B);
  Stream.Read(B, 1); SetPause(B);
  Stream.Read(X, 4);
  Stream.Read(Y, 4);
  Stream.Read(Z, 4);
  Position.Sub_00890D34(0, X);
  Position.Sub_00890D34(1, Y);
  Position.Sub_00890D34(2, Z);
  Stream.Read(F, 4); SetVolumeRadius(F);
  Stream.Read(I, 4); SetRandomOffset(I);
  Stream.Read(B, 1); SetKillSndOutOfRad(B);
  Stream.Read(F, 4); SetMaxVolumeRadius(F);
end;

{ ------------------------------------------------------------------ TXSoundVolumes }

function TXSoundVolumes.GetSoundLibrary: TXSoundLibrary;
begin
  Result := FSoundLibrary;
end;

procedure TXSoundVolumes.SetSoundLibrary(Value: TXSoundLibrary);
var
  I: Integer;
begin
  FSoundLibrary := Value;
  for I := 0 to Sub_004C9D90 - 1 do
    if Sub_004C9D70(I) is TXSoundVolume then
      TXSoundVolume(Sub_004C9D70(I)).SetSoundLibrary(FSoundLibrary);
end;

function TXSoundVolumes.GetPlaying: Boolean;
begin
  Result := FPlaying;
end;

procedure TXSoundVolumes.SetPlaying(Value: Boolean);
var
  I: Integer;
begin
  FPlaying := Value;
  for I := 0 to Sub_004C9D90 - 1 do
    if Sub_004C9D70(I) is TXSoundVolume then
      TXSoundVolume(Sub_004C9D70(I)).SetPlaying(FPlaying);
end;

function TXSoundVolumes.GetMute: Boolean;
begin
  Result := FMute;
end;

procedure TXSoundVolumes.SetMute(Value: Boolean);
var
  I: Integer;
begin
  FMute := Value;
  for I := 0 to Sub_004C9D90 - 1 do
    if Sub_004C9D70(I) is TXSoundVolume then
      TXSoundVolume(Sub_004C9D70(I)).SetMute(FMute);
end;

function TXSoundVolumes.GetPause: Boolean;
begin
  Result := FPause;
end;

procedure TXSoundVolumes.SetPause(Value: Boolean);
var
  I: Integer;
begin
  FPause := Value;
  for I := 0 to Sub_004C9D90 - 1 do
    if Sub_004C9D70(I) is TXSoundVolume then
      TXSoundVolume(Sub_004C9D70(I)).SetPause(FPause);
end;

constructor TXSoundVolumes.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPlaying := True;
  FMute := False;
  FPause := False;
end;

destructor TXSoundVolumes.Destroy;
begin
  inherited Destroy;
end;

procedure TXSoundVolumes.Assign(Source: TPersistent);
var
  S: TXSoundVolumes;
  V: TXSoundVolume;
  I: Integer;
begin
  inherited Assign(Source);
  if not (Source is TXSoundVolumes) then
    Exit;
  Sub_00834890;
  S := TXSoundVolumes(Source);
  SetSoundLibrary(S.GetSoundLibrary);
  for I := 0 to S.Sub_004C9D90 - 1 do
    if S.Sub_004C9D70(I) is TXSoundVolume then
    begin
      V := Sub_00834800;
      V.Assign(S.Sub_004C9D70(I));
      V.SetSoundLibrary(GetSoundLibrary);
    end;
  FPlaying := S.FPlaying;
  FMute := S.FMute;
  FPause := S.FPause;
end;

function TXSoundVolumes.Sub_00834800: TXSoundVolume;
begin
  Result := TXSoundVolume(Sub_004C9EE4(TXSoundVolume));
  Result.FVolumeName := 'soundvolume' + IntToStr(Result.Sub_004CB730);
  Result.SetSoundLibrary(GetSoundLibrary);
end;

procedure TXSoundVolumes.Sub_00834890;
begin
  Sub_004C9A64;
end;

function TXSoundVolumes.Sub_00834898: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Sub_004C9D90 - 1 do
    if Sub_004C9D70(I) is TXSoundVolume then
      Inc(Result);
end;

{ 0x8348D8: sound volumes of the map save }
procedure TXSoundVolumes.Sub_008348D8(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  if GetSoundLibrary <> nil then
  begin
    ValueReader.Sub_00846A88(Stream, GetSoundLibrary.NameLibrary);
    ValueReader.Sub_00846A88(Stream, GetSoundLibrary.FileNameLibrary);
  end
  else
  begin
    ValueReader.Sub_00846A88(Stream, '');
    ValueReader.Sub_00846A88(Stream, '');
  end;
  Stream.Write(FPlaying, 1);
  Stream.Write(FMute, 1);
  Stream.Write(FPause, 1);
  N := Sub_00834898;
  Stream.Write(N, 4);
  for I := 0 to Sub_004C9D90 - 1 do
    if Sub_004C9D70(I) is TXSoundVolume then
      TXSoundVolume(Sub_004C9D70(I)).Sub_00834050(Stream);
end;

{ 0x8349BC }
procedure TXSoundVolumes.Sub_008349BC(Stream: TStream);
var
  N: Integer;
  LibName, LibFile: AnsiString;
begin
  if Stream = nil then
    Exit;
  Sub_00834890;
  LibName := ValueReader.Sub_00846A44(Stream);
  LibFile := ValueReader.Sub_00846A44(Stream);
  Stream.Read(FPlaying, 1);
  Stream.Read(FMute, 1);
  Stream.Read(FPause, 1);
  Stream.Read(N, 4);
  for N := N - 1 downto 0 do
    Sub_00834800.Sub_008342E0(Stream);
end;

procedure TXSoundVolumes.Sub_00834A90(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_008349BC(Stream);
  finally
    Stream.Free;
  end;
end;

{ ------------------------------------------------------------------ TXSoundItem }

constructor TXSoundItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FSoundName := '';
  FDelay := 0;
  FVolume := 1.0;
  FFrequency := -1;
end;

destructor TXSoundItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXSoundItem.dep_00834B68(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if FDelay <> Value then
  begin
    FChanges := FChanges + [sscStatus];
    FDelay := Value;
  end;
end;

procedure TXSoundItem.dep_00834BAC(Value: Integer);
begin
  if Value <> FFrequency then
  begin
    FChanges := FChanges + [sscStatus];
    FFrequency := Value;
  end;
end;

procedure TXSoundItem.dep_00834BCC(const Value: AnsiString);
begin
  if FSoundName <> Value then
  begin
    FChanges := FChanges + [sscSample];
    FSoundName := Value;
  end;
end;

procedure TXSoundItem.dep_00834BFC(Value: Single);
var
  E: Extended;
begin
  { the game compares the new volume with the frequency field (FILD +$1C), then stores the volume }
  E := FFrequency;
  if E <> Value then
  begin
    FChanges := FChanges + [sscStatus];
    FVolume := Value;
  end;
end;

procedure TXSoundItem.Assign(Source: TPersistent);
var
  S: TXSoundItem;
begin
  if Source is TXSoundItem then
  begin
    S := TXSoundItem(Source);
    FSoundName := S.FSoundName;
    FDelay := S.FDelay;
    FVolume := S.FVolume;
    FFrequency := S.FFrequency;
  end;
end;

procedure TXSoundItem.Sub_00834C64(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  FSoundName := ValueReader.Sub_00846A44(Stream);
  Stream.Read(FDelay, 4);
  Stream.Read(FVolume, 4);
  Stream.Read(FFrequency, 4);
end;

procedure TXSoundItem.Sub_00834CE8(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  ValueReader.Sub_00846A88(Stream, FSoundName);
  Stream.Write(FDelay, 4);
  Stream.Write(FVolume, 4);
  Stream.Write(FFrequency, 4);
end;

procedure TXSoundItem.Sub_00834D30(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FSoundName := Node.Sub_00896BAC('SoundName', '');
  FDelay := Node.Sub_00896B1C('Delay', 0);
  FVolume := Node.Sub_00896B1C('Volume', 0);
  FFrequency := Node.Sub_00896A8C('Frequency', 0);
end;

{ ------------------------------------------------------------------ TXSoundCollection }

procedure TXSoundCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
begin
  if (Action <> cnAdded) and Assigned(FOnRemoveItem) then
    FOnRemoveItem(Item);
  inherited Notify(Item, Action);
  if (Action = cnAdded) and Assigned(FOnAddItem) then
    FOnAddItem(Item);
end;

constructor TXSoundCollection.Create;
begin
  inherited Create(TXSoundItem);
  FOnRemoveItem := nil;
  FOnAddItem := nil;
end;

destructor TXSoundCollection.Destroy;
begin
  inherited Destroy;
end;

procedure TXSoundCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

function TXSoundCollection.Sub_00834E0C(Index: Integer): TXSoundItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXSoundItem(Items[Index])
  else
    Result := nil;
end;

function TXSoundCollection.Sub_00834E34(const AName: AnsiString): TXSoundItem;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    Result := Sub_00834E0C(I);
    if SameText(Result.FSoundName, AName) then
      Exit;
  end;
  Result := nil;
end;

function TXSoundCollection.Sub_00834F70(const AName: AnsiString): TXSoundItem;
begin
  Result := Add as TXSoundItem;
  Result.FSoundName := AName;
end;

procedure TXSoundCollection.Sub_00834FD4(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  N := Count;
  Stream.Write(N, 4);
  for I := 0 to Count - 1 do
    Sub_00834E0C(I).Sub_00834CE8(Stream);
end;

procedure TXSoundCollection.Sub_00835030(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then
    Exit;
  Clear;
  for I := 0 to Node.Sub_008959B0 - 1 do
    Sub_00834F70('').Sub_00834D30(Node.Sub_00895D5C(I));
end;

procedure TXSoundCollection.Sub_00835078(Stream: TStream);
var
  N: Integer;
begin
  if Stream = nil then
    Exit;
  Clear;
  Stream.Read(N, 4);
  for N := N - 1 downto 0 do
    Sub_00834F70('').Sub_00834C64(Stream);
end;

{ ------------------------------------------------------------------ TXSoundManager }

procedure TXSoundManager.SetSoundInterface(Value: Byte);
var
  M: TOSWSoundManager;
begin
  if Value = GetSoundInterface then
    Exit;
  if Sub_00514920 <> nil then
    Sub_00514920.Free;
  if Value = 1 then
    M := TOSWSMFMOD.Create
  else if Value = 3 then
    M := TOSWSMOpenAL.Create
  else
    M := nil;                                  { 2 and the others: no driver }
  if M <> nil then
  begin
    M.Sub_0051567C(True);
    if M.FActive then
      FSoundInterface := Value
    else
      FSoundInterface := 0;
  end
  else
    FSoundInterface := 0;
end;

function TXSoundManager.GetSoundInterface: Byte;
begin
  if Sub_00514920 = nil then
  begin
    Result := 0;
    Exit;
  end;
  if Sub_00514920.ClassType = TOSWSMFMOD then
    Result := 1
  else if Sub_00514920.ClassType = TOSWSMOpenAL then
    Result := 3
  else
    Result := 0;
end;

procedure TXSoundManager.SetActive(Value: Boolean);
begin
  if (not Value) and (Sub_00514920 <> nil) then
  begin
    Sub_00514920.Free;
    Exit;
  end;
  if Value then
    SetSoundInterface(FSoundInterface);
end;

function TXSoundManager.GetActive: Boolean;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FActive
  else
    Result := False;
end;

function TXSoundManager.GetActiveManager: TOSWSoundManager;
begin
  Result := Sub_00514920;
end;

procedure TXSoundManager.SetMaxChannels(Value: Integer);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515D00(Value);
end;

function TXSoundManager.GetMaxChannels: Integer;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FMaxChannels
  else
    Result := 8;
end;

procedure TXSoundManager.SetMasterVolume(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515CB4(Value);
end;

function TXSoundManager.GetMasterVolume: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FMasterVolume
  else
    Result := 0;
end;

procedure TXSoundManager.SetListener(Value: TOSWBaseSceneObject);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.FListener := Value;           { 0x51603C stores the listener at +$0C }
end;

function TXSoundManager.GetListener: TOSWBaseSceneObject;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FListener
  else
    Result := nil;
end;

procedure TXSoundManager.SetEnvironment(Value: TOSWSoundEnvironment);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515E0C(Value);
end;

function TXSoundManager.GetEnvironment: TOSWSoundEnvironment;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FSoundEnvironment
  else
    Result := TOSWSoundEnvironment(0);
end;

function TXSoundManager.GetOutputFrequency: Integer;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FOutputFrequency
  else
    Result := 44100;
end;

procedure TXSoundManager.SetOutputFrequency(Value: Integer);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515D18(Value);
end;

function TXSoundManager.GetUpdateFrequency: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FUpdateFrequency
  else
    Result := 10.0;
end;

procedure TXSoundManager.SetUpdateFrequency(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515D34(Value);
end;

function TXSoundManager.GetDistanceFactor: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FDistanceFactor
  else
    Result := 1.0;
end;

procedure TXSoundManager.SetDistanceFactor(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515D58(Value);
end;

function TXSoundManager.GetRollOffFactor: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FRollOffFactor
  else
    Result := 1.0;
end;

procedure TXSoundManager.SetRollOffFactor(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515D8C(Value);
end;

function TXSoundManager.GetDopplerFactor: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FDopplerFactor
  else
    Result := 1.0;
end;

procedure TXSoundManager.SetDopplerFactor(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515DC0(Value);
end;

function TXSoundManager.GetHeightFactor: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FVerticalScale
  else
    Result := 1.0;
end;

procedure TXSoundManager.SetHeightFactor(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.FVerticalScale := Value;
end;

function TXSoundManager.GetScaleFactor: Single;
begin
  if Sub_00514920 <> nil then
    Result := Sub_00514920.FPositionScale
  else
    Result := 1.0;
end;

procedure TXSoundManager.SetScaleFactor(Value: Single);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.FPositionScale := Value;
end;

constructor TXSoundManager.Create;
begin
  inherited Create;
  SetSoundInterface(Sub_00833A28);
  SetMasterVolume(1.0);
  SetMaxChannels(32);
end;

destructor TXSoundManager.Destroy;
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Free;
  inherited Destroy;
end;

procedure TXSoundManager.Sub_00835508(Index: Integer; const Info: TOSWSoundGroupInfo);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00515E40(Index, Info);
end;

procedure TXSoundManager.Sub_00835528(const ProgressTime: TProgressTimes);
begin
  if Sub_00514920 <> nil then
    Sub_00514920.Sub_00516748(ProgressTime);
end;

procedure TXSoundManager.Sub_00835528(DeltaTime, NewTime: Double);
var
  T: TProgressTimes;
begin
  T.deltaTime := DeltaTime;
  T.newTime := NewTime;
  Sub_00835528(T);
end;

{ 0x835544: the sound settings file (3D factors and the sound groups) }
procedure TXSoundManager.Sub_00835544(const FileName: AnsiString);
var
  Doc: TOSWParserEx;
  Node, Groups, G: TOSWParserStruct;
  Info: TOSWSoundGroupInfo;
  I: Integer;
begin
  Doc := TOSWParserEx.Create;
  if Doc.Sub_008990CC(FileName) and (Doc.Sub_0089909C > 0) then
  begin
    Node := Doc.Sub_008990A4(0);
    SetMaxChannels(Node.Sub_00896A8C('MaxChannels', GetMaxChannels));
    SetEnvironment(TOSWSoundEnvironment(OSWSerializer.Sub_00895358(G_008FA75C,
      Node.Sub_00896BAC('Environment', G_008FA75C[Ord(GetEnvironment) and $7F]), Ord(GetEnvironment) and $7F)));
    SetOutputFrequency(Node.Sub_00896A8C('OutputFrequency', GetOutputFrequency));
    SetUpdateFrequency(Node.Sub_00896B1C('UpdateFrequency', GetUpdateFrequency));
    SetDistanceFactor(Node.Sub_00896B1C('DistanceFactor', GetDistanceFactor));
    SetRollOffFactor(Node.Sub_00896B1C('RollOffFactor', GetRollOffFactor));
    SetDopplerFactor(Node.Sub_00896B1C('DopplerFactor', GetDopplerFactor));
    SetHeightFactor(Node.Sub_00896B1C('HeightFactor', GetHeightFactor));
    SetScaleFactor(Node.Sub_00896B1C('ScaleFactor', GetScaleFactor));
    Groups := Node.Sub_008959F8('groups');
    if Groups <> nil then
      for I := 0 to Groups.Sub_008959B0 - 1 do
      begin
        G := Groups.Sub_00895D5C(I);
        Info.Enabled := G.Sub_008967B4('enabled', False);
        Info.Volume := G.Sub_00896B1C('power', 0);
        Info.Owner := nil;                     { PORT: the game leaves this stack slot uninitialised }
        Sub_00835508(D7StrToIntDef(G.FName, 0), Info);
      end;
  end;
  Doc.Free;
end;

{ ------------------------------------------------------------------ TXAmbientThreadItem }

constructor TXAmbientThreadItem.Create(AOwner: TXAmbientThreadCollection);
begin
  inherited Create;
  FOwner := AOwner;
  if AOwner <> nil then
    AOwner.FItems.Sub_0089DD90(Self);
  FSounds := TXSoundCollection.Create;
  FSounds.FOnRemoveItem := Sub_00835F60;
  FSounds.FOnAddItem := Sub_008364AC;
  FEmitter := nil;
  FActiveSound := nil;
  FPlaying := False;
  FMute := False;
  FPause := False;
  FDeferredDestroying := False;
  FLoop := True;
  FPriority := 0;
  FDelay := -1;
  FName := '<noname>';
  FDetached := False;
  FRangeLow := -100;
  FRangeHigh := 100;
  FUseRanges := False;
  FCurrentRange := $FF;
  FFadeIn := False;
  FFadeTime := 0;
end;

destructor TXAmbientThreadItem.Destroy;
begin
  { PORT: the game frees the emitter without clearing the field, and the cue collection freed next calls
    Sub_00835F60 through the dangling pointer; the field is cleared here and Sub_00835F60 tests it }
  FreeAndNil(FEmitter);
  FSounds.Free;
  if (FOwner <> nil) and not FOwner.FClearing then
    FOwner.FItems.Sub_0089E038(Self);
  inherited Destroy;
end;

procedure TXAmbientThreadItem.Sub_008359F4(DeltaTime: Double);
var
  V: Single;
  E, T, C: Extended;
  I: Integer;
  S: TXSoundItem;
begin
  if FPlaying then
  begin
    if FActiveSound = nil then
      Exit;
    if FDelay > 0 then
    begin
      FDelay := FDelay - DeltaTime;
      if NotTrue(FDelay > 0) then
      begin
        FDelay := -1;
        Sub_00835DCC;
      end;
      Exit;
    end;
    if FUseRanges and (FOwner.FProject <> nil) then
    begin
      V := TXProject(FOwner.FProject).GetCamera.Sub_007AEB38;
      if NotTrue(V > FRangeLow) then
        V := 0
      else if V >= FRangeHigh then                { 835AB0, jb: not with NaN }
        V := 0
      else
      begin
        E := (2.0 * V - FRangeLow - FRangeHigh) * 3.0 / (FRangeHigh - FRangeLow);
        E := D7Exp(E * E * (-0.5));
        C := -4.5;
        T := E - D7Exp(C);
        V := T / (1.0 - D7Exp(C));
        if V < 0 then
          V := 0
        else if V > 1 then
          V := 1;
      end;
      V := OSWGeometry.Sub_004A2B6C(FCurrentRange, V * 255.0, DeltaTime);
      FCurrentRange := Byte(OSWGeometry.Sub_004A698C(V));
    end;
    if FEmitter = nil then
      Exit;
    if not FEmitter.Sub_00516980 then
    begin
      FDelay := 1;
      if FLoop and not FDetached then
      begin
        I := Sub_00835ED0 + 1;
        if I >= FSounds.Count then
          I := 0;
        FActiveSound := nil;
        Sub_00835F28(I);
        if (FActiveSound <> nil) and (FActiveSound.FDelay > 0) then
          FDelay := FActiveSound.FDelay
        else
          FDelay := -1;
      end
      else
        Sub_008364D0(False, False, 0);
      Sub_00835DCC;
    end
    else
    begin
      S := FActiveSound;
      if S.FChanges <> [] then
      begin
        if sscSample in FActiveSound.FChanges then
        begin
          FEmitter.Sub_00516B70(False, False, 0);
          FEmitter.FSource.SoundName := Sub_00835EE4;
          Sub_00835DCC;
        end
        else
        begin
          FEmitter.FSource.Volume := S.FVolume;
          FEmitter.FSource.Frequency := FActiveSound.FFrequency;
        end;
        FActiveSound.FChanges := [];
        Sub_00835D28(FLoop);
      end;
      FEmitter.FCurrentRange := FCurrentRange;
    end;
  end
  else if FDetached and ((FEmitter = nil) or not FEmitter.Sub_00516980) then
    Free;
end;

procedure TXAmbientThreadItem.Sub_00835D10(Value: Boolean);
begin
  FMute := Value;
  if FEmitter <> nil then
    FEmitter.Sub_00516C54(FMute);
end;

procedure TXAmbientThreadItem.Sub_00835D28(Value: Boolean);
begin
  FLoop := Value;
  if FEmitter = nil then
    Exit;
  if FSounds.Count > 1 then
    FEmitter.FSource.NbLoops := 1
  else if (FActiveSound <> nil) and FLoop and (0.005 > FActiveSound.FDelay) then
    FEmitter.FSource.NbLoops := 2
  else
    FEmitter.FSource.NbLoops := 1;
end;

procedure TXAmbientThreadItem.Sub_00835D9C(Value: Boolean);
begin
  FPause := Value;
  if FEmitter <> nil then
    FEmitter.Sub_00516C78(FPause);
end;

procedure TXAmbientThreadItem.Sub_00835DB4(Value: Integer);
begin
  FPriority := Value;
  if FEmitter <> nil then
    FEmitter.FSource.Priority := FPriority;
end;

procedure TXAmbientThreadItem.Sub_00835DCC;
var
  Em: TOSWBSoundEmitter;
begin
  Em := FEmitter;
  if (Em = nil) or (FActiveSound = nil) or not FPlaying or (FDelay > 0) then
    Exit;
  Em.FCurrentRange := FCurrentRange;
  Em.FSource.SoundName := Sub_00835EE4;
  FEmitter.FSource.Frequency := FActiveSound.FFrequency;
  FEmitter.FSource.Priority := FPriority;
  FEmitter.FSource.Volume := FActiveSound.FVolume;
  FEmitter.Sub_00516B70(True, FFadeIn, FFadeTime);
  FEmitter.Sub_00516C54(FMute);
  FEmitter.Sub_00516C78(FPause);
  FFadeIn := False;
  FFadeTime := 0;
  Sub_00835D28(FLoop);
  FActiveSound.FChanges := [];
end;

function TXAmbientThreadItem.Sub_00835ED0: Integer;
begin
  if FActiveSound <> nil then
    Result := FActiveSound.Index
  else
    Result := -1;
end;

function TXAmbientThreadItem.Sub_00835EE4: AnsiString;
begin
  if FActiveSound <> nil then
    Result := FActiveSound.FSoundName
  else
    Result := '';
end;

procedure TXAmbientThreadItem.Sub_00835F0C(Item: TXSoundItem);
begin
  if Item = FActiveSound then
    Exit;
  if (Item <> nil) and (Item.Collection <> FSounds) then
    Exit;
  FActiveSound := Item;
  Sub_00835DCC;
end;

procedure TXAmbientThreadItem.Sub_00835F28(Index: Integer);
begin
  if (Index >= 0) and (Index < FSounds.Count) then
    Sub_00835F0C(FSounds.Sub_00834E0C(Index))
  else
    Sub_00835F0C(nil);
end;

procedure TXAmbientThreadItem.Sub_00835F60(Sender: TObject);
var
  N: Integer;
begin
  if (FOwner <> nil) and FOwner.FClearing then
    Exit;
  if Sender = FActiveSound then
  begin
    if FEmitter <> nil then                    { PORT: see Destroy }
      FEmitter.Sub_00516B70(False, False, 0);
    if FSounds.Count < 2 then
      N := -1
    else
    begin
      N := Sub_00835ED0 + 1;
      if N >= FSounds.Count then
        if FLoop then
          N := 0
        else
          N := -1;
    end;
    Sub_00835F28(N);
  end;
  if (FSounds.Count = 2) and (FActiveSound <> nil) and (0.005 > FActiveSound.FDelay) and (FEmitter <> nil) then
    FEmitter.FSource.NbLoops := 2;
end;

procedure TXAmbientThreadItem.Sub_00836008;
var
  L: TOSWBaseSceneObject;
begin
  if FEmitter <> nil then
  begin
    FEmitter.Free;
    FEmitter := nil;
  end;
  L := FOwner.Sub_00836314;
  if L <> nil then
  begin
    FEmitter := Sub_00514A20(FOwner.Sub_00836314);
    FEmitter.FSource.SoundLibrary := FOwner.FLibrary;
    Sub_00835DCC;
  end;
end;

procedure TXAmbientThreadItem.Sub_00836058;
begin
  if FEmitter <> nil then
    FEmitter.FSource.SoundLibrary := FOwner.FLibrary;
end;

procedure TXAmbientThreadItem.Sub_008364AC(Sender: TObject);
begin
  Sub_00835D28(FLoop);
  if FSounds.Count = 1 then
    Sub_00835F28(0);
end;

procedure TXAmbientThreadItem.Sub_008364D0(Value, Fade: Boolean; FadeTime: Single);
begin
  if Value = FPlaying then
    Exit;
  FDelay := -1;
  FFadeTime := 0;
  FFadeIn := False;
  FPlaying := Value;
  if NotTrue(FadeTime > 0) then
  begin
    FadeTime := 0;
    Fade := False;
  end;
  if Value then
  begin
    if FActiveSound = nil then
      FActiveSound := FSounds.Sub_00834E0C(0);
    if (FActiveSound <> nil) and (FActiveSound.FDelay > 0) then
      FDelay := FActiveSound.FDelay;
    FFadeIn := Fade;
    FFadeTime := FadeTime;
  end;
  if FEmitter <> nil then
    if (not FPlaying) or NotTrue(FDelay > 0) then
      FEmitter.Sub_00516B70(FPlaying, Fade, FadeTime);
  if not FPlaying then
  begin
    Sub_00835F28(Sub_00835ED0 + 1);
    if FActiveSound = nil then
      FActiveSound := FSounds.Sub_00834E0C(0);
  end;
  Sub_00835DCC;
end;

{ 0x8365B0: one ambient thread of the map save }
procedure TXAmbientThreadItem.Sub_008365B0(Stream: TStream);
var
  I: Integer;
  Sample: TOSWSoundSample;
begin
  if Stream = nil then
    Exit;
  FSounds.Sub_00835078(Stream);
  if FOwner.FLibrary <> nil then
    for I := FSounds.Count - 1 downto 0 do
    begin
      Sample := FOwner.FLibrary.Samples.Sub_00514D0C(FSounds.Sub_00834E0C(I).FSoundName);
      if Sample <> nil then
        Sample.FRequested := True;
    end;
  Stream.Read(I, 4);
  FName := ValueReader.Sub_00846A44(Stream);
  Stream.Read(FMute, 1);
  Stream.Read(FPause, 1);
  Stream.Read(FPriority, 4);
  Stream.Read(FLoop, 1);
  Stream.Read(FPlaying, 1);
  Stream.Read(FDeferredDestroying, 1);
  Stream.Read(FRangeLow, 4);
  Stream.Read(FRangeHigh, 4);
  Stream.Read(FUseRanges, 1);
  Stream.Read(FCurrentRange, 1);
  FFadeIn := True;
  FFadeTime := 2.0;
  Sub_00835F28(I);
  Sub_00835D10(FMute);
  Sub_00835D9C(FPause);
  Sub_00835DB4(FPriority);
  Sub_00835D28(FLoop);
  FPlaying := Boolean(Byte(FPlaying) xor 1);
  Sub_008364D0(Boolean(Byte(FPlaying) xor 1), False, 0);
end;

procedure TXAmbientThreadItem.Sub_0083675C(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FSounds.Sub_00835030(Node.Sub_008959F8('SoundCollection'));
  FName := Node.Sub_00896BAC('ThreadName', '');
  FMute := Node.Sub_008967B4('Mute', False);
  FPause := Node.Sub_008967B4('Pause', False);
  FPriority := Node.Sub_00896A8C('Priority', 0);
  FLoop := Node.Sub_008967B4('Loops', False);
  FPlaying := Node.Sub_008967B4('Playing', False);
  FDeferredDestroying := Node.Sub_008967B4('DeferredDestroying', False);
  FRangeLow := Node.Sub_00896B1C('RangeLow', 0);
  FRangeHigh := Node.Sub_00896B1C('RangeHigh', 0);
  FUseRanges := Node.Sub_008967B4('RangeUse', False);
  FCurrentRange := Node.Sub_00896844('RangeVolume', 0);
  FFadeIn := True;
  FFadeTime := 2.0;
  Sub_00835F28(Node.Sub_00896A8C('ActiveSoundIndex', -1));
  Sub_00835D10(FMute);
  Sub_00835D9C(FPause);
  Sub_00835DB4(FPriority);
  Sub_00835D28(FLoop);
  FPlaying := Boolean(Byte(FPlaying) xor 1);
  Sub_008364D0(Boolean(Byte(FPlaying) xor 1), False, 0);
end;

{ 0x8369EC }
procedure TXAmbientThreadItem.Sub_008369EC(Stream: TStream);
var
  I: Integer;
begin
  if Stream = nil then
    Exit;
  FSounds.Sub_00834FD4(Stream);
  I := Sub_00835ED0;
  Stream.Write(I, 4);
  ValueReader.Sub_00846A88(Stream, FName);
  Stream.Write(FMute, 1);
  Stream.Write(FPause, 1);
  Stream.Write(FPriority, 4);
  Stream.Write(FLoop, 1);
  Stream.Write(FPlaying, 1);
  Stream.Write(FDeferredDestroying, 1);
  Stream.Write(FRangeLow, 4);
  Stream.Write(FRangeHigh, 4);
  Stream.Write(FUseRanges, 1);
  Stream.Write(FCurrentRange, 1);
end;

procedure TXAmbientThreadItem.Sub_00836AC4(Value: Boolean);
begin
  if Value = FUseRanges then
    Exit;
  FUseRanges := Value;
  if Value then
    FCurrentRange := 0
  else
    FCurrentRange := $FF;
  if FEmitter <> nil then
    FEmitter.FCurrentRange := FCurrentRange;
end;

procedure TXAmbientThreadItem.Sub_00836AEC;
begin
  if (FActiveSound <> nil) and FPlaying and (FDelay > 0) then
    FDelay := 0.0001;
end;

{ ------------------------------------------------------------------ TXAmbientThreadCollection }

procedure TXAmbientThreadCollection.Sub_00836398(Value: Pointer);
begin
  debug.Sub_008CE250(False, '');
end;

constructor TXAmbientThreadCollection.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FClearing := False;
end;

destructor TXAmbientThreadCollection.Destroy;
begin
  FClearing := True;
  FItems.Sub_0089E1B4;
end;

function TXAmbientThreadCollection.Sub_008360E0(const AName: AnsiString): TXAmbientThreadItem;
var
  S: AnsiString;
begin
  S := AName;
  if S = '' then
    S := '<noname>';
  Result := TXAmbientThreadItem.Create(Self);
  Result.FName := S;
  Result.Sub_00836008;
end;

procedure TXAmbientThreadCollection.Sub_0083616C;
var
  I: Integer;
begin
  FClearing := True;
  for I := Sub_008364A4 - 1 downto 0 do
    Sub_0083619C(I);
  FClearing := False;
end;

procedure TXAmbientThreadCollection.Sub_0083619C(Index: Integer);
var
  It: TXAmbientThreadItem;
begin
  It := Sub_00836280(Index);
  if It.FDeferredDestroying and It.FPlaying then
  begin
    It.FDetached := True;
    It.FName := '@DDS';
    It.Sub_008364D0(False, True, 5.0);
    if (It.FEmitter <> nil) and (It.FEmitter.FSource <> nil) and (It.FEmitter.FSource.Sub_005151E8 <> nil) then
      It.FEmitter.FSource.Sub_005151E8.FRequested := True;
    FItems.Sub_0089DE54(Index);
  end
  else
    FItems.Sub_0089E128(Index);
end;

function TXAmbientThreadCollection.Sub_00836280(Index: Integer): TXAmbientThreadItem;
begin
  Result := TXAmbientThreadItem(FItems.Sub_0089DF30(Index));
end;

function TXAmbientThreadCollection.Sub_00836294(const AName: AnsiString): TXAmbientThreadItem;
var
  I: Integer;
begin
  for I := 0 to Sub_008364A4 - 1 do
  begin
    Result := Sub_00836280(I);
    if SameText(Result.FName, AName) then
      Exit;
  end;
  Result := nil;
end;

function TXAmbientThreadCollection.Sub_00836314: TOSWBaseSceneObject;
begin
  if FProject <> nil then
    Result := TXProject(FProject).SoundManager.GetListener
  else
    Result := nil;
end;

procedure TXAmbientThreadCollection.Sub_0083632C(Sender: TObject; DeltaTime, NewTime: Double);
var
  I: Integer;
begin
  for I := Sub_008364A4 - 1 downto 0 do
    Sub_00836280(I).Sub_008359F4(DeltaTime);
end;

procedure TXAmbientThreadCollection.Sub_00836364(Value: TXSoundLibrary);
var
  I: Integer;
begin
  if Value = FLibrary then
    Exit;
  FLibrary := Value;
  for I := Sub_008364A4 - 1 downto 0 do
    Sub_00836280(I).Sub_00836058;
end;

{ 0x8363A8: ambient threads of the map save }
procedure TXAmbientThreadCollection.Sub_008363A8(Stream: TStream);
var
  N: Integer;
begin
  if Stream = nil then
    Exit;
  Sub_0083616C;
  Stream.Read(N, 4);
  for N := N - 1 downto 0 do
    Sub_008360E0('').Sub_008365B0(Stream);
end;

procedure TXAmbientThreadCollection.Sub_008363F4(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then
    Exit;
  Sub_0083616C;
  for I := 0 to Node.Sub_008959B0 - 1 do
    Sub_008360E0('').Sub_0083675C(Node.Sub_00895D5C(I));
end;

{ 0x83643C: the count includes detached threads, which are not written (as in the game) }
procedure TXAmbientThreadCollection.Sub_0083643C(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  N := Sub_008364A4;
  Stream.Write(N, 4);
  for I := 0 to Sub_008364A4 - 1 do
    if not Sub_00836280(I).FDetached then
      Sub_00836280(I).Sub_008369EC(Stream);
end;

function TXAmbientThreadCollection.Sub_008364A4: Integer;
begin
  Result := FItems.Count;
end;

end.
