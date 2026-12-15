unit OSWSMFMOD;

interface

uses OSWSound, OSWGeometry, fmoddyn, fmodtypes;

type
  TOSWFMODSAMPLE = class(TOSWDataSampleBase) // @size $0C
  public
    FSample: Pointer; // @offset $08
    constructor Create; override; // @addr $56E0D8 @slot $00
    destructor Destroy; override; // @addr $56E114
    procedure FreeSample; // @addr $56E140
    function LoadFromFile(FileName: AnsiString): Boolean; // @addr $56E168
  end;

  TOSWSMFMOD = class(TOSWSoundManager) // @size $88
  public
    FActivated: Boolean; // @offset $84
    FEAXCapable: Boolean; // @offset $85
    constructor Create; override; // @addr $56D8A4 @slot $40
    destructor Destroy; override; // @addr $56D8E8
    function DoActivate: Boolean; override; // @addr $56D910 @slot $00
    procedure DoDeactivate; override; // @addr $56D9A4 @slot $04
    procedure NotifyMasterVolumeChange; override; // @addr $56D9CC @slot $18
    procedure Notify3DFactorsChanged; override; // @addr $56DA00 @slot $1C
    procedure NotifyEnvironmentChanged; override; // @addr $56DA34 @slot $20
    procedure UpdateSource(Emitter: TOSWBSoundEmitter); override; // @addr $56DEC4 @slot $24
    procedure ChangeSource(Emitter: TOSWBSoundEmitter); override; // @addr $56DE60 @slot $28
    procedure PrepareSource(Emitter: TOSWBSoundEmitter); override; // @addr $56DDDC @slot $2C
    procedure ReleaseSource(Emitter: TOSWBSoundEmitter); override; // @addr $56DE3C @slot $30
    procedure SetSourcePosition(Emitter: TOSWBSoundEmitter; Offset: Integer); override; // @addr $56E0C8 @slot $34
    function GetSourcePosition(Emitter: TOSWBSoundEmitter): Integer; override; // @addr $56E080 @slot $38
    function GetSourceLength(Emitter: TOSWBSoundEmitter): Integer; override; // @addr $56E090 @slot $3C
    function IsValidSample(Data: TOSWDataSampleBase): Boolean; override; // @addr $56DDC8 @slot $44
    procedure InitializeSample(Sample: TOSWSoundSample); override; // @addr $56DD70 @slot $48
    procedure UpdateSources; override; // @addr $56DCC0 @slot $4C
    function CPUUsagePercent: Single; override; // @addr $56DD54 @slot $54
    function GetDefaultFrequency(Source: TOSWBaseSoundSource): Integer; // @unbound
    function EAXSupported: Boolean; override; // @addr $56DD68 @slot $58
  published
    property MaxChannels: Integer read FMaxChannels write SetMaxChannels default 32;
  end;

function IsFMODExists: Boolean; // @addr $56D870
procedure VectorToFMODVector(const Value: TVector; var Converted: TFSoundVector); // @addr $56D890

implementation

uses SysUtils, OSWFileStream, OSWScene, OSWSoundFileObjects, fmodpresets;

const
  FMODEAXCapabilities = $12;
  FMODFreeChannel = -1;
  FMODAllChannels = -3;
  FMODLoopOnce = 1;
  FMODLoopContinuously = 2;
  FMODLoadFromMemory = $8000;
  FMODHardware3D = $1000;
  FMODIgnore3D = $2000;

{ @routine $56D870 IsFMODExists }
function IsFMODExists: Boolean;
begin
  Result := FastFileExists({$IFDEF LINUX}'libfmod.so'{$ELSE}'fmod.dll'{$ENDIF});
end;
{ @end $56D870 }

{ @routine $56D890 VectorToFMODVector }
procedure VectorToFMODVector(const Value: TVector; var Converted: TFSoundVector);
begin
  Converted.x := Value[0];
  Converted.y := Value[1];
  Converted.z := -Value[2];
end;
{ @end $56D890 }

{ @routine $56D8A4 TOSWSMFMOD_Create }
constructor TOSWSMFMOD.Create;
begin
  inherited Create;
  SetMaxChannels(32);
end;
{ @end $56D8A4 }

{ @routine $56D8E8 TOSWSMFMOD_Destroy }
destructor TOSWSMFMOD.Destroy;
begin
  inherited Destroy;
end;
{ @end $56D8E8 }

{ @routine $56D910 TOSWSMFMOD_DoActivate }
function TOSWSMFMOD.DoActivate: Boolean;
var
  DriverCapabilities: Cardinal;
begin
  Result := False;
  if not FMOD_Load(nil) or
    not FSOUND_SetOutput(FSOUND_OUTPUT_DSOUND) or
    not FSOUND_SetDriver(0) then Exit;
  DriverCapabilities := 0;
  if FSOUND_GetDriverCaps(0, DriverCapabilities) then
    FEAXCapable := (DriverCapabilities and FMODEAXCapabilities) > 0;
  if not FSOUND_Init(FOutputFrequency, FMaxChannels, 0) then
  begin
  end;
  FActivated := True;
  NotifyMasterVolumeChange;
  Notify3DFactorsChanged;
  if FEnvironment <> seDefault then NotifyEnvironmentChanged;
  Result := True;
end;
{ @end $56D910 }

{ @routine $56D9A4 TOSWSMFMOD_DoDeactivate }
procedure TOSWSMFMOD.DoDeactivate;
begin
  FSOUND_StopSound(FMODAllChannels);
  FSOUND_Close;
  FMOD_Unload;
  FEAXCapable := False;
end;
{ @end $56D9A4 }

{ @routine $56D9CC TOSWSMFMOD_NotifyMasterVolumeChange }
procedure TOSWSMFMOD.NotifyMasterVolumeChange;
begin
  if FActivated then FSOUND_SetSFXMasterVolume(OSWGeometry.Round(FMasterVolume * 255));
end;
{ @end $56D9CC }

{ @routine $56DA00 TOSWSMFMOD_Notify3DFactorsChanged }
procedure TOSWSMFMOD.Notify3DFactorsChanged;
begin
  if FActivated then
  begin
    FSOUND_3D_SetDistanceFactor(FDistanceFactor);
    FSOUND_3D_SetRolloffFactor(FRollOffFactor);
    FSOUND_3D_SetDopplerFactor(FDopplerFactor);
  end;
end;
{ @end $56DA00 }

{ @routine $56DA34 TOSWSMFMOD_NotifyEnvironmentChanged }
procedure TOSWSMFMOD.NotifyEnvironmentChanged;
begin
  if FActivated and EAXSupported then
    case FEnvironment of
      seDefault: FSOUND_Reverb_SetProperties(FSOUND_PRESET_GENERIC);
      sePaddedCell: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PADDEDCELL);
      seRoom: FSOUND_Reverb_SetProperties(FSOUND_PRESET_ROOM);
      seBathroom: FSOUND_Reverb_SetProperties(FSOUND_PRESET_BATHROOM);
      seLivingRoom: FSOUND_Reverb_SetProperties(FSOUND_PRESET_LIVINGROOM);
      seStoneroom: FSOUND_Reverb_SetProperties(FSOUND_PRESET_STONEROOM);
      seAuditorium: FSOUND_Reverb_SetProperties(FSOUND_PRESET_AUDITORIUM);
      seConcertHall: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CONCERTHALL);
      seCave: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CAVE);
      seArena: FSOUND_Reverb_SetProperties(FSOUND_PRESET_ARENA);
      seHangar: FSOUND_Reverb_SetProperties(FSOUND_PRESET_HANGAR);
      seCarpetedHallway: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CARPETTEDHALLWAY);
      seHallway: FSOUND_Reverb_SetProperties(FSOUND_PRESET_HALLWAY);
      seStoneCorridor: FSOUND_Reverb_SetProperties(FSOUND_PRESET_STONECORRIDOR);
      seAlley: FSOUND_Reverb_SetProperties(FSOUND_PRESET_ALLEY);
      seForest: FSOUND_Reverb_SetProperties(FSOUND_PRESET_FOREST);
      seCity: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CITY);
      seMountains: FSOUND_Reverb_SetProperties(FSOUND_PRESET_MOUNTAINS);
      seQuarry: FSOUND_Reverb_SetProperties(FSOUND_PRESET_QUARRY);
      sePlain: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PLAIN);
      seParkingLot: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PARKINGLOT);
      seSewerPipe: FSOUND_Reverb_SetProperties(FSOUND_PRESET_SEWERPIPE);
      seUnderWater: FSOUND_Reverb_SetProperties(FSOUND_PRESET_UNDERWATER);
      seDrugged: FSOUND_Reverb_SetProperties(FSOUND_PRESET_DRUGGED);
      seDizzy: FSOUND_Reverb_SetProperties(FSOUND_PRESET_DIZZY);
      sePsychotic: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PSYCHOTIC);
    end;
end;
{ @end $56DA34 }

{ @routine $56DCC0 TOSWSMFMOD_UpdateSources }
procedure TOSWSMFMOD.UpdateSources;
var
  Position, Velocity, Direction, Up: TVector;
  FMODPosition, FMODVelocity, FMODDirection, FMODUp: TFSoundVector;
begin
  ListenerCoordinates(Position, Velocity, Direction, Up);
  VectorToFMODVector(Position, FMODPosition);
  VectorToFMODVector(Velocity, FMODVelocity);
  VectorToFMODVector(Direction, FMODDirection);
  VectorToFMODVector(Up, FMODUp);
  FSOUND_3D_Listener_SetAttributes(@FMODPosition, @FMODVelocity,
    FMODDirection.x, FMODDirection.y, FMODDirection.z, FMODUp.x, FMODUp.y, FMODUp.z);
  inherited UpdateSources;
  FSOUND_Update;
end;
{ @end $56DCC0 }

{ @routine $56DD54 TOSWSMFMOD_CPUUsagePercent }
function TOSWSMFMOD.CPUUsagePercent: Single;
begin
  Result := FSOUND_GetCPUUsage;
end;
{ @end $56DD54 }

{ @routine $56DD68 TOSWSMFMOD_EAXSupported }
function TOSWSMFMOD.EAXSupported: Boolean;
begin
  Result := FEAXCapable;
end;
{ @end $56DD68 }

function TOSWSMFMOD.GetDefaultFrequency(Source: TOSWBaseSoundSource): Integer;
var
  Sample: TOSWSoundSample;
  Data: TOSWFMODSAMPLE;
  Frequency, Volume, Pan, Priority: Integer;
begin
  Result := -1;
  Sample := Source.Sample;
  if Assigned(Sample) then
  begin
    if Sample.FDataSample is TOSWFMODSAMPLE then Data := TOSWFMODSAMPLE(Sample.FDataSample)
    else Data := nil;
    if Assigned(Data) then
    begin
      FSOUND_Sample_GetDefaults(Data.FSample, Frequency, Volume, Pan, Priority);
      Result := Frequency;
    end;
  end;
end;

{ @routine $56DD70 TOSWSMFMOD_InitializeSample }
procedure TOSWSMFMOD.InitializeSample(Sample: TOSWSoundSample);
var
  Data: TOSWFMODSAMPLE;
begin
  if Assigned(Sample) then
  begin
    if (Sample.FDataSample is TOSWFMODSAMPLE) then
      Data := TOSWFMODSAMPLE(Sample.FDataSample)
    else
    begin
      Sample.SetDataSample(nil);
      Data := TOSWFMODSAMPLE.Create;
      if not Data.LoadFromFile(Sample.FPath) then
      begin
        Data.Free;
        Exit;
      end;
      Sample.SetDataSample(Data);
    end;
  end;
end;
{ @end $56DD70 }

{ @routine $56DDC8 TOSWSMFMOD_IsValidSample }
function TOSWSMFMOD.IsValidSample(Data: TOSWDataSampleBase): Boolean;
begin
  Result := Data is TOSWFMODSAMPLE;
end;
{ @end $56DDC8 }

{ @routine $56DDDC TOSWSMFMOD_PrepareSource }
procedure TOSWSMFMOD.PrepareSource(Emitter: TOSWBSoundEmitter);
var
  Sample: TOSWSoundSample;
  Channel: Integer;
begin
  Sample := Emitter.FSource.Sample;
  if (Sample <> nil) and (Sample.FDataSample is TOSWFMODSAMPLE) then
  begin
    ReleaseSource(Emitter);
    Channel := FSOUND_PlaySound(FMODFreeChannel, TOSWFMODSAMPLE(Sample.FDataSample).FSample);
    FSOUND_SetVolume(Channel, 0);
    OnPrepareSource(Emitter, Channel);
  end;
end;
{ @end $56DDDC }

{ @routine $56DE3C TOSWSMFMOD_ReleaseSource }
procedure TOSWSMFMOD.ReleaseSource(Emitter: TOSWBSoundEmitter);
begin
  if Emitter.FChannel <> 0 then
  begin
    FSOUND_StopSound(Emitter.FChannel);
    OnReleaseSource(Emitter);
  end;
end;
{ @end $56DE3C }

{ @routine $56DE60 TOSWSMFMOD_ChangeSource }
procedure TOSWSMFMOD.ChangeSource(Emitter: TOSWBSoundEmitter);
begin
  FSOUND_SetPaused(Emitter.FChannel, True);
  if Emitter.FSource.FLoops > 1 then
    FSOUND_SetLoopMode(Emitter.FChannel, FMODLoopContinuously)
  else
    FSOUND_SetLoopMode(Emitter.FChannel, FMODLoopOnce);
  if Emitter.FSource.FFrequency > 0 then
    FSOUND_SetFrequency(Emitter.FChannel, Emitter.FSource.FFrequency);
  FSOUND_SetPaused(Emitter.FChannel, False);
end;
{ @end $56DE60 }

{ @routine $56DEC4 TOSWSMFMOD_UpdateSource }
procedure TOSWSMFMOD.UpdateSource(Emitter: TOSWBSoundEmitter);
var
  Distance: Single;
  Volume: Integer;
  Position, Velocity, Difference: TVector;
  FMODPosition, FMODVelocity: TFSoundVector;
begin
  if FSOUND_IsPlaying(Emitter.FChannel) then
  begin
    if Emitter.OwnerBaseSceneObject <> nil then
    begin
      Difference := VectorSubtract(Emitter.OwnerBaseSceneObject.GetAbsolutePosition,
        FListenerHandle.GetAbsolutePosition);
      Difference[1] := Difference[1] * FHeightFactor;
      Distance := VectorLength(Difference);
      if Distance > EPSILON then
      begin
        ScaleVector(Difference, 1 / Distance);
        Position[0] := FListenerHandle.GetAbsolutePosition[0] +
          Difference[0] * Distance * FScaleFactor;
        Position[1] := FListenerHandle.GetAbsolutePosition[1] +
          Difference[1] * Distance * FScaleFactor;
        Position[2] := FListenerHandle.GetAbsolutePosition[2] +
          Difference[2] * Distance * FScaleFactor;
      end
      else
        Position := Emitter.OwnerBaseSceneObject.GetAbsolutePosition;
      Velocity := NullHmgVector;
    end
    else
    begin
      Position := NullHmgPoint;
      Velocity := NullHmgVector;
    end;
    VectorToFMODVector(Position, FMODPosition);
    VectorToFMODVector(Velocity, FMODVelocity);
    Emitter.UpdateVolume(FListenerHandle.GetAbsolutePosition, Volume);
    FSOUND_3D_SetAttributes(Emitter.FChannel, @FMODPosition, @FMODVelocity);
    FSOUND_SetVolume(Emitter.FChannel, Volume);
  end
  else
    DoShutDownSource(Emitter);
end;
{ @end $56DEC4 }

{ @routine $56E080 TOSWSMFMOD_GetSourcePosition }
function TOSWSMFMOD.GetSourcePosition(Emitter: TOSWBSoundEmitter): Integer;
begin
  Result := FSOUND_GetCurrentPosition(Emitter.FChannel);
end;
{ @end $56E080 }

{ @routine $56E090 TOSWSMFMOD_GetSourceLength }
function TOSWSMFMOD.GetSourceLength(Emitter: TOSWBSoundEmitter): Integer;
var
  Sample: TOSWSoundSample;
begin
  Sample := Emitter.FSource.Sample;
  if (Sample <> nil) and (Sample.FDataSample is TOSWFMODSAMPLE) then
    Result := FSOUND_Sample_GetLength(TOSWFMODSAMPLE(Sample.FDataSample).FSample)
  else
    Result := 0;
end;
{ @end $56E090 }

{ @routine $56E0C8 TOSWSMFMOD_SetSourcePosition }
procedure TOSWSMFMOD.SetSourcePosition(Emitter: TOSWBSoundEmitter; Offset: Integer);
begin
  FSOUND_SetCurrentPosition(Emitter.FChannel, Offset);
end;
{ @end $56E0C8 }

{ @routine $56E0D8 TOSWFMODSAMPLE_Create }
constructor TOSWFMODSAMPLE.Create;
begin
  inherited Create;
  FSample := nil;
end;
{ @end $56E0D8 }

{ @routine $56E114 TOSWFMODSAMPLE_Destroy }
destructor TOSWFMODSAMPLE.Destroy;
begin
  FreeSample;
  inherited Destroy;
end;
{ @end $56E114 }

{ @routine $56E140 TOSWFMODSAMPLE_FreeSample }
procedure TOSWFMODSAMPLE.FreeSample;
begin
  if (FSample <> nil) and FMOD_IsLoaded then FSOUND_Sample_Free(FSample);
  FSample := nil;
end;
{ @end $56E140 }

{ @routine $56E168 TOSWFMODSAMPLE_LoadFromFile }
function TOSWFMODSAMPLE.LoadFromFile(FileName: AnsiString): Boolean;
type
  TSoundDecoderClass = class of TOSWSoundFile;
var
  FileClass: TSoundDecoderClass;
  SoundFile: TOSWSoundFile;
begin
  Result := False;
  FreeSample;
  FileClass := TSoundDecoderClass(GetOSWSoundFileFormats.FindExt(ExtractFileExt(FileName)));
  if FileClass <> nil then
  begin
    SoundFile := FileClass.Create(nil);
    SoundFile.LoadFromFile(FileName);
    if SoundFile.WAVDataSize <> 0 then
    begin
      Sampling.Assign(SoundFile.Sampling);
      if SoundFile.Sampling.NbChannels > 1 then
        FSample := FSOUND_Sample_Load(FMODFreeChannel, PChar(SoundFile.WAVData),
          FMODLoadFromMemory or FMODIgnore3D or FMODLoopOnce, 0, SoundFile.WAVDataSize)
      else
        FSample := FSOUND_Sample_Load(FMODFreeChannel, PChar(SoundFile.WAVData),
          FMODLoadFromMemory or FMODHardware3D or FMODLoopOnce, 0, SoundFile.WAVDataSize);
    end;
    Result := FSample <> nil;
    SoundFile.Free;
  end;
end;
{ @end $56E168 }

// @unit-initialization $56E2A4
// @unit-finalization $56E274
initialization
end.
