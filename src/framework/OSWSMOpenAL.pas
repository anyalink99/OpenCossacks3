unit OSWSMOpenAL;

interface

uses Classes, OSWApplicationFileIO, OSWGeometry, OSWSound, OSWSoundFileObjects, openal, oggvorbis;

type
  TOSWOGGVorbisFile = class(TOSWSoundFile) // @size $338
  public
    FStream: TStream; // @offset $10
    FFormat: Integer; // @offset $14
    FDataOffset: Integer; // @offset $18
    FPCMSize: Integer; // @offset $1C
    FPCMData: Pointer; // @offset $20
    FVorbisFile: OggVorbis_File; // @offset $28
    FInfo: vorbis_info; // @offset $2F8
    FComments: vorbis_comment; // @offset $318
    FStreaming: Boolean; // @offset $328
    FLoadToMemory: Boolean; // @offset $329
    FOwnsStream: Boolean; // @offset $32A
    FBuffers: array[0..1] of Integer; // @offset $32C
    FLooping: Boolean; // @offset $334
    FFinished: Boolean; // @offset $335
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $571F34 @slot $1C
    constructor Create(AOwner: TPersistent); override; // @addr $571DAC
    destructor Destroy; override; // @addr $571DE8
    function CreateCopy(AOwner: TPersistent): TDataFile; override; // @addr $571E14
    class function Capabilities: TDataFileCapabilities; override; // @addr $571E64
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $571E70
    procedure LoadFromStream(Stream: TStream); override; // @addr $571F38
    function WAVData: Pointer; override; // @addr $571F58
    function WAVDataSize: Integer; override; // @addr $571F80
    function PCMData: Pointer; override; // @addr $571FAC
    function LengthInBytes: Integer; override; // @addr $571FB0
    function ReadHeadFromFile(const FileName: AnsiString): Boolean; // @addr $571FC4
    function ReadHeadFromStream(Stream: TStream): Boolean; // @addr $57208C
    function ReadPCMFromStream(Buffer: Cardinal): Boolean; // @addr $572184
    procedure Release; // @addr $5721CC
    procedure CreateBuffers; // @addr $57222C
    procedure DeleteBuffers; // @addr $572250
    procedure DeleteSource(Source: Cardinal); // @addr $572288
    procedure EmptySource(Source: Cardinal); // @addr $5722C0
    function StreamBuffer(Buffer: Cardinal): Boolean; // @addr $57230C
    function UpdateSource(Source: Cardinal): Boolean; // @addr $5723AC
    function Play(Source: Cardinal): Boolean; // @addr $572480
    procedure Stop(Source: Cardinal); // @addr $572510
    function Stopped(Source: Cardinal): Boolean; // @addr $572560
    function Looped(Source: Cardinal): Boolean; // @addr $572594
    function EndOfStream: Boolean; // @addr $5725CC
  public
    procedure Pause(Source: Cardinal); // @unbound
    function Playing(Source: Cardinal): Boolean; // @unbound
    function Paused(Source: Cardinal): Boolean; // @unbound
  end;

  TOSWOpenALSample = class(TOSWDataSampleBase) // @size $10
  public
    FBuffer: Integer; // @offset $08
    FVorbis: TOSWOGGVorbisFile; // @offset $0C
    constructor Create; override; // @addr $571A30
    destructor Destroy; override; // @addr $571A6C
    function IsStreamed: Boolean; override; // @addr $571A98
    function DoStream(Channel: Integer): Boolean; override; // @addr $571AB0
    procedure FreeSample; // @addr $571AE0
    function LoadFromFile(FileName: AnsiString): Boolean; // @addr $571B10
  end;

  TOSWSMOpenAL = class(TOSWSoundManager) // @size $8C
  public
    FOpenALActive: Boolean; // @offset $84
    FVorbisExtension: Boolean; // @offset $85
    FVorbisDecoder: Boolean; // @offset $86
    FEAX: Boolean; // @offset $87
    FStreamingThreshold: Integer; // @offset $88
    procedure SetSourcePosition(Emitter: TOSWBSoundEmitter; Offset: Integer); override; // @addr $5719E4 @slot $34
    constructor Create; override; // @addr $571128
    destructor Destroy; override; // @addr $571174
    function DoActivate: Boolean; override; // @addr $57119C
    procedure DoDeactivate; override; // @addr $5712F4
    procedure NotifyMasterVolumeChange; override; // @addr $571334
    procedure Notify3DFactorsChanged; override; // @addr $571354
    procedure NotifyEnvironmentChanged; override; // @addr $57136C
    procedure UpdateSources; override; // @addr $571384
    function CPUUsagePercent: Single; override; // @addr $571450
    function EAXSupported: Boolean; override; // @addr $57145C
    function OggSupported: Boolean; override; // @addr $571464
    function VorbisSupported: Boolean; override; // @addr $57146C
    function SizeOfStreamed: Integer; override; // @addr $571474
    procedure InitializeSample(Sample: TOSWSoundSample); override; // @addr $57147C
    function IsValidSample(Data: TOSWDataSampleBase): Boolean; override; // @addr $5714D8
    procedure PrepareSource(Emitter: TOSWBSoundEmitter); override; // @addr $5714F8
    procedure ReleaseSource(Emitter: TOSWBSoundEmitter); override; // @addr $5715D0
    procedure UpdateSource(Emitter: TOSWBSoundEmitter); override; // @addr $571690
    procedure ChangeSource(Emitter: TOSWBSoundEmitter); override; // @addr $571628
    function GetSourcePosition(Emitter: TOSWBSoundEmitter): Integer; override; // @addr $5719E8
    function GetSourceLength(Emitter: TOSWBSoundEmitter): Integer; override; // @addr $571A0C
  public
    function GetDefaultFrequency(Source: TOSWBaseSoundSource): Integer; // @unbound
  published
    property MaxChannels: Integer read FMaxChannels write SetMaxChannels default {$IFDEF CPUX86_64}128{$ELSE}32{$ENDIF};
    property Streaming: Integer read FStreamingThreshold write FStreamingThreshold;
  end;

function IsOggVorbisExists: Boolean; // @addr $570C0C
procedure CheckOpenALError; // @addr $570C78
function ClearOpenALError: Boolean; // @addr $570F40
procedure CheckOggVorbisError(ErrorCode: Integer); // @addr $570F50
function GetALFormat(Sampling: TOSWSoundSampling): Integer; // @addr $5710D0
procedure VectorToOpenALVector(const Value: TVector; var Converted: TVector); // @addr $571114

function IsOpenALExists: Boolean; // @addr $570BE8
{$IFDEF FPC}
procedure OpenALShutdownForExit;
{$ENDIF}

implementation

uses Math, OSWFileStream, OSWScene, SysUtils{$IFNDEF LINUX}{$IFDEF CPUX86_64}, Windows, XDiagnostics, XPortSettings{$ENDIF}{$ENDIF};

const
  AL_PITCH = $1003;
  AL_POSITION = $1004;
  AL_DIRECTION = $1005;
  AL_VELOCITY = $1006;
  AL_LOOPING = $1007;
  AL_BUFFER = $1009;
  AL_GAIN = $100A;
  AL_ORIENTATION = $100F;
  AL_SOURCE_STATE = $1010;
  AL_INITIAL = $1011;
  AL_PLAYING = $1012;
  AL_STOPPED = $1014;
  AL_BUFFERS_QUEUED = $1015;
  AL_BUFFERS_PROCESSED = $1016;
  AL_REFERENCE_DISTANCE = $1020;
  AL_ROLLOFF_FACTOR = $1021;
  AL_CONE_OUTER_GAIN = $1022;
  AL_MAX_DISTANCE = $1023;
  AL_CONE_INNER_ANGLE = $1001;
  AL_CONE_OUTER_ANGLE = $1002;
  AL_FORMAT_MONO8 = $1100;
  AL_FORMAT_MONO16 = $1101;
  AL_FORMAT_STEREO8 = $1102;
  AL_FORMAT_STEREO16 = $1103;
  AL_FORMAT_VORBIS_EXT = $10003;
  AL_INVERSE_DISTANCE = $D001;
  VorbisBufferSize = {$IFDEF CPUX86_64}$20000{$ELSE}$8000{$ENDIF};

{$IFNDEF LINUX}
{$IFDEF CPUX86_64}
const
  OAL64_PE_MACHINE_AMD64 = $8664;
  OAL64_DEFAULT_MAX_CHANNELS = 128;
  OAL64_LOAD_WITH_ALTERED_SEARCH_PATH = $00000008;
  OAL64_ALC_DEVICE_SPECIFIER = $1005;
  OAL64_CP_UTF8 = 65001;

function OpenAL64WideToUtf8(const S: UnicodeString): AnsiString;
var
  Need: Integer;
begin
  Result := '';
  if S = '' then
    Exit;
  Need := WideCharToMultiByte(OAL64_CP_UTF8, 0, PWideChar(S), Length(S), nil, 0, nil, nil);
  if Need <= 0 then
    Exit;
  SetLength(Result, Need);
  WideCharToMultiByte(OAL64_CP_UTF8, 0, PWideChar(S), Length(S), PAnsiChar(Result), Need, nil, nil);
end;

function OpenAL64FileExistsW(const FullPath: UnicodeString): Boolean;
var
  Attr: DWORD;
begin
  if FullPath = '' then
  begin
    Result := False;
    Exit;
  end;
  Attr := GetFileAttributesW(PWideChar(FullPath));
  Result := (Attr <> DWORD($FFFFFFFF)) and ((Attr and FILE_ATTRIBUTE_DIRECTORY) = 0);
end;

function OpenAL64ExtractDirW(const FullPath: UnicodeString): UnicodeString;
var
  I: Integer;
begin
  for I := Length(FullPath) downto 1 do
    if (FullPath[I] = '\') or (FullPath[I] = '/') then
    begin
      Result := Copy(FullPath, 1, I);
      Exit;
    end;
  Result := '';
end;

function OpenAL64ExtractBaseNameAscii(const FullPath: UnicodeString): AnsiString;
var
  I, StartIdx: Integer;
  Sub: UnicodeString;
begin
  StartIdx := 1;
  for I := Length(FullPath) downto 1 do
    if (FullPath[I] = '\') or (FullPath[I] = '/') then
    begin
      StartIdx := I + 1;
      Break;
    end;
  Sub := Copy(FullPath, StartIdx, Length(FullPath) - StartIdx + 1);
  Result := OpenAL64WideToUtf8(Sub);
end;

{ alsoft.ini from the port settings (XPortSettings.OpenALSoftConfigText), written
  next to the OpenAL DLL before it loads, so the settings and their defaults
  hold also after an install puts its own alsoft.ini there }
procedure OpenAL64WriteConfigW(const ConfPathW: UnicodeString);
var
  Text, Old: AnsiString;
  hFile: THandle;
  Size, Done: DWORD;
begin
  Text := OpenALSoftConfigText(GetPortSettings^);
  hFile := CreateFileW(PWideChar(ConfPathW), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
  if hFile <> INVALID_HANDLE_VALUE then
  begin
    Size := GetFileSize(hFile, nil);
    Old := '';
    if (Size <> DWORD($FFFFFFFF)) and (Size < 65536) then
    begin
      SetLength(Old, Size);
      if (Size > 0) and not ReadFile(hFile, Old[1], Size, Done, nil) then
        Old := '';
    end;
    CloseHandle(hFile);
    if Old = Text then
      Exit;
  end;
  hFile := CreateFileW(PWideChar(ConfPathW), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if hFile = INVALID_HANDLE_VALUE then
  begin
    DiagLog('AUDIO', 'Warning: cannot write ' + OpenAL64WideToUtf8(ConfPathW));
    Exit;
  end;
  WriteFile(hFile, Text[1], Length(Text), Done, nil);
  CloseHandle(hFile);
end;

function OpenAL64GetExeDirW: UnicodeString;
begin
  Result := DiagGetExeDirWide;
end;

function OpenAL64IsNativePeW(const FullPath: UnicodeString): Boolean;
var
  hFile: THandle;
  DosHeader: array[0..63] of Byte;
  PeHeader: array[0..7] of Byte;
  BytesRead: DWORD;
  PeOffset: LongInt;
  Machine: Word;
begin
  Result := False;
  if not OpenAL64FileExistsW(FullPath) then
    Exit;
  hFile := CreateFileW(
    PWideChar(FullPath),
    GENERIC_READ,
    FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE,
    nil,
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0
  );
  if hFile = INVALID_HANDLE_VALUE then
    Exit;
  try
    BytesRead := 0;
    if (not ReadFile(hFile, DosHeader, SizeOf(DosHeader), BytesRead, nil)) or
       (BytesRead < SizeOf(DosHeader)) then
      Exit;
    if (DosHeader[0] <> Ord('M')) or (DosHeader[1] <> Ord('Z')) then
      Exit;
    PeOffset := PLongInt(@DosHeader[$3C])^;
    if (PeOffset < 64) or (PeOffset > $1000000) then
      Exit;
    if SetFilePointer(hFile, PeOffset, nil, FILE_BEGIN) = DWORD($FFFFFFFF) then
      Exit;
    BytesRead := 0;
    if (not ReadFile(hFile, PeHeader, SizeOf(PeHeader), BytesRead, nil)) or
       (BytesRead < 6) then
      Exit;
    if (PeHeader[0] <> Ord('P')) or (PeHeader[1] <> Ord('E')) or
       (PeHeader[2] <> 0) or (PeHeader[3] <> 0) then
      Exit;
    Machine := PWord(@PeHeader[4])^;
    Result := Machine = OAL64_PE_MACHINE_AMD64;
  finally
    CloseHandle(hFile);
  end;
end;

function OpenAL64ResolveLocalDllW(const FileName: UnicodeString): UnicodeString;
var
  ExeDirW, CandidateW: UnicodeString;
begin
  Result := '';
  if FileName = '' then
    Exit;

  ExeDirW := OpenAL64GetExeDirW;
  if ExeDirW <> '' then
  begin
    { Always prefer win64\ next to the executable first }
    CandidateW := ExeDirW + 'win64\' + FileName;
    if OpenAL64IsNativePeW(CandidateW) then
    begin
      Result := CandidateW;
      Exit;
    end;

    CandidateW := ExeDirW + FileName;
    if OpenAL64IsNativePeW(CandidateW) then
    begin
      Result := CandidateW;
      Exit;
    end;
  end;
end;

function OpenAL64ResolveNativeDllW(const FileName: UnicodeString): UnicodeString;
var
  BufW: array[0..1023] of WideChar;
  FilePartW: PWideChar;
  FoundLen: DWORD;
  CandidateW: UnicodeString;
begin
  Result := OpenAL64ResolveLocalDllW(FileName);
  if Result <> '' then
    Exit;

  FillChar(BufW, SizeOf(BufW), 0);
  FilePartW := nil;
  FoundLen := SearchPathW(nil, PWideChar(FileName), nil, Length(BufW) - 1, @BufW[0], FilePartW);
  if (FoundLen > 0) and (FoundLen < DWORD(Length(BufW))) then
  begin
    SetString(CandidateW, PWideChar(@BufW[0]), FoundLen);
    if OpenAL64IsNativePeW(CandidateW) then
      Result := CandidateW;
  end;
end;

function OpenAL64FindLibraryW(out UsedSystemFallback: Boolean): UnicodeString;
var
  SysDirBuf: array[0..1023] of WideChar;
  SysLen: UINT;
  SysDirW, CandidateW: UnicodeString;
begin
  UsedSystemFallback := False;

  { 1. Prefer bundled 64-bit DLLs in win64\ (or exe root) first }
  Result := OpenAL64ResolveLocalDllW('OpenAL64.dll');
  if Result <> '' then Exit;
  Result := OpenAL64ResolveLocalDllW('soft_oal.dll');
  if Result <> '' then Exit;
  Result := OpenAL64ResolveLocalDllW('OpenAL32.dll');
  if Result <> '' then Exit;

  { 2. Fallback to PATH or System32, flagged explicitly for diagnostics }
  UsedSystemFallback := True;
  Result := OpenAL64ResolveNativeDllW('OpenAL64.dll');
  if Result <> '' then Exit;
  Result := OpenAL64ResolveNativeDllW('soft_oal.dll');
  if Result <> '' then Exit;
  Result := OpenAL64ResolveNativeDllW('OpenAL32.dll');
  if Result <> '' then Exit;

  FillChar(SysDirBuf, SizeOf(SysDirBuf), 0);
  SysLen := GetSystemDirectoryW(@SysDirBuf[0], Length(SysDirBuf) - 1);
  if (SysLen > 0) and (SysLen < UINT(Length(SysDirBuf))) then
  begin
    SetString(SysDirW, PWideChar(@SysDirBuf[0]), SysLen);
    if (Length(SysDirW) > 0) and (SysDirW[Length(SysDirW)] <> '\') then
      SysDirW := SysDirW + '\';
    CandidateW := SysDirW + 'OpenAL32.dll';
    if OpenAL64IsNativePeW(CandidateW) then
      Result := CandidateW;
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $570BE8 IsOpenALExists }
function IsOpenALExists: Boolean;
{$IFNDEF LINUX}{$IFDEF CPUX86_64}
var
  UsedFallback: Boolean;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF LINUX}
  Result := True;
  {$ELSE}
  {$IFDEF CPUX86_64}
  Result := OpenAL64FindLibraryW(UsedFallback) <> '';
  {$ELSE}
  Result := FastFileExists('openal32.dll');
  {$ENDIF}
  {$ENDIF}
end;
{ @end $570BE8 }

{ @routine $570C0C IsOggVorbisExists }
function IsOggVorbisExists: Boolean;
begin
  {$IFDEF LINUX}
  Result := True;
  {$ELSE}
  {$IFDEF CPUX86_64}
  Result := (OpenAL64ResolveNativeDllW('ogg.dll') <> '') and
            (OpenAL64ResolveNativeDllW('vorbis.dll') <> '') and
            (OpenAL64ResolveNativeDllW('vorbisfile.dll') <> '');
  {$ELSE}
  Result := FileExists('ogg.dll') and FileExists('vorbis.dll') and FileExists('vorbisfile.dll');
  {$ENDIF}
  {$ENDIF}
end;
{ @end $570C0C }

{ @routine $570C78 CheckOpenALError }
procedure CheckOpenALError;
var
  ErrorCode: Integer;
begin
  {$IFDEF CPUX86_64}
  if not Assigned(alGetError) then Exit;
  ErrorCode := alGetError;
  { Clear error flag without allocating/leaking unraised Exception instances. }
  if ErrorCode <> 0 then Exit;
  {$ELSE}
  ErrorCode := alGetError;
  if ErrorCode <> 0 then
    case ErrorCode of
      $A001: Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_NAME', [ErrorCode]));
      $A002: Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_ENUM', [ErrorCode]));
      $A003: Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_VALUE', [ErrorCode]));
      $A004: Exception.Create(Format('OpenAL error was raised #%d AL_INVALID_OPERATION', [ErrorCode]));
      $A005: Exception.Create(Format('OpenAL error was raised #%d AL_OUT_OF_MEMORY', [ErrorCode]));
    else
      Exception.Create(Format('OpenAL error was raised #%d', [ErrorCode]));
    end;
  {$ENDIF}
end;
{ @end $570C78 }

{ @routine $570F40 ClearOpenALError }
function ClearOpenALError: Boolean;
begin
  {$IFDEF CPUX86_64}
  if not Assigned(alGetError) then
  begin
    Result := True;
    Exit;
  end;
  {$ENDIF}
  Result := alGetError = 0;
end;
{ @end $570F40 }

{ @routine $570F50 CheckOggVorbisError }
procedure CheckOggVorbisError(ErrorCode: Integer);
begin
  {$IFNDEF CPUX86_64}
  if ErrorCode < 0 then
    case ErrorCode of
      -128: Exception.Create('Read from Media.');
      -132: Exception.Create('Not Vorbis data.');
      -134: Exception.Create('Vorbis version mismatch.');
      -133: Exception.Create('Invalid Vorbis header.');
      -129: Exception.Create('Internal logic fault (bug or heap/stack corruption.');
    else
      Exception.Create('Unknown Ogg error.');
    end;
  {$ENDIF}
end;
{ @end $570F50 }

{ @routine $5710D0 GetALFormat }
function GetALFormat(Sampling: TOSWSoundSampling): Integer;
begin
  Result := 0;
  if Sampling.NbChannels = 1 then
    case Sampling.BitsPerSample of
      8: Result := AL_FORMAT_MONO8;
      16: Result := AL_FORMAT_MONO16;
    end
  else
    case Sampling.BitsPerSample of
      8: Result := AL_FORMAT_STEREO8;
      16: Result := AL_FORMAT_STEREO16;
    end;
end;
{ @end $5710D0 }

{ @routine $571114 VectorToOpenALVector }
procedure VectorToOpenALVector(const Value: TVector; var Converted: TVector);
begin
  Converted[0] := -Value[0];
  Converted[1] := Value[1];
  Converted[2] := Value[2];
end;
{ @end $571114 }

{ @routine $571128 TOSWSMOpenAL_Create }
constructor TOSWSMOpenAL.Create;
begin
  inherited Create;
  SetMaxChannels({$IFDEF CPUX86_64}128{$ELSE}32{$ENDIF});
  FStreamingThreshold := 5 * 1024 * 1024;
end;
{ @end $571128 }

{ @routine $571174 TOSWSMOpenAL_Destroy }
destructor TOSWSMOpenAL.Destroy;
begin
  inherited Destroy;
end;
{ @end $571174 }

{ @routine $57119C TOSWSMOpenAL_DoActivate }
function TOSWSMOpenAL.DoActivate: Boolean;
var
  UnusedCount: Integer;
  Arguments: array[0..0] of PALbyte;
  {$IFDEF CPUX86_64}
  {$IFNDEF LINUX}
  LibPathW, LibDirW, ConfPathW: UnicodeString;
  OggPathW, VorbisPathW, VorbisFilePathW: UnicodeString;
  LibPathUtf8, DevName: AnsiString;
  UsedSystemFallback: Boolean;
  PreloadAL, hOgg, hVorbis, hVorbisFile: HMODULE;
  PrevErrMode: UINT;
  LastErr: DWORD;
  InitOk: Boolean;
  Ctx: PALCcontext;
  Dev: PALCdevice;
  DevStrP: PALCchar;
  {$ENDIF}
  TargetChannels, ProbedSources: Integer;
  ProbeList: array of TALuint;
  ProbeSrc: TALuint;
  {$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFNDEF LINUX}
  LibPathUtf8 := '';
  DevName := '';
  {$ENDIF}{$ENDIF}
  try
    Result := False;
    FOpenALActive := False;
    {$IFDEF CPUX86_64}
    {$IFNDEF LINUX}
    LibPathW := OpenAL64FindLibraryW(UsedSystemFallback);
    if LibPathW = '' then
    begin
      DiagSetAudioStatus(False, False, '', '',
        'No 64-bit OpenAL DLL found (check win64\OpenAL32.dll)', 0);
      DiagLog('AUDIO', 'OpenAL init failed: no 64-bit OpenAL DLL found');
      Exit;
    end;
    LibPathUtf8 := OpenAL64WideToUtf8(LibPathW);
    if UsedSystemFallback then
      DiagLog('AUDIO', 'Warning: win64\OpenAL32.dll missing, using fallback DLL: ' + LibPathUtf8);

    { Ensure OpenAL Soft reads alsoft.ini next to the resolved 64-bit OpenAL DLL
      using Unicode env APIs so Cyrillic install paths work reliably. }
    LibDirW := OpenAL64ExtractDirW(LibPathW);
    ConfPathW := LibDirW + 'alsoft.ini';
    if not UsedSystemFallback then
      OpenAL64WriteConfigW(ConfPathW);
    if (GetEnvironmentVariableW(PWideChar(UnicodeString('ALSOFT_CONF')), nil, 0) = 0) and
       OpenAL64FileExistsW(ConfPathW) then
      SetEnvironmentVariableW(PWideChar(UnicodeString('ALSOFT_CONF')), PWideChar(ConfPathW));

    PrevErrMode := SetErrorMode(SEM_FAILCRITICALERRORS or SEM_NOOPENFILEERRORBOX);
    PreloadAL := 0;
    try
      { Preload via Unicode LoadLibraryExW so openal.pas LoadLibraryA binds to the
        exact loaded module even when the install directory contains non-ASCII characters. }
      PreloadAL := LoadLibraryExW(PWideChar(LibPathW), 0, OAL64_LOAD_WITH_ALTERED_SEARCH_PATH);
      if PreloadAL = 0 then
      begin
        LastErr := GetLastError;
        DiagSetAudioStatus(False, False, LibPathUtf8, '',
          'LoadLibraryExW failed (err=' + AnsiString(IntToStr(LastErr)) + ')', 0);
        DiagLog('AUDIO', 'LoadLibraryExW failed for ' + LibPathUtf8 +
          ' (err=' + AnsiString(IntToStr(LastErr)) + ')');
        Exit;
      end;
      InitOk := InitOpenAL(OpenAL64ExtractBaseNameAscii(LibPathW));
    finally
      if PreloadAL <> 0 then
        FreeLibrary(PreloadAL);
      SetErrorMode(PrevErrMode);
    end;
    if not InitOk then
    begin
      DiagSetAudioStatus(False, False, LibPathUtf8, '', 'InitOpenAL failed', 0);
      DiagLog('AUDIO', 'InitOpenAL failed for ' + LibPathUtf8);
      Exit;
    end;
    {$ELSE}
    if not InitOpenAL(callibname) then Exit;
    {$ENDIF}
    if (not Assigned(alcOpenDevice)) or (not Assigned(alcCreateContext)) or
       (not Assigned(alcMakeContextCurrent)) or (not Assigned(alcGetCurrentContext)) or
       (not Assigned(alGenSources)) or (not Assigned(alDeleteSources)) or
       (not Assigned(alGetError)) or (not Assigned(alDistanceModel)) then
    begin
      {$IFNDEF LINUX}
      DiagSetAudioStatus(False, False, LibPathUtf8, '', 'Missing required OpenAL exports', 0);
      DiagLog('AUDIO', 'OpenAL init failed: missing required AL/ALC exports in ' + LibPathUtf8);
      {$ENDIF}
      Exit;
    end;
    {$ELSE}
    if not InitOpenAL({$IFDEF LINUX}callibname{$ELSE}'openal32.dll'{$ENDIF}) then Exit;
    {$ENDIF}
    Arguments[0] := nil;
    alutInit(nil, Arguments);
    {$IFDEF CPUX86_64}
    if alcGetCurrentContext() = nil then
    begin
      {$IFNDEF LINUX}
      DiagSetAudioStatus(False, False, LibPathUtf8, '', 'alcOpenDevice / alcCreateContext failed', 0);
      DiagLog('AUDIO', 'OpenAL init failed: alcGetCurrentContext returned nil');
      {$ENDIF}
      Exit;
    end;
    {$ENDIF}
    CheckOpenALError;
    alDistanceModel(AL_INVERSE_DISTANCE);
    CheckOpenALError;
    ReadOpenALExtensions;
    {$IFDEF CPUX86_64}
    { Probe actual OpenAL driver source limit and clamp MaxChannels safely }
    TargetChannels := FMaxChannels;
    if TargetChannels < 1 then TargetChannels := 1;
    if TargetChannels > 256 then TargetChannels := 256;
    SetLength(ProbeList, TargetChannels);
    ProbedSources := 0;
    ClearOpenALError;
    while ProbedSources < TargetChannels do
    begin
      ProbeSrc := 0;
      alGenSources(1, @ProbeSrc);
      if (alGetError <> 0) or (ProbeSrc = 0) then
        Break;
      ProbeList[ProbedSources] := ProbeSrc;
      Inc(ProbedSources);
    end;
    if ProbedSources > 0 then
    begin
      alDeleteSources(ProbedSources, @ProbeList[0]);
      ClearOpenALError;
    end;
    if ProbedSources < 1 then
      ProbedSources := 1;
    if ProbedSources < FMaxChannels then
      SetMaxChannels(ProbedSources);
    {$ENDIF}
    FVorbisExtension := Assigned(alIsExtensionPresent) and alIsExtensionPresent('AL_EXT_vorbis');
    FEAX := Assigned(alIsExtensionPresent) and alIsExtensionPresent('EAX2.0');
    FOpenALActive := True;
    NotifyMasterVolumeChange;
    Notify3DFactorsChanged;
    if FEnvironment <> seDefault then
      NotifyEnvironmentChanged;
    if IsOggVorbisExists and not IsOggVorbisLoaded then
    {$IFDEF CPUX86_64}{$IFNDEF LINUX}
    begin
      OggPathW := OpenAL64ResolveNativeDllW('ogg.dll');
      VorbisPathW := OpenAL64ResolveNativeDllW('vorbis.dll');
      VorbisFilePathW := OpenAL64ResolveNativeDllW('vorbisfile.dll');
      FVorbisDecoder := False;
      if (OggPathW <> '') and (VorbisPathW <> '') and (VorbisFilePathW <> '') then
      begin
        hOgg := 0;
        hVorbis := 0;
        hVorbisFile := 0;
        PrevErrMode := SetErrorMode(SEM_FAILCRITICALERRORS or SEM_NOOPENFILEERRORBOX);
        try
          hOgg := LoadLibraryExW(PWideChar(OggPathW), 0, OAL64_LOAD_WITH_ALTERED_SEARCH_PATH);
          if hOgg <> 0 then
            hVorbis := LoadLibraryExW(PWideChar(VorbisPathW), 0, OAL64_LOAD_WITH_ALTERED_SEARCH_PATH);
          if hVorbis <> 0 then
            hVorbisFile := LoadLibraryExW(PWideChar(VorbisFilePathW), 0, OAL64_LOAD_WITH_ALTERED_SEARCH_PATH);
          if (hOgg <> 0) and (hVorbis <> 0) and (hVorbisFile <> 0) then
            FVorbisDecoder := InitOgg('ogg.dll') and InitVorbis('vorbis.dll') and InitVorbisFile('vorbisfile.dll');
        finally
          if hVorbisFile <> 0 then FreeLibrary(hVorbisFile);
          if hVorbis <> 0 then FreeLibrary(hVorbis);
          if hOgg <> 0 then FreeLibrary(hOgg);
          SetErrorMode(PrevErrMode);
        end;
      end;
      if not FVorbisDecoder then
        DiagLog('AUDIO', 'Warning: failed to initialize 64-bit Ogg/Vorbis decoder DLLs');
    end
    {$ELSE}
      FVorbisDecoder := InitOggVorbis
    {$ENDIF}{$ELSE}
      FVorbisDecoder := InitOggVorbis
    {$ENDIF}
    else
      FVorbisDecoder := IsOggVorbisLoaded;
    {$IFDEF CPUX86_64}{$IFNDEF LINUX}
    Ctx := alcGetCurrentContext();
    if (Ctx <> nil) and Assigned(alcGetContextsDevice) and Assigned(alcGetString) then
    begin
      Dev := alcGetContextsDevice(Ctx);
      if Dev <> nil then
      begin
        DevStrP := alcGetString(Dev, OAL64_ALC_DEVICE_SPECIFIER);
        if DevStrP <> nil then
          DevName := AnsiString(DevStrP);
      end;
    end;
    DiagSetAudioStatus(True, FVorbisDecoder, LibPathUtf8, DevName, '', FMaxChannels);
    DiagLog('AUDIO', 'OpenAL ready: dll=' + LibPathUtf8 +
      ', device=' + DevName +
      ', channels=' + AnsiString(IntToStr(FMaxChannels)) +
      ', vorbis=' + AnsiString(BoolToStr(FVorbisDecoder, True)));
    {$ENDIF}{$ENDIF}
    Result := True;
  except
    {$IFDEF CPUX86_64}
    {$IFNDEF LINUX}
    on E: Exception do
    begin
      DiagSetAudioStatus(False, False, LibPathUtf8, DevName,
        'Exception: ' + AnsiString(E.Message), 0);
      DiagLog('AUDIO', 'OpenAL DoActivate exception: ' + AnsiString(E.Message));
      Result := False;
      FOpenALActive := False;
    end;
    {$ELSE}
    Result := False;
    FOpenALActive := False;
    {$ENDIF}
    {$ELSE}
    Result := False;
    FOpenALActive := False;
    {$ENDIF}
  end;
end;
{ @end $57119C }

{$IFDEF FPC}
{ Close the OpenAL context and device before ExitProcess. OpenAL Soft calls
  abort() while the DLL unloads if its device (and the mixer thread that
  ExitProcess has already killed) is still open, so every normal exit ended in
  a WER crash report. Safe to call when sound was never started or was already
  shut down. }
procedure OpenALShutdownForExit;
var
  Ctx: PALCcontext;
  Dev: PALCdevice;
begin
  try
    if not Assigned(alcGetCurrentContext) then
      Exit;
    Ctx := alcGetCurrentContext();
    if Ctx = nil then
      Exit;
    Dev := nil;
    if Assigned(alcGetContextsDevice) then
      Dev := alcGetContextsDevice(Ctx);
    if Assigned(alcMakeContextCurrent) then
      alcMakeContextCurrent(nil);
    if Assigned(alcDestroyContext) then
      alcDestroyContext(Ctx);
    if (Dev <> nil) and Assigned(alcCloseDevice) then
      alcCloseDevice(Dev);
  except
  end;
end;
{$ENDIF}

{ @routine $5712F4 TOSWSMOpenAL_DoDeactivate }
procedure TOSWSMOpenAL.DoDeactivate;
{$IFDEF CPUX86_64}
var
  Ctx: PALCcontext;
  Dev: PALCdevice;
{$ENDIF}
begin
  try
    FOpenALActive := False;
    {$IFDEF CPUX86_64}
    if Assigned(alcGetCurrentContext) then
    begin
      Ctx := alcGetCurrentContext();
      if Ctx <> nil then
      begin
        Dev := nil;
        if Assigned(alcGetContextsDevice) then
          Dev := alcGetContextsDevice(Ctx);
        if Assigned(alcMakeContextCurrent) then
          alcMakeContextCurrent(nil);
        if Assigned(alcDestroyContext) then
          alcDestroyContext(Ctx);
        if (Dev <> nil) and Assigned(alcCloseDevice) then
          alcCloseDevice(Dev);
      end;
    end;
    if IsOggVorbisLoaded then
      FreeOggVorbis;
    {$ELSE}
    alutExit;
    FreeOggVorbis;
    {$ENDIF}
  except
  end;
end;
{ @end $5712F4 }

{ @routine $571334 TOSWSMOpenAL_NotifyMasterVolumeChange }
procedure TOSWSMOpenAL.NotifyMasterVolumeChange;
begin
  if FOpenALActive then
    alListenerf(AL_GAIN, FMasterVolume);
end;
{ @end $571334 }

{ @routine $571354 TOSWSMOpenAL_Notify3DFactorsChanged }
procedure TOSWSMOpenAL.Notify3DFactorsChanged;
begin
  if FOpenALActive then
    alDopplerFactor(FDopplerFactor);
end;
{ @end $571354 }

{ @routine $57136C TOSWSMOpenAL_NotifyEnvironmentChanged }
procedure TOSWSMOpenAL.NotifyEnvironmentChanged;
begin
  if FOpenALActive then
    if EAXSupported then
    begin
      { No environment parameters are sent to EAX. }
    end;
end;
{ @end $57136C }

{ @routine $571384 TOSWSMOpenAL_UpdateSources }
procedure TOSWSMOpenAL.UpdateSources;
var
  Position, Direction, Up, Velocity: TVector;
  Orientation: array[0..5] of Single;
begin
  {$IFDEF CPUX86_64}
  if not FOpenALActive then
  begin
    inherited UpdateSources;
    Exit;
  end;
  {$ENDIF}
  ListenerCoordinates(Position, Velocity, Direction, Up);
  VectorToOpenALVector(Position, Position);
  VectorToOpenALVector(Velocity, Velocity);
  VectorToOpenALVector(Direction, Direction);
  VectorToOpenALVector(Up, Up);
  alListenerfv(AL_POSITION, openal.PALFloat(@Position));
  alListenerfv(AL_VELOCITY, openal.PALFloat(@Velocity));
  Orientation[0] := Direction[0];
  Orientation[1] := Direction[1];
  Orientation[2] := Direction[2];
  Orientation[3] := Up[0];
  Orientation[4] := Up[1];
  Orientation[5] := Up[2];
  alListenerfv(AL_ORIENTATION, openal.PALFloat(@Orientation));
  inherited UpdateSources;
end;
{ @end $571384 }

{ @routine $571450 TOSWSMOpenAL_CPUUsagePercent }
function TOSWSMOpenAL.CPUUsagePercent: Single;
begin
  Result := 0;
end;
{ @end $571450 }

{ @routine $57145C TOSWSMOpenAL_EAXSupported }
function TOSWSMOpenAL.EAXSupported: Boolean;
begin
  Result := FEAX;
end;
{ @end $57145C }

{ @routine $571464 TOSWSMOpenAL_OggSupported }
function TOSWSMOpenAL.OggSupported: Boolean;
begin
  Result := FVorbisExtension;
end;
{ @end $571464 }

{ @routine $57146C TOSWSMOpenAL_VorbisSupported }
function TOSWSMOpenAL.VorbisSupported: Boolean;
begin
  Result := FVorbisDecoder;
end;
{ @end $57146C }

{ @routine $571474 TOSWSMOpenAL_SizeOfStreamed }
function TOSWSMOpenAL.SizeOfStreamed: Integer;
begin
  Result := FStreamingThreshold;
end;
{ @end $571474 }

function TOSWSMOpenAL.GetDefaultFrequency(Source: TOSWBaseSoundSource): Integer;
begin
  Result := -1;
end;

{ @routine $57147C TOSWSMOpenAL_InitializeSample }
procedure TOSWSMOpenAL.InitializeSample(Sample: TOSWSoundSample);
var
  Data: TOSWOpenALSample;
begin
  if Assigned(Sample) then
  begin
    if Assigned(Sample.FDataSample) and (Sample.FDataSample is TOSWOpenALSample) then
      Data := TOSWOpenALSample(Sample.FDataSample)
    else
    begin
      Sample.SetDataSample(nil);
      Data := TOSWOpenALSample.Create;
      if not Data.LoadFromFile(Sample.FPath) then
      begin
        Data.Free;
        Exit;
      end;
      Sample.SetDataSample(Data);
    end;
  end;
end;
{ @end $57147C }

{ @routine $5714D8 TOSWSMOpenAL_IsValidSample }
function TOSWSMOpenAL.IsValidSample(Data: TOSWDataSampleBase): Boolean;
begin
  Result := Assigned(Data) and (Data is TOSWOpenALSample);
end;
{ @end $5714D8 }

{ @routine $5714F8 TOSWSMOpenAL_PrepareSource }
procedure TOSWSMOpenAL.PrepareSource(Emitter: TOSWBSoundEmitter);
var
  Sample: TOSWSoundSample;
  Data: TOSWOpenALSample;
  Source: Integer;
begin
  {$IFDEF CPUX86_64}
  if (not FOpenALActive) or (Emitter = nil) or (Emitter.FSource = nil) then Exit;
  {$ENDIF}
  Sample := Emitter.FSource.Sample;
  if Assigned(Sample) then
  begin
    if not Assigned(Sample.FDataSample) or not (Sample.FDataSample is TOSWOpenALSample) then Exit;
    ReleaseSource(Emitter);
    Data := TOSWOpenALSample(Sample.FDataSample);
    {$IFDEF CPUX86_64}
    Source := 0;
    ClearOpenALError;
    alGenSources(1, openal.PALUInt(@Source));
    if (alGetError <> 0) or (Source = 0) then
    begin
      { Hardware/driver source cap reached: clamp MaxChannels safely and skip without crashing }
      if (FActiveEmitters <> nil) and (FActiveEmitters.Count > 0) and
         (FActiveEmitters.Count < FMaxChannels) then
        SetMaxChannels(FActiveEmitters.Count);
      Exit;
    end;
    {$ELSE}
    alGenSources(1, openal.PALUInt(@Source));
    CheckOpenALError;
    {$ENDIF}
    {$IFDEF CPUX86_64}
    { Mute source before starting playback so OpenAL Soft's async WASAPI mixer thread
      cannot emit a 1-quantum full-volume click/pop before UpdateSource sets real gain. }
    alSourcef(Source, AL_GAIN, 0);
    {$ENDIF}
    if Data.IsStreamed then
    begin
      Data.FVorbis.Play(Source);
      CheckOpenALError;
    end
    else
    begin
      alSourcei(Source, AL_BUFFER, Data.FBuffer);
      CheckOpenALError;
      alSourcePlay(Source);
      CheckOpenALError;
    end;
    {$IFNDEF CPUX86_64}
    alSourcef(Source, AL_GAIN, 0);
    {$ENDIF}
    OnPrepareSource(Emitter, Source);
  end;
end;
{ @end $5714F8 }

{ @routine $5715D0 TOSWSMOpenAL_ReleaseSource }
procedure TOSWSMOpenAL.ReleaseSource(Emitter: TOSWBSoundEmitter);
{$IFDEF CPUX86_64}
var
  SourceId: TALuint;
{$ENDIF}
begin
  if Emitter.FChannel <> 0 then
  begin
    {$IFDEF CPUX86_64}
    if FOpenALActive then
    begin
      if Emitter.IsStreamed then
        TOSWOpenALSample(Emitter.DataSample).FVorbis.DeleteSource(TALuint(Emitter.FChannel))
      else
      begin
        SourceId := TALuint(Emitter.FChannel);
        if Assigned(alSourceStop) then
          alSourceStop(SourceId);
        if Assigned(alDeleteSources) then
          alDeleteSources(1, @SourceId);
      end;
    end;
    {$ELSE}
    if Emitter.IsStreamed then
      TOSWOpenALSample(Emitter.DataSample).FVorbis.DeleteSource(Emitter.FChannel)
    else
    begin
      alSourceStop(Emitter.FChannel);
      alDeleteSources(1, @Emitter.FChannel);
    end;
    {$ENDIF}
    OnReleaseSource(Emitter);
  end;
end;
{ @end $5715D0 }

{ @routine $571628 TOSWSMOpenAL_ChangeSource }
procedure TOSWSMOpenAL.ChangeSource(Emitter: TOSWBSoundEmitter);
begin
  {$IFDEF CPUX86_64}
  if (not FOpenALActive) or (Emitter = nil) or (Emitter.FChannel = 0) then Exit;
  {$ENDIF}
  if Emitter.IsStreamed then
  begin
    alSourcei(Emitter.FChannel, AL_LOOPING, 0);
    TOSWOpenALSample(Emitter.DataSample).FVorbis.FLooping := Emitter.FSource.FLoops > 1;
  end
  else
    alSourcei(Emitter.FChannel, AL_LOOPING, Ord(Emitter.FSource.FLoops > 1));
end;
{ @end $571628 }

{ @routine $571690 TOSWSMOpenAL_UpdateSource }
procedure TOSWSMOpenAL.UpdateSource(Emitter: TOSWBSoundEmitter);
var
  Distance: Single;
  Volume, SourceState: Integer;
  Position, Direction, Difference: TVector;
begin
  {$IFDEF CPUX86_64}
  if (not FOpenALActive) or (Emitter = nil) or (Emitter.FChannel = 0) then
  begin
    if Emitter <> nil then DoShutDownSource(Emitter);
    Exit;
  end;
  SourceState := AL_STOPPED;
  {$ENDIF}
  ClearOpenALError;
  alGetSourcei(Emitter.FChannel, AL_SOURCE_STATE, @SourceState);
  if SourceState = AL_PLAYING then
  begin
    Emitter.DoStream;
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
      Direction := Emitter.OwnerBaseSceneObject.GetAbsoluteDirection;
    end
    else
    begin
      Position := NullHmgPoint;
      Direction := NullHmgPoint;
    end;
    VectorToOpenALVector(Position, Position);
    VectorToOpenALVector(Direction, Direction);
    Emitter.UpdateVolume(FListenerHandle.GetAbsolutePosition, Volume);
    alSourcefv(Emitter.FChannel, AL_POSITION, @Position);
    CheckOpenALError;
    alSourcefv(Emitter.FChannel, AL_DIRECTION, @Direction);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_ROLLOFF_FACTOR, 1);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_PITCH, 1);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_REFERENCE_DISTANCE, Emitter.FSource.FMinDist);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_MAX_DISTANCE, Emitter.FSource.FMaxDist);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_CONE_INNER_ANGLE, Emitter.FSource.FInsideConeAngle);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_CONE_OUTER_ANGLE, Emitter.FSource.FOutsideConeAngle);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_CONE_OUTER_GAIN, Emitter.FSource.FConeOutsideVolume);
    CheckOpenALError;
    alSourcef(Emitter.FChannel, AL_GAIN, Volume / 255);
    CheckOpenALError;
  end
  else if Emitter.IsStreamed then
  begin
    if (Emitter.FSource.FLoops > 1) or
       not TOSWOpenALSample(Emitter.DataSample).FVorbis.EndOfStream then
    begin
      if Emitter.DoStream then
        alSourcePlay(Emitter.FChannel)
      else
        DoShutDownSource(Emitter);
    end
    else
      DoShutDownSource(Emitter);
  end
  else
    DoShutDownSource(Emitter);
end;
{ @end $571690 }

{ @routine $5719E4 TOSWSMOpenAL_SetSourcePosition }
procedure TOSWSMOpenAL.SetSourcePosition(Emitter: TOSWBSoundEmitter; Offset: Integer);
begin
end;
{ @end $5719E4 }

{ @routine $5719E8 TOSWSMOpenAL_GetSourcePosition }
function TOSWSMOpenAL.GetSourcePosition(Emitter: TOSWBSoundEmitter): Integer;
begin
  if Emitter.IsStreamed then
    Result := Integer(TOSWOpenALSample(Emitter.DataSample).FVorbis.FVorbisFile.offset)
  else
    Result := 0;
end;
{ @end $5719E8 }

{ @routine $571A0C TOSWSMOpenAL_GetSourceLength }
function TOSWSMOpenAL.GetSourceLength(Emitter: TOSWBSoundEmitter): Integer;
begin
  if Emitter.IsStreamed then
    Result := Integer(TOSWOpenALSample(Emitter.DataSample).FVorbis.FVorbisFile.end_v)
  else
    Result := 0;
end;
{ @end $571A0C }

{ @routine $571A30 TOSWOpenALSample_Create }
constructor TOSWOpenALSample.Create;
begin
  inherited Create;
  FBuffer := 0;
end;
{ @end $571A30 }

{ @routine $571A6C TOSWOpenALSample_Destroy }
destructor TOSWOpenALSample.Destroy;
begin
  FreeSample;
  inherited Destroy;
end;
{ @end $571A6C }

{ @routine $571A98 TOSWOpenALSample_IsStreamed }
function TOSWOpenALSample.IsStreamed: Boolean;
begin
  Result := Assigned(FVorbis) and FVorbis.FStreaming;
end;
{ @end $571A98 }

{ @routine $571AB0 TOSWOpenALSample_DoStream }
function TOSWOpenALSample.DoStream(Channel: Integer): Boolean;
begin
  Result := Assigned(FVorbis) and FVorbis.FStreaming and FVorbis.UpdateSource(Channel);
end;
{ @end $571AB0 }

{ @routine $571AE0 TOSWOpenALSample_FreeSample }
procedure TOSWOpenALSample.FreeSample;
{$IFDEF CPUX86_64}
var
  BufId: TALuint;
{$ENDIF}
begin
  if FBuffer <> 0 then
  {$IFDEF CPUX86_64}
  begin
    if Assigned(alDeleteBuffers) then
    begin
      BufId := TALuint(FBuffer);
      alDeleteBuffers(1, @BufId);
    end;
  end;
  {$ELSE}
    alDeleteBuffers(1, @FBuffer);
  {$ENDIF}
  FBuffer := 0;
  if Assigned(FVorbis) then
    FreeAndNil(FVorbis);
end;
{ @end $571AE0 }

{ @routine $571B10 TOSWOpenALSample_LoadFromFile }
function TOSWOpenALSample.LoadFromFile(FileName: AnsiString): Boolean;
type
  TSoundDecoderClass = class of TOSWSoundFile;
var
  Sound: TOSWSoundFile;
  Codec: TSoundDecoderClass;
begin
  try
    Result := False;
    FreeSample;
    Codec := TSoundDecoderClass(GetOSWSoundFileFormats.FindExt(ExtractFileExt(FileName)));
    if Codec = nil then Exit;
    if (Codec = TOSWOGGFile) and ActiveSoundManager.VorbisSupported then
    begin
      Codec := TOSWOGGVorbisFile;
      Sound := Codec.Create(nil);
      TOSWOGGVorbisFile(Sound).ReadHeadFromFile(FileName);
      if (ActiveSoundManager.SizeOfStreamed > 0) and
         (Sound.LengthInBytes > ActiveSoundManager.SizeOfStreamed) then
      begin
        FVorbis := TOSWOGGVorbisFile(Sound);
        Sampling.Assign(FVorbis.Sampling);
        FVorbis.FStreaming := True;
        FVorbis.CreateBuffers;
      end
      else
      begin
        if Sound.LengthInBytes > 0 then
        begin
          Sampling.Assign(Sound.Sampling);
          with TOSWOGGVorbisFile(Sound) do
          begin
            ReadPCMFromStream(0);
            alGenBuffers(1, openal.PALUInt(@FBuffer));
            CheckOpenALError;
            {$IFDEF CPUX86_64}
            if FBuffer <> 0 then
            begin
              alBufferData(FBuffer, FFormat, Sound.PCMData, Sound.LengthInBytes, Self.Sampling.Frequency);
              CheckOpenALError;
            end;
            {$ELSE}
            alBufferData(FBuffer, FFormat, Sound.PCMData, Sound.LengthInBytes, Self.Sampling.Frequency);
            CheckOpenALError;
            {$ENDIF}
          end;
          Sound.Free;
        end
        else
          Sound.Free;
      end;
      Result := (FBuffer <> 0) or (Assigned(FVorbis) and (FVorbis.FBuffers[0] <> 0));
    end
    else
    begin
      Sound := Codec.Create(nil);
      Sound.LoadFromFile(FileName);
      if Sound.WAVDataSize > 0 then
      begin
        Sampling.Assign(Sound.Sampling);
        alGenBuffers(1, openal.PALUInt(@FBuffer));
        CheckOpenALError;
        {$IFDEF CPUX86_64}
        if FBuffer <> 0 then
        begin
        {$ENDIF}
        if Codec = TOSWOGGFile then
        begin
          if ActiveSoundManager.OggSupported then
            alBufferData(FBuffer, AL_FORMAT_VORBIS_EXT, Sound.WAVData, Sound.WAVDataSize,
              Sound.Sampling.Frequency);
        end
        else
          alBufferData(FBuffer, GetALFormat(Sound.Sampling), Sound.PCMData, Sound.LengthInBytes,
            Sound.Sampling.Frequency);
        CheckOpenALError;
        {$IFDEF CPUX86_64}
        end;
        {$ENDIF}
      end;
      Result := FBuffer <> 0;
      Sound.Free;
    end;
  except
  end;
end;
{ @end $571B10 }

{ @routine $571DAC TOSWOGGVorbisFile_Create }
constructor TOSWOGGVorbisFile.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FLoadToMemory := True;
end;
{ @end $571DAC }

{ @routine $571DE8 TOSWOGGVorbisFile_Destroy }
destructor TOSWOGGVorbisFile.Destroy;
begin
  Release;
  inherited Destroy;
end;
{ @end $571DE8 }

{ @routine $571E14 TOSWOGGVorbisFile_CreateCopy }
function TOSWOGGVorbisFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Assigned(Result) then
    with TOSWOGGVorbisFile(Result) do
    begin
      FLoadToMemory := Self.FLoadToMemory;
      FStreaming := Self.FStreaming;
      FFormat := Self.FFormat;
      FDataOffset := Self.FDataOffset;
      if Self.FResourceName <> '' then
        LoadFromFile(Self.FResourceName);
    end;
end;
{ @end $571E14 }

{ @routine $571E64 TOSWOGGVorbisFile_Capabilities }
class function TOSWOGGVorbisFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;
{ @end $571E64 }

{ @routine $571E70 TOSWOGGVorbisFile_LoadFromFile }
procedure TOSWOGGVorbisFile.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Release;
  FResourceName := ExtractFileName(FileName);
  Stream := CreateFileStream(FileName, 0, FLoadToMemory);
  try
    LoadFromStream(Stream);
  finally
    if FStream = nil then
      Stream.Free
    else
      FOwnsStream := True;
  end;
end;
{ @end $571E70 }

{ @routine $571F34 TOSWOGGVorbisFile_SaveToFile }
procedure TOSWOGGVorbisFile.SaveToFile(const FileName: AnsiString);
begin
end;
{ @end $571F34 }

{ @routine $571F38 TOSWOGGVorbisFile_LoadFromStream }
procedure TOSWOGGVorbisFile.LoadFromStream(Stream: TStream);
begin
  if ReadHeadFromStream(Stream) then
    ReadPCMFromStream(0);
end;
{ @end $571F38 }

{ @routine $571F58 TOSWOGGVorbisFile_WAVData }
function TOSWOGGVorbisFile.WAVData: Pointer;
begin
  if Assigned(FStream) and (FStream is TCustomMemoryStream) then
    Result := TCustomMemoryStream(FStream).Memory
  else
    Result := nil;
end;
{ @end $571F58 }

{ @routine $571F80 TOSWOGGVorbisFile_WAVDataSize }
function TOSWOGGVorbisFile.WAVDataSize: Integer;
begin
  if Assigned(FStream) and (FStream is TCustomMemoryStream) then
    Result := {$IFDEF CPUX86_64}Integer(FStream.Size){$ELSE}FStream.Size{$ENDIF}
  else
    Result := 0;
end;
{ @end $571F80 }

{ @routine $571FAC TOSWOGGVorbisFile_PCMData }
function TOSWOGGVorbisFile.PCMData: Pointer;
begin
  Result := FPCMData;
end;
{ @end $571FAC }

{ @routine $571FB0 TOSWOGGVorbisFile_LengthInBytes }
function TOSWOGGVorbisFile.LengthInBytes: Integer;
begin
  if not FStreaming then
    Result := FPCMSize
  else
    Result := VorbisBufferSize;
end;
{ @end $571FB0 }

{ @routine $571FC4 TOSWOGGVorbisFile_ReadHeadFromFile }
function TOSWOGGVorbisFile.ReadHeadFromFile(const FileName: AnsiString): Boolean;
var
  Stream: TStream;
begin
  Release;
  FResourceName := ExtractFileName(FileName);
  Stream := CreateFileStream(FileName, 0, FLoadToMemory);
  try
    Result := ReadHeadFromStream(Stream);
  finally
    if FStream = nil then
      Stream.Free
    else
      FOwnsStream := True;
  end;
end;
{ @end $571FC4 }

{ @routine $57208C TOSWOGGVorbisFile_ReadHeadFromStream }
function TOSWOGGVorbisFile.ReadHeadFromStream(Stream: TStream): Boolean;
{$IFDEF CPUX86_64}
var
  InfoPtr: p_vorbis_info;
  CommentPtr: p_vorbis_comment;
{$ENDIF}
begin
  Release;
  {$IFDEF CPUX86_64}
  if (Stream = nil) or (not IsOggVorbisLoaded) or (not Assigned(ov_open_callbacks)) then
  begin
    Result := False;
    Exit;
  end;
  {$ENDIF}
  FStream := Stream;
  if ov_open_callbacks(FStream, FVorbisFile, nil, 0, ops_callbacks) = 0 then
  begin
    {$IFDEF CPUX86_64}
    InfoPtr := ov_info(FVorbisFile, -1);
    CommentPtr := ov_comment(FVorbisFile, -1);
    if InfoPtr = nil then
    begin
      Result := False;
      ov_clear(FVorbisFile);
      FStream := nil;
      Exit;
    end;
    FInfo := InfoPtr^;
    if CommentPtr <> nil then
      FComments := CommentPtr^
    else
      FillChar(FComments, SizeOf(FComments), 0);
    {$ELSE}
    FInfo := ov_info(FVorbisFile, -1)^;
    FComments := ov_comment(FVorbisFile, -1)^;
    {$ENDIF}
    if FInfo.Channels = 1 then FFormat := AL_FORMAT_MONO16
    else FFormat := AL_FORMAT_STEREO16;
    FPCMSize := {$IFDEF CPUX86_64}Integer(ov_pcm_total(FVorbisFile, -1) * FInfo.Channels * 2){$ELSE}ov_pcm_total(FVorbisFile, -1) * FInfo.Channels * 2{$ENDIF};
    Sampling.NbChannels := FInfo.Channels;
    Sampling.Frequency := FInfo.Rate;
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
{ @end $57208C }

{ @routine $572184 TOSWOGGVorbisFile_ReadPCMFromStream }
function TOSWOGGVorbisFile.ReadPCMFromStream(Buffer: Cardinal): Boolean;
begin
  Result := StreamBuffer(Buffer);
  if not FStreaming then
  begin
    ov_clear(FVorbisFile);
    if FOwnsStream then
    begin
      FOwnsStream := False;
      FreeAndNil(FStream);
    end
    else
      FStream := nil;
  end;
end;
{ @end $572184 }

{ @routine $5721CC TOSWOGGVorbisFile_Release }
procedure TOSWOGGVorbisFile.Release;
begin
  DeleteBuffers;
  if Assigned(FStream) then
  begin
    if IsOggVorbisLoaded then
      ov_clear(FVorbisFile);
    if FOwnsStream then
      FreeAndNil(FStream)
    else
      FStream := nil;
  end;
  if Assigned(FPCMData) then
  begin
    FreeMem(FPCMData);
    FPCMData := nil;
    FPCMSize := 0;
  end;
  FOwnsStream := False;
end;
{ @end $5721CC }

{ @routine $57222C TOSWOGGVorbisFile_CreateBuffers }
procedure TOSWOGGVorbisFile.CreateBuffers;
begin
  if FStreaming then
  begin
    alGenBuffers(2, openal.PALUInt(@FBuffers[0]));
    CheckOpenALError;
  end;
end;
{ @end $57222C }

{ @routine $572250 TOSWOGGVorbisFile_DeleteBuffers }
procedure TOSWOGGVorbisFile.DeleteBuffers;
begin
  if FBuffers[0] <> 0 then
  begin
    {$IFDEF CPUX86_64}
    if Assigned(alDeleteBuffers) then
      alDeleteBuffers(2, openal.PALUInt(@FBuffers[0]));
    {$ELSE}
    alDeleteBuffers(2, @FBuffers);
    {$ENDIF}
    FBuffers[0] := 0;
    FBuffers[1] := 0;
    CheckOpenALError;
  end;
end;
{ @end $572250 }

{ @routine $572288 TOSWOGGVorbisFile_DeleteSource }
procedure TOSWOGGVorbisFile.DeleteSource(Source: Cardinal);
begin
  if Source <> 0 then
  begin
    Stop(Source);
    EmptySource(Source);
    {$IFDEF CPUX86_64}
    if Assigned(alDeleteSources) then
      alDeleteSources(1, openal.PALUInt(@Source));
    {$ELSE}
    alDeleteSources(1, @Source);
    {$ENDIF}
    CheckOpenALError;
  end;
end;
{ @end $572288 }

{ @routine $5722C0 TOSWOGGVorbisFile_EmptySource }
procedure TOSWOGGVorbisFile.EmptySource(Source: Cardinal);
var
  Buffer, Count, Index: Integer;
begin
  if Source <> 0 then
  begin
    {$IFDEF CPUX86_64}
    Buffer := 0;
    Count := 0;
    {$ENDIF}
    alGetSourcei(Source, AL_BUFFERS_QUEUED, @Count);
    for Index := 0 to Count - 1 do
    begin
      alSourceUnqueueBuffers(Source, 1, openal.PALUInt(@Buffer));
      CheckOpenALError;
    end;
  end;
end;
{ @end $5722C0 }

{ @routine $57230C TOSWOGGVorbisFile_StreamBuffer }
function TOSWOGGVorbisFile.StreamBuffer(Buffer: Cardinal): Boolean;
var
  Size, Total, Count, Bitstream: Integer;
  {$IFDEF CPUX86_64}
  HoleRetries: Integer;
  {$ENDIF}
begin
  if not FStreaming then Size := FPCMSize
  else Size := VorbisBufferSize;
  {$IFDEF CPUX86_64}
  if Size <= 0 then
  begin
    Result := False;
    Exit;
  end;
  Bitstream := 0;
  HoleRetries := 0;
  {$ENDIF}
  if FPCMData = nil then
    GetMem(FPCMData, Size);
  Total := 0;
  while Total < Size do
  begin
    Count := ov_read(FVorbisFile, ({$IFDEF CPUX86_64}PAnsiChar(FPCMData) + PtrInt(Total){$ELSE}PChar(FPCMData) + Total{$ENDIF})^, Size - Total, 0, 2, 1, @Bitstream);
    if Count > 0 then
      Inc(Total, Count)
    else if Count < 0 then
    begin
      CheckOggVorbisError(Count);
      {$IFDEF CPUX86_64}
      if (Count = OV_HOLE) and (HoleRetries < 16) then
        Inc(HoleRetries)
      else
        Break;
      {$ENDIF}
    end
    else
      Break;
  end;
  {$IFDEF CPUX86_64}
  if (not FStreaming) and (Total < Size) then
  begin
    FillChar((PAnsiChar(FPCMData) + PtrInt(Total))^, Size - Total, 0);
    FPCMSize := Total;
  end;
  {$ENDIF}
  if Total = 0 then
    Result := False
  else
  begin
    if Buffer <> 0 then
    begin
      alBufferData(Buffer, FFormat, FPCMData, Total, FInfo.Rate);
      CheckOpenALError;
    end;
    Result := True;
  end;
end;
{ @end $57230C }

{ @routine $5723AC TOSWOGGVorbisFile_UpdateSource }
function TOSWOGGVorbisFile.UpdateSource(Source: Cardinal): Boolean;
var
  Buffer, Processed: Integer;
begin
  if Source <> 0 then
  begin
    Result := False;
    {$IFDEF CPUX86_64}
    Buffer := 0;
    Processed := 0;
    {$ENDIF}
    alGetSourcei(Source, AL_BUFFERS_PROCESSED, @Processed);
    while Processed > 0 do
    begin
      alSourceUnqueueBuffers(Source, 1, openal.PALUInt(@Buffer));
      CheckOpenALError;
      Result := StreamBuffer(Buffer);
      if Result then
      begin
        alSourceQueueBuffers(Source, 1, openal.PALUInt(@Buffer));
        CheckOpenALError;
      end
      else
      begin
        {$IFDEF CPUX86_64}
        ov_raw_seek(FVorbisFile, 0);
        if Looped(Source) then
        begin
          Result := StreamBuffer(Buffer);
          if Result then
          begin
            alSourceQueueBuffers(Source, 1, openal.PALUInt(@Buffer));
            CheckOpenALError;
          end;
        end
        else
        begin
          Stop(Source);
          FFinished := True;
        end;
        {$ELSE}
        ov_raw_seek(FVorbisFile, 0);
        alSourceQueueBuffers(Source, 1, openal.PALUInt(@Buffer));
        CheckOpenALError;
        if not Looped(Source) then
        begin
          Stop(Source);
          FFinished := True;
        end;
        {$ENDIF}
      end;
      Dec(Processed);
    end;
  end
  else
    Result := False;
end;
{ @end $5723AC }

{ @routine $572480 TOSWOGGVorbisFile_Play }
function TOSWOGGVorbisFile.Play(Source: Cardinal): Boolean;
begin
  if Source = 0 then
  begin
    Result := False;
    Exit;
  end;
  if not Stopped(Source) then
    Result := True
  else if not FStreaming then
  begin
    alSourcePlay(Source);
    Result := True;
  end
  else if not StreamBuffer(FBuffers[0]) then
    Result := False
  else if not StreamBuffer(FBuffers[1]) then
    Result := False
  else
  begin
    alSourceQueueBuffers(Source, 2, openal.PALUInt(@FBuffers[0]));
    alSourcePlay(Source);
    Result := True;
    FFinished := False;
  end;
end;
{ @end $572480 }

{ @routine $572510 TOSWOGGVorbisFile_Stop }
procedure TOSWOGGVorbisFile.Stop(Source: Cardinal);
begin
  if Source <> 0 then
  begin
    alSourceStop(Source);
    if FStreaming and not FLooping and (FVorbisFile.offset = FVorbisFile.end_v) then
    begin
      ov_raw_seek(FVorbisFile, 0);
      FFinished := True;
    end;
  end;
end;
{ @end $572510 }

procedure TOSWOGGVorbisFile.Pause(Source: Cardinal);
begin
  if Source <> 0 then alSourcePause(Source);
end;

function TOSWOGGVorbisFile.Playing(Source: Cardinal): Boolean;
var
  State: Integer;
begin
  {$IFDEF CPUX86_64}
  State := AL_STOPPED;
  {$ENDIF}
  if Source <> 0 then alGetSourcei(Source, AL_SOURCE_STATE, @State);
  Result := State = AL_PLAYING;
end;

{ @routine $572560 TOSWOGGVorbisFile_Stopped }
function TOSWOGGVorbisFile.Stopped(Source: Cardinal): Boolean;
var
  State: Integer;
begin
  {$IFDEF CPUX86_64}
  State := AL_STOPPED;
  {$ENDIF}
  if Source <> 0 then
    alGetSourcei(Source, AL_SOURCE_STATE, @State);
  Result := (State = AL_STOPPED) or (State = AL_INITIAL);
end;
{ @end $572560 }

function TOSWOGGVorbisFile.Paused(Source: Cardinal): Boolean;
var
  State: Integer;
begin
  {$IFDEF CPUX86_64}
  State := AL_STOPPED;
  {$ENDIF}
  if Source <> 0 then alGetSourcei(Source, AL_SOURCE_STATE, @State);
  Result := State = AL_PAUSED;
end;

{ @routine $572594 TOSWOGGVorbisFile_Looped }
function TOSWOGGVorbisFile.Looped(Source: Cardinal): Boolean;
var
  Value: Integer;
begin
  if FStreaming then
    Result := FLooping
  else if Source <> 0 then
  begin
    alGetSourcei(Source, AL_LOOPING, @Value);
    Result := Value <> 0;
  end
  else
    Result := False;
end;
{ @end $572594 }

{ @routine $5725CC TOSWOGGVorbisFile_EndOfStream }
function TOSWOGGVorbisFile.EndOfStream: Boolean;
begin
  Result := FFinished or (FVorbisFile.offset = FVorbisFile.end_v);
end;
{ @end $5725CC }

// @unit-initialization $572620
// @unit-finalization $5725F0
initialization
end.
