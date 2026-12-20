unit OSWSMOpenAL;
{$I oc3.inc}

{ Native unit OSWSMOpenAL: the OpenAL 1.1 sound manager of the OSW fork (TOSWSMOpenAL, VMT 0x570B70, instance size
  $8C), its data sample (TOSWOpenALSample, VMT 0x570B04, size $10) and the streamed Ogg Vorbis file
  (TOSWOGGVorbisFile, VMT 0x570A34, size $338). Written from the disassembly of decomp/game-g/cossacks.exe and this
  repository's decomp/ recovery; OpenAL and Ogg Vorbis entry points from port/compat/OpenAL and port/compat/OggVorbis
  (pointer cells resolved with .local/port/data_owners.md). The manager overrides carry the names of the
  TOSWSoundManager slots they replace (Sub_<VA of the base implementation>), like OSWSMFMOD.
  Quirk kept: the OpenAL/Ogg error checks create an Exception object and never raise it. }

interface

uses
  Classes, SysUtils, ctypes, OSWVectorTypes, OpenAL, OggVorbis, OSWApplicationFileIO, OSWSoundFileObjects, OSWScene,
  OSWSound;

type
  { TOSWOGGVorbisFile (VMT 0x570A34): an Ogg Vorbis file decoded with vorbisfile.dll, whole or streamed in two
    OpenAL buffers of $8000 bytes }
  TOSWOGGVorbisFile = class(TOSWSoundFile)
  private
    FStream: TStream;                            { 10 }
    FFormat: Integer;                            { 14 AL format }
    FDataOffset: Integer;                        { 18 }
    FPCMSize: Integer;                           { 1C }
    FPCMData: Pointer;                           { 20 }
    FVorbisFile: OggVorbis_File;                 { 28 }
    FInfo: vorbis_info;                          { 2F8 }
    FComments: vorbis_comment;                   { 318 }
    FStreaming: Boolean;                         { 328 }
    FField0431: Boolean;                         { 329 file stream in memory }
    FField0573: Boolean;                         { 32A stream owned }
    FBuffers: array[0..1] of Cardinal;           { 32C }
    FLooping: Boolean;                           { 334 }
    FFinished: Boolean;                          { 335 }
  public
    constructor Create(AOwner: TPersistent); override;                      { 0x571DAC }
    destructor Destroy; override;                                           { 0x571DE8 }
    class function Capabilities: TDataFileCapabilities; override;           { 0x571E64 }
    function CreateCopy(AOwner: TPersistent): TDataFile; override;          { 0x571E14 }
    procedure LoadFromFile(const FileName: String); override;              { 0x571E70 }
    procedure SaveToFile(const FileName: String); override;                { 0x571F34 }
    procedure LoadFromStream(Stream: TStream); override;                    { 0x571F38 }
    function WAVData: Pointer; override;                                    { 0x571F58 }
    function WAVDataSize: Integer; override;                                { 0x571F80 }
    function PCMData: Pointer; override;                                    { 0x571FAC }
    function LengthInBytes: Integer; override;                              { 0x571FB0 }
    function Sub_00571FC4(const FileName: AnsiString): Boolean;             { open a file }
    function Sub_0057208C(Stream: TStream): Boolean;                        { open a stream }
    function Sub_00572184(Buffer: Cardinal): Boolean;                       { decode all }
    procedure Sub_005721CC;                                                 { close }
    procedure Sub_0057222C;                                                 { create the stream buffers }
    procedure Sub_00572250;                                                 { delete the stream buffers }
    procedure Sub_00572288(Source: Cardinal);                               { release a source }
    procedure Sub_005722C0(Source: Cardinal);                               { unqueue all buffers }
    function Sub_0057230C(Buffer: Cardinal): Boolean;                       { decode into a buffer }
    function Sub_005723AC(Source: Cardinal): Boolean;                       { refill processed buffers }
    function Sub_00572480(Source: Cardinal): Boolean;                       { start playing }
    procedure Sub_00572510(Source: Cardinal; SeekHigh: Cardinal);           { stop }
    function Sub_00572560(Source: Cardinal): Boolean;                       { stopped or initial }
    function Sub_00572594(Source: Cardinal): Boolean;                       { looping }
    function Sub_005725CC: Boolean;                                         { finished }
  end;

  { TOSWOpenALSample (VMT 0x570B04): an OpenAL buffer, or a streamed Ogg Vorbis file, for a sound sample }
  TOSWOpenALSample = class(TOSWDataSampleBase)
  public
    FBuffer: Cardinal;                           { 08 }
    FOggFile: TOSWOGGVorbisFile;                 { 0C }
    constructor Create; override;                                           { 0x571A30 }
    destructor Destroy; override;                                           { 0x571A6C }
    function Sub_0051705C: Boolean; override;                               { 0x571A98 streamed }
    function Sub_00517060(Channel: Integer): Boolean; override;             { 0x571AB0 update the stream }
    procedure Sub_00571AE0;                                                 { free }
    function Sub_00571B10(const FileName: AnsiString): Boolean;             { load }
  end;

  { TOSWSMOpenAL (VMT 0x570B70) }
  TOSWSMOpenAL = class(TOSWSoundManager)
  public
    FActivated: Boolean;                         { 84 }
    FVorbisExtension: Boolean;                   { 85 AL_EXT_vorbis }
    FOggVorbis: Boolean;                         { 86 Ogg Vorbis DLLs loaded }
    FEAX2: Boolean;                              { 87 }
    FStreamThreshold: Integer;                   { 88 }
    constructor Create; override;                                          { 0x571128 (slot $40) }
    destructor Destroy; override;                                          { 0x571174 }
    function Sub_005158B0: Boolean; override;                              { 0x57119C slot $00 DoActivate }
    procedure Sub_005158B4; override;                                      { 0x5712F4 slot $04 DoDeActivate }
    procedure Sub_00516030; override;                                      { 0x571334 slot $18 master volume }
    procedure Sub_00516034; override;                                      { 0x571354 slot $1C 3D factors }
    procedure Sub_00516038; override;                                      { 0x57136C slot $20 environment }
    procedure Sub_00516040(Emitter: TOSWBSoundEmitter); override;          { 0x571690 slot $24 update source }
    procedure Sub_00516590(Emitter: TOSWBSoundEmitter); override;          { 0x571628 slot $28 loop mode }
    procedure Sub_00516594(Emitter: TOSWBSoundEmitter); override;          { 0x5714F8 slot $2C play }
    procedure Sub_0051659C(Emitter: TOSWBSoundEmitter); override;          { 0x5715D0 slot $30 kill }
    procedure Sub_005161C8(Emitter: TOSWBSoundEmitter; Position: Cardinal); override; { 0x5719E4 slot $34 }
    function Sub_005161C0(Emitter: TOSWBSoundEmitter): Cardinal; override; { 0x5719E8 slot $38 position }
    function Sub_005161C4(Emitter: TOSWBSoundEmitter): Cardinal; override; { 0x571A0C slot $3C length }
    function Sub_005161CC(DataSample: TObject): Boolean; override;         { 0x5714D8 slot $44 }
    procedure Sub_005165A4(Sample: TOSWSoundSample); override;             { 0x57147C slot $48 prepare sample }
    procedure Sub_005165A8; override;                                      { 0x571384 slot $4C update sources }
    function Sub_00516798: Single; override;                               { 0x571450 slot $54 CPU usage }
    function Sub_005167A8: Boolean; override;                              { 0x57145C slot $58 EAX supported }
    function Sub_005167AC: Integer; override;                              { 0x571464 slot $5C AL_EXT_vorbis }
    function Sub_005167B0: Integer; override;                              { 0x57146C slot $60 Ogg Vorbis }
    function Sub_005167B4: Integer; override;                              { 0x571474 slot $64 stream threshold }
  end;

function Sub_00570BE8: Boolean;                                            { openal32.dll present }
function Sub_00570C0C: Boolean;                                            { Ogg Vorbis DLLs present }
procedure Sub_00570C78;                                                    { check the OpenAL error }
function Sub_00570F40: Boolean;                                            { no OpenAL error }
procedure Sub_00570F50(Code: Integer);                                     { check an Ogg error code }
function Sub_005710D0(Sampling: TOSWSoundSampling): Integer;               { AL format of a sampling }
procedure Sub_00571114(const Src: TVector; var Dst: TVector);              { OSW to OpenAL coordinates }

var
  { PORT: the native ov_callbacks record 0x903818 belongs to OggVorbis (filled by its initialization with the
    stream callbacks 0x57080C/0x570870/0x5708E8/0x57091C); port/compat/OggVorbis does not declare it, so it lives
    here, filled with the same callbacks. }
  G_00903818: ov_callbacks;

implementation

uses
  OSWFileStream, OSWGeometry;

{$IFDEF CPU386}
{$IF SizeOf(OggVorbis_File) <> $2D0}
  {$ERROR OggVorbis_File must be $2D0 bytes on i386 (0x28..0x2F8)}
{$IFEND}
{$IF SizeOf(vorbis_info) <> $20}
  {$ERROR vorbis_info must be $20 bytes on i386}
{$IFEND}
{$ENDIF}

{ 0x570BE8 }
function Sub_00570BE8: Boolean;
begin
  Result := OSWFileStream.Sub_004A1708('openal32.dll');
end;

{ 0x570C0C }
function Sub_00570C0C: Boolean;
begin
  Result := FileExists('ogg.dll') and FileExists('vorbis.dll') and FileExists('vorbisfile.dll');
end;

{ 0x570C78: the exception object is created and dropped (not raised), as in the game }
procedure Sub_00570C78;
var
  Err: Integer;
  E: Exception;
begin
  Err := alGetError();
  if Err = 0 then Exit;
  case Err of
    $A001: E := Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_NAME', [Err]));
    $A002: E := Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_ENUM', [Err]));
    $A003: E := Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_VALUE', [Err]));
    $A004: E := Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_OPERATION', [Err]));
    $A005: E := Exception.Create(Format('OpenAL error was raised #%d AL_OUT_OF_MEMORY', [Err]));
  else
    E := Exception.Create(Format('OpenAL error was raised #%d', [Err]));
  end;
  if E = nil then ;
end;

{ 0x570F40 }
function Sub_00570F40: Boolean;
begin
  Result := alGetError() = 0;
end;

{ 0x570F50: like 0x570C78, the exception object is not raised }
procedure Sub_00570F50(Code: Integer);
var
  E: Exception;
begin
  if Code >= 0 then Exit;
  case Code of
    -134: E := Exception.Create('Vorbis version mismatch.');
    -133: E := Exception.Create('Invalid Vorbis header.');
    -132: E := Exception.Create('Not Vorbis data.');
    -129: E := Exception.Create('Internal logic fault (bug or heap/stack corruption.');
    -128: E := Exception.Create('Read from Media.');
  else
    E := Exception.Create('Unknown Ogg error.');
  end;
  if E = nil then ;
end;

{ 0x5710D0 }
function Sub_005710D0(Sampling: TOSWSoundSampling): Integer;
begin
  Result := 0;
  if Sampling.NbChannels = 1 then
  begin
    case Sampling.BitsPerSample of
      8: Result := $1100;
      16: Result := $1101;
    end;
  end
  else
    case Sampling.BitsPerSample of
      8: Result := $1102;
      16: Result := $1103;
    end;
end;

{ 0x571114: X negated; W is not written }
procedure Sub_00571114(const Src: TVector; var Dst: TVector);
begin
  Dst[0] := -Src[0];
  Dst[1] := Src[1];
  Dst[2] := Src[2];
end;

{ ---------------------------------------------------------------- TOSWSMOpenAL }

{ 0x571128 }
constructor TOSWSMOpenAL.Create;
begin
  inherited Create;
  Sub_00515D00($20);
  FStreamThreshold := $500000;
end;

{ 0x571174 }
destructor TOSWSMOpenAL.Destroy;
begin
  inherited Destroy;
end;

{ 0x57119C }
function TOSWSMOpenAL.Sub_005158B0: Boolean;
begin
  Result := False;
  try
    FActivated := False;
    if not LoadOpenAL('openal32.dll') then
    begin
      Result := False;
      Exit;
    end;
    alutInit(nil, [nil]);
    Sub_00570C78;
    alDistanceModel($D001);
    Sub_00570C78;
    LoadALExtensions;
    FVorbisExtension := alIsExtensionPresent('AL_EXT_vorbis');
    FEAX2 := alIsExtensionPresent('EAX2.0');
    FActivated := True;
    Sub_00516030;
    Sub_00516034;
    if Ord(FSoundEnvironment) <> 0 then
      Sub_00516038;
    if Sub_00570C0C and not OggVorbisLoaded then
      FOggVorbis := LoadOggVorbis
    else
      FOggVorbis := OggVorbisLoaded;
    Result := True;
  except
    Result := False;
    FActivated := False;
  end;
end;

{ 0x5712F4 }
procedure TOSWSMOpenAL.Sub_005158B4;
begin
  try
    FActivated := False;
    alutExit;
    UnloadOggVorbis;
  except
  end;
end;

{ 0x571334 }
procedure TOSWSMOpenAL.Sub_00516030;
begin
  if FActivated then
    alListenerf($100A, FMasterVolume);
end;

{ 0x571354 }
procedure TOSWSMOpenAL.Sub_00516034;
begin
  if FActivated then
    alDopplerFactor(FDopplerFactor);
end;

{ 0x57136C: only queries the EAX support }
procedure TOSWSMOpenAL.Sub_00516038;
begin
  if FActivated then
    Sub_005167A8;
end;

{ 0x571690: position (scaled toward the listener), velocity (the owner's absolute direction, as in the game), cone
  and gain of a playing source; a stopped streamed source is refilled/restarted or released }
procedure TOSWSMOpenAL.Sub_00516040(Emitter: TOSWBSoundEmitter);
var
  Len: Single;
  Volume: Integer;
  State: ALint;
  Pos, Vel, Dir, LP, OP: TVector;
  Ch: Cardinal;
begin
  Sub_00570F40;
  Ch := Cardinal(Emitter.FChannel);
  alGetSourcei(Ch, $1010, State);
  if State = $1012 then
  begin
    Emitter.Sub_00516F68;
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
      Vel := Emitter.Sub_004CC5C8.Sub_004CA360;
    end
    else
    begin
      Pos := OSWGeometry.NullHmgPoint;
      Vel := OSWGeometry.NullHmgPoint;
    end;
    Sub_00571114(Pos, Pos);
    Sub_00571114(Vel, Vel);
    LP := FListener.Sub_004CA428;
    Emitter.Sub_00516D1C(LP, Volume);
    alSourcefv(Ch, $1004, @Pos);
    Sub_00570C78;
    alSourcefv(Ch, $1005, @Vel);
    Sub_00570C78;
    alSourcef(Ch, $1021, 1.0);
    Sub_00570C78;
    alSourcef(Ch, $1003, 1.0);
    Sub_00570C78;
    alSourcef(Ch, $1020, Emitter.FSource.FMinDistance);
    Sub_00570C78;
    alSourcef(Ch, $1023, Emitter.FSource.FMaxDistance);
    Sub_00570C78;
    alSourcef(Ch, $1001, Emitter.FSource.FInsideConeAngle);
    Sub_00570C78;
    alSourcef(Ch, $1002, Emitter.FSource.FOutsideConeAngle);
    Sub_00570C78;
    alSourcef(Ch, $1022, Emitter.FSource.FConeOutsideVolume);
    Sub_00570C78;
    alSourcef(Ch, $100A, Volume / 255.0);
    Sub_00570C78;
  end
  else if Emitter.Sub_00516F2C then
  begin
    if (Emitter.FSource.FNbLoops <= 1)
      and TOSWOpenALSample(Emitter.Sub_00516FA4).FOggFile.Sub_005725CC then
      Sub_00515C48(Emitter)
    else if Emitter.Sub_00516F68 then
      alSourcePlay(Ch)
    else
      Sub_00515C48(Emitter);
  end
  else
    Sub_00515C48(Emitter);
end;

{ 0x571628 }
procedure TOSWSMOpenAL.Sub_00516590(Emitter: TOSWBSoundEmitter);
begin
  if Emitter.Sub_00516F2C then
  begin
    alSourcei(Cardinal(Emitter.FChannel), $1007, 0);
    TOSWOpenALSample(Emitter.Sub_00516FA4).FOggFile.FLooping := Emitter.FSource.FNbLoops > 1;
  end
  else
    alSourcei(Cardinal(Emitter.FChannel), $1007, Ord(Emitter.FSource.FNbLoops > 1));
end;

{ 0x5714F8 }
procedure TOSWSMOpenAL.Sub_00516594(Emitter: TOSWBSoundEmitter);
var
  Sample: TOSWSoundSample;
  DS: TOSWOpenALSample;
  Source: ALuint;
begin
  Sample := Emitter.FSource.Sub_005151E8;
  if Sample = nil then Exit;
  if Sample.FDataSample = nil then Exit;
  if not (Sample.FDataSample is TOSWOpenALSample) then Exit;
  Sub_0051659C(Emitter);
  DS := TOSWOpenALSample(Sample.FDataSample);
  alGenSources(1, @Source);
  Sub_00570C78;
  if DS.Sub_0051705C then
  begin
    DS.FOggFile.Sub_00572480(Source);
    Sub_00570C78;
  end
  else
  begin
    alSourcei(Source, $1009, ALint(DS.FBuffer));
    Sub_00570C78;
    alSourcePlay(Source);
    Sub_00570C78;
  end;
  alSourcef(Source, $100A, 0);
  Sub_00515C80(Emitter, Integer(Source));
end;

{ 0x5715D0 }
procedure TOSWSMOpenAL.Sub_0051659C(Emitter: TOSWBSoundEmitter);
begin
  if Emitter.FChannel = 0 then Exit;
  if Emitter.Sub_00516F2C then
    TOSWOpenALSample(Emitter.Sub_00516FA4).FOggFile.Sub_00572288(Cardinal(Emitter.FChannel))
  else
  begin
    alSourceStop(Cardinal(Emitter.FChannel));
    alDeleteSources(1, PALuint(@Emitter.FChannel));
  end;
  Sub_00515C98(Emitter);
end;

{ 0x5719E4 }
procedure TOSWSMOpenAL.Sub_005161C8(Emitter: TOSWBSoundEmitter; Position: Cardinal);
begin
end;

{ 0x5719E8: low dword of the stream offset }
function TOSWSMOpenAL.Sub_005161C0(Emitter: TOSWBSoundEmitter): Cardinal;
begin
  if Emitter.Sub_00516F2C then
    Result := Cardinal(TOSWOpenALSample(Emitter.Sub_00516FA4).FOggFile.FVorbisFile.offset)
  else
    Result := 0;
end;

{ 0x571A0C: low dword of the stream end }
function TOSWSMOpenAL.Sub_005161C4(Emitter: TOSWBSoundEmitter): Cardinal;
begin
  if Emitter.Sub_00516F2C then
    Result := Cardinal(TOSWOpenALSample(Emitter.Sub_00516FA4).FOggFile.FVorbisFile.end_)
  else
    Result := 0;
end;

{ 0x5714D8 }
function TOSWSMOpenAL.Sub_005161CC(DataSample: TObject): Boolean;
begin
  Result := (DataSample <> nil) and (DataSample is TOSWOpenALSample);
end;

{ 0x57147C }
procedure TOSWSMOpenAL.Sub_005165A4(Sample: TOSWSoundSample);
var
  S: TOSWOpenALSample;
begin
  if Sample = nil then Exit;
  if (Sample.FDataSample <> nil) and (Sample.FDataSample is TOSWOpenALSample) then Exit;
  Sample.dep_00514C80(nil);
  S := TOSWOpenALSample.Create;
  if not S.Sub_00571B10(Sample.FPath) then
  begin
    S.Free;
    Exit;
  end;
  Sample.dep_00514C80(S);
end;

{ 0x571384 }
procedure TOSWSMOpenAL.Sub_005165A8;
var
  Position, Direction, Up, Velocity: TVector;
  Orientation: array[0..5] of Single;
begin
  Sub_00515E98(Position, Velocity, Direction, Up);
  Sub_00571114(Position, Position);
  Sub_00571114(Velocity, Velocity);
  Sub_00571114(Direction, Direction);
  Sub_00571114(Up, Up);
  alListenerfv($1004, @Position);
  alListenerfv($1006, @Velocity);
  Orientation[0] := Direction[0];
  Orientation[1] := Direction[1];
  Orientation[2] := Direction[2];
  Orientation[3] := Up[0];
  Orientation[4] := Up[1];
  Orientation[5] := Up[2];
  alListenerfv($100F, @Orientation);
  inherited Sub_005165A8;
end;

{ 0x571450 }
function TOSWSMOpenAL.Sub_00516798: Single;
begin
  Result := 0;
end;

{ 0x57145C }
function TOSWSMOpenAL.Sub_005167A8: Boolean;
begin
  Result := FEAX2;
end;

{ 0x571464: the game returns the Boolean in AL; callers test AL }
function TOSWSMOpenAL.Sub_005167AC: Integer;
begin
  Result := Ord(FVorbisExtension);
end;

{ 0x57146C }
function TOSWSMOpenAL.Sub_005167B0: Integer;
begin
  Result := Ord(FOggVorbis);
end;

{ 0x571474 }
function TOSWSMOpenAL.Sub_005167B4: Integer;
begin
  Result := FStreamThreshold;
end;

{ ---------------------------------------------------------------- TOSWOpenALSample }

{ 0x571A30 }
constructor TOSWOpenALSample.Create;
begin
  inherited Create;
  FBuffer := 0;
end;

{ 0x571A6C }
destructor TOSWOpenALSample.Destroy;
begin
  Sub_00571AE0;
  inherited Destroy;
end;

{ 0x571A98 }
function TOSWOpenALSample.Sub_0051705C: Boolean;
begin
  Result := (FOggFile <> nil) and FOggFile.FStreaming;
end;

{ 0x571AB0 }
function TOSWOpenALSample.Sub_00517060(Channel: Integer): Boolean;
begin
  Result := (FOggFile <> nil) and FOggFile.FStreaming and FOggFile.Sub_005723AC(Cardinal(Channel));
end;

{ 0x571AE0 }
procedure TOSWOpenALSample.Sub_00571AE0;
begin
  if FBuffer <> 0 then
    alDeleteBuffers(1, @FBuffer);
  FBuffer := 0;
  if FOggFile <> nil then
    FreeAndNil(FOggFile);
end;

{ 0x571B10: Ogg files are decoded by vorbisfile.dll when it is loaded (streamed above the manager's threshold);
  otherwise the registered sound file class loads the file (Ogg data then needs AL_EXT_vorbis) }
function TOSWOpenALSample.Sub_00571B10(const FileName: AnsiString): Boolean;
var
  FileClass: TOSWSoundFileClass;
  F: TOSWOGGVorbisFile;
  SF: TOSWSoundFile;
begin
  Result := False;
  try
    Sub_00571AE0;
    FileClass := OSWSoundFileObjects.Sub_00512F84.Sub_005137FC(ExtractFileExt(FileName));
    if FileClass = nil then
    begin
      Result := False;
      Exit;
    end;
    if (FileClass = TOSWOGGFile) and (OSWSound.Sub_00514920.Sub_005167B0 and $FF <> 0) then
    begin
      F := TOSWOGGVorbisFile.Create(nil);
      F.Sub_00571FC4(FileName);
      if (OSWSound.Sub_00514920.Sub_005167B4 > 0) and (F.LengthInBytes > OSWSound.Sub_00514920.Sub_005167B4) then
      begin
        FOggFile := F;
        FSampling.Assign(F.Sampling);
        FOggFile.FStreaming := True;
        FOggFile.Sub_0057222C;
      end
      else if F.LengthInBytes > 0 then
      begin
        FSampling.Assign(F.Sampling);
        F.Sub_00572184(0);
        alGenBuffers(1, @FBuffer);
        Sub_00570C78;
        alBufferData(FBuffer, F.FFormat, F.PCMData, F.LengthInBytes, FSampling.Frequency);
        Sub_00570C78;
        F.Free;
      end
      else
        F.Free;
      Result := (FBuffer <> 0) or ((FOggFile <> nil) and (FOggFile.FBuffers[0] <> 0));
    end
    else
    begin
      SF := FileClass.Create(nil);
      SF.LoadFromFile(FileName);
      if SF.WAVDataSize > 0 then
      begin
        FSampling.Assign(SF.Sampling);
        alGenBuffers(1, @FBuffer);
        Sub_00570C78;
        if FileClass = TOSWOGGFile then
        begin
          if OSWSound.Sub_00514920.Sub_005167AC and $FF <> 0 then
            alBufferData(FBuffer, $10003, SF.WAVData, SF.WAVDataSize, SF.Sampling.Frequency);
        end
        else
          alBufferData(FBuffer, Sub_005710D0(SF.Sampling), SF.PCMData, SF.LengthInBytes, SF.Sampling.Frequency);
        Sub_00570C78;
      end;
      Result := FBuffer <> 0;
      SF.Free;
    end;
  except
  end;
end;

{ ---------------------------------------------------------------- TOSWOGGVorbisFile }

{ 0x571DAC }
constructor TOSWOGGVorbisFile.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FField0431 := True;
end;

{ 0x571DE8 }
destructor TOSWOGGVorbisFile.Destroy;
begin
  Sub_005721CC;
  inherited Destroy;
end;

{ 0x571E64 }
class function TOSWOGGVorbisFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;

{ 0x571E14 }
function TOSWOGGVorbisFile.CreateCopy(AOwner: TPersistent): TDataFile;
var
  C: TOSWOGGVorbisFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Result <> nil then
  begin
    C := TOSWOGGVorbisFile(Result);
    C.FField0431 := FField0431;
    C.FStreaming := FStreaming;
    C.FFormat := FFormat;
    C.FDataOffset := FDataOffset;
    if ResourceName <> '' then
      C.LoadFromFile(ResourceName);
  end;
end;

{ 0x571E70 }
procedure TOSWOGGVorbisFile.LoadFromFile(const FileName: String);
var
  S: TStream;
begin
  Sub_005721CC;
  ResourceName := ExtractFileName(FileName);
  S := OSWApplicationFileIO.Sub_004C32FC(FileName, 0, FField0431);
  try
    LoadFromStream(S);
  finally
    if FStream = nil then
      S.Free
    else
      FField0573 := True;
  end;
end;

{ 0x571F34 }
procedure TOSWOGGVorbisFile.SaveToFile(const FileName: String);
begin
end;

{ 0x571F38 }
procedure TOSWOGGVorbisFile.LoadFromStream(Stream: TStream);
begin
  if Sub_0057208C(Stream) then
    Sub_00572184(0);
end;

{ 0x571F58 }
function TOSWOGGVorbisFile.WAVData: Pointer;
begin
  if (FStream <> nil) and (FStream is TCustomMemoryStream) then
    Result := TCustomMemoryStream(FStream).Memory
  else
    Result := nil;
end;

{ 0x571F80 }
function TOSWOGGVorbisFile.WAVDataSize: Integer;
begin
  if (FStream <> nil) and (FStream is TCustomMemoryStream) then
    Result := Integer(FStream.Size)
  else
    Result := 0;
end;

{ 0x571FAC }
function TOSWOGGVorbisFile.PCMData: Pointer;
begin
  Result := FPCMData;
end;

{ 0x571FB0 }
function TOSWOGGVorbisFile.LengthInBytes: Integer;
begin
  if not FStreaming then
    Result := FPCMSize
  else
    Result := $8000;
end;

{ 0x571FC4 }
function TOSWOGGVorbisFile.Sub_00571FC4(const FileName: AnsiString): Boolean;
var
  S: TStream;
begin
  Sub_005721CC;
  ResourceName := ExtractFileName(FileName);
  S := OSWApplicationFileIO.Sub_004C32FC(FileName, 0, FField0431);
  try
    Result := Sub_0057208C(S);
  finally
    if FStream = nil then
      S.Free
    else
      FField0573 := True;
  end;
end;

{ 0x57208C. PORT: the game passes @FStream as the vorbisfile datasource and its callbacks dereference it; the
  port/compat/OggVorbis callbacks take the stream itself, so FStream is passed (same stream, same calls). }
function TOSWOGGVorbisFile.Sub_0057208C(Stream: TStream): Boolean;
begin
  Sub_005721CC;
  FStream := Stream;
  if ov_open_callbacks(Pointer(FStream), FVorbisFile, nil, 0, G_00903818) = 0 then
  begin
    FInfo := ov_info(FVorbisFile, -1)^;
    FComments := ov_comment(FVorbisFile, -1)^;
    if FInfo.channels = 1 then
      FFormat := $1101
    else
      FFormat := $1103;
    FPCMSize := LongInt(ov_pcm_total(FVorbisFile, -1)) * FInfo.channels * 2;
    Sampling.NbChannels := FInfo.channels;
    Sampling.Frequency := FInfo.rate;
    Sampling.BitsPerSample := 16;
    Result := True;
  end
  else
  begin
    Result := False;
    ov_clear(FVorbisFile);
    FStream := nil;
  end;
end;

{ 0x572184 }
function TOSWOGGVorbisFile.Sub_00572184(Buffer: Cardinal): Boolean;
begin
  Result := Sub_0057230C(Buffer);
  if not FStreaming then
  begin
    ov_clear(FVorbisFile);
    if FField0573 then
    begin
      FField0573 := False;
      FreeAndNil(FStream);
    end
    else
      FStream := nil;
  end;
end;

{ 0x5721CC }
procedure TOSWOGGVorbisFile.Sub_005721CC;
begin
  Sub_00572250;
  if FStream <> nil then
  begin
    if OggVorbisLoaded then
      ov_clear(FVorbisFile);
    if FField0573 then
      FreeAndNil(FStream)
    else
      FStream := nil;
  end;
  if FPCMData <> nil then
  begin
    FreeMem(FPCMData);
    FPCMData := nil;
    FPCMSize := 0;
  end;
  FField0573 := False;
end;

{ 0x57222C }
procedure TOSWOGGVorbisFile.Sub_0057222C;
begin
  if FStreaming then
  begin
    alGenBuffers(2, @FBuffers[0]);
    Sub_00570C78;
  end;
end;

{ 0x572250 }
procedure TOSWOGGVorbisFile.Sub_00572250;
begin
  if FBuffers[0] <> 0 then
  begin
    alDeleteBuffers(2, @FBuffers[0]);
    FBuffers[0] := 0;
    FBuffers[1] := 0;
    Sub_00570C78;
  end;
end;

{ 0x572288. The game's EBX here is Self: see Sub_00572510. }
procedure TOSWOGGVorbisFile.Sub_00572288(Source: Cardinal);
begin
  if Source = 0 then Exit;
  Sub_00572510(Source, Cardinal(PtrUInt(Self)));
  Sub_005722C0(Source);
  alDeleteSources(1, @Source);
  Sub_00570C78;
end;

{ 0x5722C0 }
procedure TOSWOGGVorbisFile.Sub_005722C0(Source: Cardinal);
var
  Queued: ALint;
  Buf: ALuint;
  I: Integer;
begin
  if Source = 0 then Exit;
  alGetSourcei(Source, $1015, Queued);
  for I := Queued - 1 downto 0 do
  begin
    alSourceUnqueueBuffers(Source, 1, @Buf);
    Sub_00570C78;
  end;
end;

{ 0x57230C: ov_read errors (negative) are only reported and the loop continues, as in the game }
function TOSWOGGVorbisFile.Sub_0057230C(Buffer: Cardinal): Boolean;
var
  Size, Got, R: Integer;
  Section: cint;
begin
  if not FStreaming then
    Size := FPCMSize
  else
    Size := $8000;
  if FPCMData = nil then
    GetMem(FPCMData, Size);
  Got := 0;
  while Size > Got do
  begin
    R := ov_read(FVorbisFile, PByte(FPCMData) + Got, Size - Got, False, 2, True, @Section);
    if R > 0 then
      Inc(Got, R)
    else if R < 0 then
      Sub_00570F50(R)
    else
      Break;
  end;
  if Got = 0 then
  begin
    Result := False;
    Exit;
  end;
  if Buffer <> 0 then
  begin
    alBufferData(Buffer, FFormat, FPCMData, Got, FInfo.rate);
    Sub_00570C78;
  end;
  Result := True;
end;

{ 0x5723AC. PORT: the game's header declares ov_raw_seek's position as 32-bit and pushes only 0; vorbisfile reads
  the dword above it (the unqueued buffer id) as the high half, so the rewind is (Buf shl 32): kept. }
function TOSWOGGVorbisFile.Sub_005723AC(Source: Cardinal): Boolean;
var
  Processed: ALint;
  Buf: ALuint;
begin
  Result := False;
  if Source = 0 then Exit;
  alGetSourcei(Source, $1016, Processed);
  if Processed <= 0 then Exit;
  repeat
    alSourceUnqueueBuffers(Source, 1, @Buf);
    Sub_00570C78;
    Result := Sub_0057230C(Buf);
    if Result then
    begin
      alSourceQueueBuffers(Source, 1, @Buf);
      Sub_00570C78;
    end
    else
    begin
      ov_raw_seek(FVorbisFile, Int64(Buf) shl 32);
      alSourceQueueBuffers(Source, 1, @Buf);
      Sub_00570C78;
      if not Sub_00572594(Source) then
      begin
        Sub_00572510(Source, 0);
        FFinished := True;
      end;
    end;
    Dec(Processed);
  until Processed <= 0;
end;

{ 0x572480 }
function TOSWOGGVorbisFile.Sub_00572480(Source: Cardinal): Boolean;
begin
  if Source = 0 then
  begin
    Result := False;
    Exit;
  end;
  if not Sub_00572560(Source) then
  begin
    Result := True;
    Exit;
  end;
  if not FStreaming then
  begin
    alSourcePlay(Source);
    Result := True;
    Exit;
  end;
  if not Sub_0057230C(FBuffers[0]) then
  begin
    Result := False;
    Exit;
  end;
  if not Sub_0057230C(FBuffers[1]) then
  begin
    Result := False;
    Exit;
  end;
  alSourceQueueBuffers(Source, 2, @FBuffers[0]);
  alSourcePlay(Source);
  Result := True;
  FFinished := False;
end;

{ 0x572510. PORT: as in Sub_005723AC the game pushes a 32-bit 0 for ov_raw_seek; the high half is the caller's EBX
  (Self from 0x572288, the cleared result 0 from 0x5723AC), passed in SeekHigh. }
procedure TOSWOGGVorbisFile.Sub_00572510(Source: Cardinal; SeekHigh: Cardinal);
begin
  if Source = 0 then Exit;
  alSourceStop(Source);
  if FStreaming and not FLooping and (FVorbisFile.offset = FVorbisFile.end_) then
  begin
    ov_raw_seek(FVorbisFile, Int64(SeekHigh) shl 32);
    FFinished := True;
  end;
end;

{ 0x572560 }
function TOSWOGGVorbisFile.Sub_00572560(Source: Cardinal): Boolean;
var
  State: ALint;
begin
  State := 0; { PORT: uninitialized in the game when Source = 0 (never the case: callers check it) }
  if Source <> 0 then
    alGetSourcei(Source, $1010, State);
  Result := (State = $1014) or (State = $1011);
end;

{ 0x572594 }
function TOSWOGGVorbisFile.Sub_00572594(Source: Cardinal): Boolean;
var
  V: ALint;
begin
  if FStreaming then
    Result := FLooping
  else if Source <> 0 then
  begin
    alGetSourcei(Source, $1007, V);
    Result := V <> 0;
  end
  else
    Result := False;
end;

{ 0x5725CC }
function TOSWOGGVorbisFile.Sub_005725CC: Boolean;
begin
  Result := FFinished or (FVorbisFile.offset = FVorbisFile.end_);
end;

initialization
  G_00903818.read := @StreamReadFunc;
  G_00903818.seek := @StreamSeekFunc;
  G_00903818.close := @StreamCloseFunc;
  G_00903818.tell := @StreamTellFunc;

end.
