unit OSWSMFMOD;
{$I oc3.inc}

{ Native unit OSWSMFMOD: the FMOD 3 sound manager of the OSW fork (TOSWSMFMOD, VMT 0x56D7FC, instance size $88) and
  its data sample (TOSWFMODSAMPLE, VMT 0x56D794, instance size $C). Written from the disassembly of
  decomp/game-g/cossacks.exe and this repository's decomp/ recovery; FMOD entry points from port/compat/FModDyn
  (pointer cells resolved with .local/port/data_owners.md). The overrides carry the names of the TOSWSoundManager
  slots they replace (Sub_<VA of the base implementation>), see OSWSMFMOD.needs.json. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, FModDyn, OSWScene, OSWSound;

type
  { TOSWFMODSAMPLE (VMT 0x56D794): an FMOD sample handle for a sound sample's data }
  TOSWFMODSAMPLE = class(TOSWDataSampleBase)
  public
    FSample: PFSoundSample;                      { 08 not streamed }
    constructor Create; override;                                          { 0x56E0D8 (slot 0) }
    destructor Destroy; override;                                          { 0x56E114 }
    procedure Sub_0056E140;                                                { free the FMOD sample }
    function Sub_0056E168(const FileName: AnsiString): Boolean;           { load the sample }
  end;

  { TOSWSMFMOD (VMT 0x56D7FC) }
  TOSWSMFMOD = class(TOSWSoundManager)
  public
    FActivated: Boolean;                         { 84 }
    FEAXCapable: Boolean;                        { 85 }
    constructor Create; override;                                          { 0x56D8A4 (slot $40) }
    destructor Destroy; override;                                          { 0x56D8E8 }
    function Sub_005158B0: Boolean; override;                              { 0x56D910 slot $00 DoActivate }
    procedure Sub_005158B4; override;                                      { 0x56D9A4 slot $04 DoDeActivate }
    procedure Sub_00516030; override;                                      { 0x56D9CC slot $18 master volume }
    procedure Sub_00516034; override;                                      { 0x56DA00 slot $1C 3D factors }
    procedure Sub_00516038; override;                                      { 0x56DA34 slot $20 environment }
    procedure Sub_00516040(Emitter: TOSWBSoundEmitter); override;          { 0x56DEC4 slot $24 update source }
    procedure Sub_00516590(Emitter: TOSWBSoundEmitter); override;          { 0x56DE60 slot $28 start playing }
    procedure Sub_00516594(Emitter: TOSWBSoundEmitter); override;          { 0x56DDDC slot $2C play }
    procedure Sub_0051659C(Emitter: TOSWBSoundEmitter); override;          { 0x56DE3C slot $30 kill }
    procedure Sub_005161C8(Emitter: TOSWBSoundEmitter; Position: Cardinal); override; { 0x56E0C8 slot $34 }
    function Sub_005161C0(Emitter: TOSWBSoundEmitter): Cardinal; override; { 0x56E080 slot $38 position }
    function Sub_005161C4(Emitter: TOSWBSoundEmitter): Cardinal; override; { 0x56E090 slot $3C length }
    function Sub_005161CC(DataSample: TObject): Boolean; override;         { 0x56DDC8 slot $44 }
    procedure Sub_005165A4(Sample: TOSWSoundSample); override;             { 0x56DD70 slot $48 prepare sample }
    procedure Sub_005165A8; override;                                      { 0x56DCC0 slot $4C update sources }
    function Sub_00516798: Single; override;                               { 0x56DD54 slot $54 CPU usage }
    function Sub_005167A8: Boolean; override;                              { 0x56DD68 slot $58 EAX supported }
  end;

function Sub_0056D870: Boolean;                                            { fmod.dll present }
procedure Sub_0056D890(const V: TVector; var R: TFSoundVector);            { OSW to FMOD coordinates }

implementation

uses
  OSWFileStream, OSWGeometry, OSWSoundFileObjects;

{ 0x56D870 }
function Sub_0056D870: Boolean;
begin
  Result := OSWFileStream.Sub_004A1708('fmod.dll');
end;

{ 0x56D890 }
procedure Sub_0056D890(const V: TVector; var R: TFSoundVector);
begin
  R.x := V[0];
  R.y := V[1];
  R.z := -V[2];
end;

{ ---------------------------------------------------------------- TOSWSMFMOD }

{ 0x56D8A4 }
constructor TOSWSMFMOD.Create;
begin
  inherited Create;
  Sub_00515D00(32);
end;

{ 0x56D8E8 }
destructor TOSWSMFMOD.Destroy;
begin
  inherited Destroy;
end;

{ 0x56D910 }
function TOSWSMFMOD.Sub_005158B0: Boolean;
var
  Caps: Cardinal;
begin
  Result := False;
  if FMOD_Load(nil) then
    if FSOUND_SetOutput(TFSoundOutputTypes(2)) then
      if FSOUND_SetDriver(0) then
      begin
        Caps := 0;
        if FSOUND_GetDriverCaps(0, Caps) then
          FEAXCapable := (Caps and $12) <> 0;
        FSOUND_Init(FOutputFrequency, FMaxChannels, 0);
        FActivated := True;
        Sub_00516030;
        Sub_00516034;
        if Ord(FSoundEnvironment) <> 0 then
          Sub_00516038;
        Result := True;
      end;
end;

{ 0x56D9A4 }
procedure TOSWSMFMOD.Sub_005158B4;
begin
  FSOUND_StopSound(-3);
  FSOUND_Close;
  FMOD_Unload;
  FEAXCapable := False;
end;

{ 0x56D9CC }
procedure TOSWSMFMOD.Sub_00516030;
begin
  if FActivated then
    FSOUND_SetSFXMasterVolume(OSWGeometry.Sub_004A6A5C(FMasterVolume * 255));
end;

{ 0x56DA00 }
procedure TOSWSMFMOD.Sub_00516034;
begin
  if FActivated then
  begin
    FSOUND_3D_SetDistanceFactor(FDistanceFactor);
    FSOUND_3D_SetRolloffFactor(FRollOffFactor);
    FSOUND_3D_SetDopplerFactor(FDopplerFactor);
  end;
end;

{ 0x56DA34: environment index k uses the FMOD preset whose Environment is k (FSOUND_PRESET_OFF is not used) }
procedure TOSWSMFMOD.Sub_00516038;
begin
  if FActivated and Sub_005167A8 then
    case Ord(FSoundEnvironment) of
      0: FSOUND_Reverb_SetProperties(FSOUND_PRESET_GENERIC);
      1: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PADDEDCELL);
      2: FSOUND_Reverb_SetProperties(FSOUND_PRESET_ROOM);
      3: FSOUND_Reverb_SetProperties(FSOUND_PRESET_BATHROOM);
      4: FSOUND_Reverb_SetProperties(FSOUND_PRESET_LIVINGROOM);
      5: FSOUND_Reverb_SetProperties(FSOUND_PRESET_STONEROOM);
      6: FSOUND_Reverb_SetProperties(FSOUND_PRESET_AUDITORIUM);
      7: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CONCERTHALL);
      8: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CAVE);
      9: FSOUND_Reverb_SetProperties(FSOUND_PRESET_ARENA);
      10: FSOUND_Reverb_SetProperties(FSOUND_PRESET_HANGAR);
      11: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CARPETTEDHALLWAY);
      12: FSOUND_Reverb_SetProperties(FSOUND_PRESET_HALLWAY);
      13: FSOUND_Reverb_SetProperties(FSOUND_PRESET_STONECORRIDOR);
      14: FSOUND_Reverb_SetProperties(FSOUND_PRESET_ALLEY);
      15: FSOUND_Reverb_SetProperties(FSOUND_PRESET_FOREST);
      16: FSOUND_Reverb_SetProperties(FSOUND_PRESET_CITY);
      17: FSOUND_Reverb_SetProperties(FSOUND_PRESET_MOUNTAINS);
      18: FSOUND_Reverb_SetProperties(FSOUND_PRESET_QUARRY);
      19: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PLAIN);
      20: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PARKINGLOT);
      21: FSOUND_Reverb_SetProperties(FSOUND_PRESET_SEWERPIPE);
      22: FSOUND_Reverb_SetProperties(FSOUND_PRESET_UNDERWATER);
      23: FSOUND_Reverb_SetProperties(FSOUND_PRESET_DRUGGED);
      24: FSOUND_Reverb_SetProperties(FSOUND_PRESET_DIZZY);
      25: FSOUND_Reverb_SetProperties(FSOUND_PRESET_PSYCHOTIC);
    end;
end;

{ 0x56DEC4: position (scaled toward the listener) and volume of a playing emitter; a stopped one is released.
  The W of the scaled position is not written by the game and is not used. }
procedure TOSWSMFMOD.Sub_00516040(Emitter: TOSWBSoundEmitter);
var
  Pos, Vel, Dir, LP, OP: TVector;
  Len: Single;
  R1, R2: TFSoundVector;
  Volume: Integer;
begin
  if FSOUND_IsPlaying(Emitter.FChannel) then
  begin
    if Emitter.Sub_004CC5C8 <> nil then
    begin
      LP := FListener.Sub_004CA428;
      OP := Emitter.Sub_004CC5C8.Sub_004CA428;
      OSWGeometry.Sub_004A257C(OP, LP, Dir);
      Dir[1] := Dir[1] * FVerticalScale;
      Len := OSWGeometry.Sub_004A3224(Dir);
      if Len > OSWGeometry.EPSILON then
      begin
        OSWGeometry.Sub_004A35F4(Dir, 1.0 / Len);
        LP := FListener.Sub_004CA428;
        Pos[0] := LP[0] + Dir[0] * Len * FPositionScale;
        LP := FListener.Sub_004CA428;
        Pos[1] := LP[1] + Dir[1] * Len * FPositionScale;
        LP := FListener.Sub_004CA428;
        Pos[2] := LP[2] + Dir[2] * Len * FPositionScale;
      end
      else
        Pos := Emitter.Sub_004CC5C8.Sub_004CA428;
      Vel := OSWGeometry.NullHmgVector;
    end
    else
    begin
      Pos := OSWGeometry.NullHmgPoint;
      Vel := OSWGeometry.NullHmgVector;
    end;
    Sub_0056D890(Pos, R1);
    Sub_0056D890(Vel, R2);
    LP := FListener.Sub_004CA428;
    Emitter.Sub_00516D1C(LP, Volume);
    FSOUND_3D_SetAttributes(Emitter.FChannel, @R1, @R2);
    FSOUND_SetVolume(Emitter.FChannel, Volume);
  end
  else
    Sub_00515C48(Emitter);
end;

{ 0x56DE60 }
procedure TOSWSMFMOD.Sub_00516590(Emitter: TOSWBSoundEmitter);
begin
  FSOUND_SetPaused(Emitter.FChannel, True);
  if Emitter.FSource.FNbLoops > 1 then
    FSOUND_SetLoopMode(Emitter.FChannel, 2)
  else
    FSOUND_SetLoopMode(Emitter.FChannel, 1);
  if Emitter.FSource.FFrequency > 0 then
    FSOUND_SetFrequency(Emitter.FChannel, Emitter.FSource.FFrequency);
  FSOUND_SetPaused(Emitter.FChannel, False);
end;

{ 0x56DDDC }
procedure TOSWSMFMOD.Sub_00516594(Emitter: TOSWBSoundEmitter);
var
  Sample: TOSWSoundSample;
  Channel: Integer;
begin
  Sample := Emitter.FSource.Sub_005151E8;
  if Sample = nil then Exit;
  if not (Sample.FDataSample is TOSWFMODSAMPLE) then Exit;
  Sub_0051659C(Emitter);
  Channel := FSOUND_PlaySound(-1, TOSWFMODSAMPLE(Sample.FDataSample).FSample);
  FSOUND_SetVolume(Channel, 0);
  Sub_00515C80(Emitter, Channel);
end;

{ 0x56DE3C }
procedure TOSWSMFMOD.Sub_0051659C(Emitter: TOSWBSoundEmitter);
begin
  if Emitter.FChannel = 0 then Exit;
  FSOUND_StopSound(Emitter.FChannel);
  Sub_00515C98(Emitter);
end;

{ 0x56E0C8 }
procedure TOSWSMFMOD.Sub_005161C8(Emitter: TOSWBSoundEmitter; Position: Cardinal);
begin
  FSOUND_SetCurrentPosition(Emitter.FChannel, Position);
end;

{ 0x56E080 }
function TOSWSMFMOD.Sub_005161C0(Emitter: TOSWBSoundEmitter): Cardinal;
begin
  Result := FSOUND_GetCurrentPosition(Emitter.FChannel);
end;

{ 0x56E090 }
function TOSWSMFMOD.Sub_005161C4(Emitter: TOSWBSoundEmitter): Cardinal;
var
  Sample: TOSWSoundSample;
begin
  Sample := Emitter.FSource.Sub_005151E8;
  if (Sample <> nil) and (Sample.FDataSample is TOSWFMODSAMPLE) then
    Result := FSOUND_Sample_GetLength(TOSWFMODSAMPLE(Sample.FDataSample).FSample)
  else
    Result := 0;
end;

{ 0x56DDC8 }
function TOSWSMFMOD.Sub_005161CC(DataSample: TObject): Boolean;
begin
  Result := DataSample is TOSWFMODSAMPLE;
end;

{ 0x56DD70 }
procedure TOSWSMFMOD.Sub_005165A4(Sample: TOSWSoundSample);
var
  S: TOSWFMODSAMPLE;
begin
  if Sample <> nil then
    if not (Sample.FDataSample is TOSWFMODSAMPLE) then
    begin
      Sample.dep_00514C80(nil);
      S := TOSWFMODSAMPLE.Create;
      if not S.Sub_0056E168(Sample.FPath) then
      begin
        S.Free;
        Exit;
      end;
      Sample.dep_00514C80(S);
    end;
end;

{ 0x56DCC0 }
procedure TOSWSMFMOD.Sub_005165A8;
var
  Position, Velocity, Direction, Up: TVector;
  P, V, D, U: TFSoundVector;
begin
  Sub_00515E98(Position, Velocity, Direction, Up);
  Sub_0056D890(Position, P);
  Sub_0056D890(Velocity, V);
  Sub_0056D890(Direction, D);
  Sub_0056D890(Up, U);
  FSOUND_3D_Listener_SetAttributes(@P, @V, D.x, D.y, D.z, U.x, U.y, U.z);
  inherited Sub_005165A8;
  FSOUND_Update;
end;

{ 0x56DD54 }
function TOSWSMFMOD.Sub_00516798: Single;
begin
  Result := FSOUND_GetCPUUsage;
end;

{ 0x56DD68 }
function TOSWSMFMOD.Sub_005167A8: Boolean;
begin
  Result := FEAXCapable;
end;

{ ---------------------------------------------------------------- TOSWFMODSAMPLE }

{ 0x56E0D8 }
constructor TOSWFMODSAMPLE.Create;
begin
  inherited Create;
  FSample := nil;
end;

{ 0x56E114 }
destructor TOSWFMODSAMPLE.Destroy;
begin
  Sub_0056E140;
  inherited Destroy;
end;

{ 0x56E140 }
procedure TOSWFMODSAMPLE.Sub_0056E140;
begin
  if (FSample <> nil) and FMOD_Loaded then
    FSOUND_Sample_Free(FSample);
  FSample := nil;
end;

{ 0x56E168 }
function TOSWFMODSAMPLE.Sub_0056E168(const FileName: AnsiString): Boolean;
var
  FileClass: TOSWSoundFileClass;
  SoundFile: TOSWSoundFile;
begin
  Result := False;
  Sub_0056E140;
  FileClass := OSWSoundFileObjects.Sub_00512F84.Sub_005137FC(ExtractFileExt(FileName));
  if FileClass <> nil then
  begin
    SoundFile := FileClass.Create(nil);
    SoundFile.LoadFromFile(FileName);
    if SoundFile.WAVDataSize <> 0 then
    begin
      FSampling.Assign(SoundFile.FSampling);
      if SoundFile.FSampling.FNbChannels > 1 then
        FSample := FSOUND_Sample_Load(-1, PChar(SoundFile.WAVData), $A001, 0, SoundFile.WAVDataSize)
      else
        FSample := FSOUND_Sample_Load(-1, PChar(SoundFile.WAVData), $9001, 0, SoundFile.WAVDataSize);
    end;
    Result := FSample <> nil;
    SoundFile.Free;
  end;
end;

{ 0x56E274 / 0x56E2A4: only the unit init counter }

end.
