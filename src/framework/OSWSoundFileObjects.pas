unit OSWSoundFileObjects;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface

uses Classes, {$IFNDEF LINUX}MMSystem,{$ENDIF} OSWApplicationFileIO;

type
  TOSWSoundSampling = class(TPersistent) // @size $14
  public
    FOwner: TPersistent; // @offset $04
    FFrequency: Integer; // @offset $08
    FNbChannels: Integer; // @offset $0C
    FBitsPerSample: Integer; // @offset $10
    constructor Create(AOwner: TPersistent); // @addr $513064
    destructor Destroy; override; // @addr $5130B8
    procedure Assign(Source: TPersistent); override; // @addr $5130E0
    function GetOwner: TPersistent; override; // @addr $51311C @dmt -1
    function BytesPerSec: Integer; // @addr $513120
    function BytesPerSample: Integer; // @addr $513134
    {$IFNDEF LINUX}
    function WaveFormat: MMSystem.TWaveFormatEx; // @addr $51313C
    {$ENDIF}
  published
    property Frequency: Integer read FFrequency write FFrequency default 22050;
    property NbChannels: Integer read FNbChannels write FNbChannels default 1;
    property BitsPerSample: Integer read FBitsPerSample write FBitsPerSample default 8;
  end;

  TOSWSoundFile = class(TDataFile) // @size $10
  public
    FSampling: TOSWSoundSampling; // @offset $0C
    constructor Create(AOwner: TPersistent); override; // @addr $513178
    destructor Destroy; override; // @addr $5131C0
    procedure PlayOnWaveOut; virtual; // @addr $5131F0 @slot $2C
    function WAVData: Pointer; virtual; abstract; // @slot $30
    function WAVDataSize: Integer; virtual; abstract; // @slot $34
    function PCMData: Pointer; virtual; abstract; // @slot $38
    function LengthInBytes: Integer; virtual; abstract; // @slot $3C
    function LengthInSamples: Integer; // @addr $513210
    procedure SetSampling(const Value: TOSWSoundSampling); // @unbound
    function LengthInSec: Single; // @unbound
    property Sampling: TOSWSoundSampling read FSampling write SetSampling;
  end;

  TOSWSoundFileClass = class of TOSWSoundFile;

  TOSWWAVFile = class(TOSWSoundFile) // @size $30
  public
    {$IFNDEF LINUX}
    WaveFormat: TWaveFormatEx; // @offset $10
    PCMOffset: Integer; // @offset $24
    {$ENDIF}
    PCMSize: Integer; // @offset $28
    Data: array of Byte; // @offset $2C
    function CreateCopy(AOwner: TPersistent): TDataFile; override; // @addr $51323C
    class function Capabilities: TDataFileCapabilities; override; // @addr $513278
    procedure LoadFromStream(Stream: TStream); override; // @addr $513284
    procedure SaveToStream(Stream: TStream); override; // @addr $513430
    procedure PlayOnWaveOut; override; // @addr $51345C
    function WAVData: Pointer; override; // @addr $513474
    function WAVDataSize: Integer; override; // @addr $51348C
    function PCMData: Pointer; override; // @addr $513498
    function LengthInBytes: Integer; override; // @addr $5134B8
  end;

  TOSWMP3File = class(TOSWSoundFile) // @size $14
  public
    Data: array of Byte; // @offset $10
    function CreateCopy(AOwner: TPersistent): TDataFile; override; // @addr $5134BC
    class function Capabilities: TDataFileCapabilities; override; // @addr $5134E4
    procedure LoadFromStream(Stream: TStream); override; // @addr $5134F0
    procedure SaveToStream(Stream: TStream); override; // @addr $513538
    procedure PlayOnWaveOut; override; // @addr $513564
    function WAVData: Pointer; override; // @addr $513568
    function WAVDataSize: Integer; override; // @addr $513580
    function PCMData: Pointer; override; // @addr $51358C
    function LengthInBytes: Integer; override; // @addr $513590
  end;

  TOSWOGGFile = class(TOSWSoundFile) // @size $14
  public
    Data: array of Byte; // @offset $10
    function CreateCopy(AOwner: TPersistent): TDataFile; override; // @addr $513594
    class function Capabilities: TDataFileCapabilities; override; // @addr $5135BC
    procedure LoadFromStream(Stream: TStream); override; // @addr $5135C8
    procedure SaveToStream(Stream: TStream); override; // @addr $5136C0
    procedure PlayOnWaveOut; override; // @addr $5136EC
    function WAVData: Pointer; override; // @addr $5136F0
    function WAVDataSize: Integer; override; // @addr $513708
    function PCMData: Pointer; override; // @addr $513714
    function LengthInBytes: Integer; override; // @addr $513718
  end;

  TOSWSoundFileFormat = record // @size $10
    SoundFileClass: TOSWSoundFileClass; // @offset $00
    Extension: AnsiString; // @offset $04
    Description: AnsiString; // @offset $08
    DescResID: Integer; // @offset $0C
  end;
  PSoundFileFormat = ^TOSWSoundFileFormat;

  TOSWSoundFileFormatsList = class(TList) // @size $10
  public
    destructor Destroy; override; // @addr $51371C
    procedure Add(const Ext, Desc: AnsiString; DescID: Integer; AClass: TOSWSoundFileClass); // @addr $513768
    procedure Remove(AClass: TOSWSoundFileClass); // @unbound
    procedure BuildFilterStrings(SoundFileClass: TOSWSoundFileClass; var Descriptions, Filters: AnsiString); // @unbound
    function FindExt(Ext: AnsiString): TOSWSoundFileClass; // @addr $5137FC
  end;

function GetOSWSoundFileFormats: TOSWSoundFileFormatsList; // @addr $512F84

procedure UnregisterSoundFileClass(AClass: TOSWSoundFileClass); // @unbound
procedure RegisterSoundFileFormat(const Extension, Description: AnsiString; AClass: TOSWSoundFileClass); // @addr $512FA4

{$IFNDEF LINUX}
procedure WaveOutCallback(Handle: HWAVEOUT; MessageID: Cardinal; Instance, Param1, Param2: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Integer{$ENDIF}); stdcall; // @addr $512FCC

procedure PlayPCMOnWaveOut(Data: Pointer; ByteCount: Integer; Sampling: TOSWSoundSampling); // @addr $512FE8

{$ENDIF}

implementation

uses SysUtils, {$IFDEF FPC}RTLConsts{$ELSE}Consts{$ENDIF}{$IFNDEF LINUX}, Windows{$ENDIF};

type
  TRIFFChunkInfo = packed record // @size $08
    ID: Cardinal; // @offset $00
    Size: Longint; // @offset $04
  end;
  POggPageHeader = ^TOggPageHeader;
  TOggPageHeader = packed record // @size $1B
    CapturePattern: array[0..3] of AnsiChar; // @offset $00
    Version: Byte; // @offset $04
    HeaderType: Byte; // @offset $05
    GranulePosition: Int64; // @offset $06
    StreamSerial: Cardinal; // @offset $0E
    PageSequence: Cardinal; // @offset $12
    Checksum: Cardinal; // @offset $16
    SegmentCount: Byte; // @offset $1A
  end;
  POggPacketHeader = ^TOggPacketHeader;
  TOggPacketHeader = packed record // @size $10
    Kind: Byte; // @offset $00
    Signature: array[1..6] of AnsiChar; // @offset $01
    Version: Cardinal; // @offset $07
    Channels: Byte; // @offset $0B
    SampleRate: Cardinal; // @offset $0C
  end;

var
  vSoundFileFormats: TOSWSoundFileFormatsList; // @addr $902F2C

{ @routine $512F84 GetOSWSoundFileFormats }
function GetOSWSoundFileFormats: TOSWSoundFileFormatsList;
begin
  if not Assigned(vSoundFileFormats) then vSoundFileFormats := TOSWSoundFileFormatsList.Create;
  Result := vSoundFileFormats;
end;
{ @end $512F84 }

{ @routine $512FA4 RegisterSoundFileFormat }
procedure RegisterSoundFileFormat(const Extension, Description: AnsiString; AClass: TOSWSoundFileClass);
begin
  Classes.RegisterClass(AClass);
  GetOSWSoundFileFormats.Add(Extension, Description, 0, AClass);
end;
{ @end $512FA4 }

procedure UnregisterSoundFileClass(AClass: TOSWSoundFileClass);
begin
  if Assigned(vSoundFileFormats) then vSoundFileFormats.Remove(AClass);
end;

{$IFNDEF LINUX}
{ @routine $512FCC WaveOutCallback }
procedure WaveOutCallback(Handle: HWAVEOUT; MessageID: Cardinal; Instance, Param1, Param2: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Integer{$ENDIF}); stdcall;
begin
  if MessageID = WOM_DONE then waveOutClose(Handle);
end;
{ @end $512FCC }

{ @routine $512FE8 PlayPCMOnWaveOut }
procedure PlayPCMOnWaveOut(Data: Pointer; ByteCount: Integer; Sampling: TOSWSoundSampling);
var
  Format: MMSystem.TWaveFormatEx;
  Handle: HWAVEOUT;
  Header: TWaveHdr;
begin
  Format := Sampling.WaveFormat;
  Handle := 0;
  {$IFDEF CPUX86_64}
  if waveOutOpen(@Handle, WAVE_MAPPER, @Format, PtrUInt(@WaveOutCallback), 0, CALLBACK_FUNCTION) <> MMSYSERR_NOERROR then
    Exit;
  {$ELSE}
  if waveOutOpen(@Handle, WAVE_MAPPER, @Format, Cardinal(@WaveOutCallback), 0, CALLBACK_FUNCTION) <> MMSYSERR_NOERROR then
    Exit;
  {$ENDIF}
  FillChar(Header, SizeOf(Header), 0);
  Header.dwBufferLength := ByteCount;
  Header.lpData := Data;
  Header.dwFlags := 0;
  Header.dwLoops := 1;
  Header.lpNext := nil;
  waveOutPrepareHeader(Handle, @Header, SizeOf(Header));
  waveOutWrite(Handle, @Header, SizeOf(Header));
end;
{ @end $512FE8 }
{$ENDIF}

{ @routine $513064 TOSWSoundSampling_Create }
constructor TOSWSoundSampling.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  Frequency := 22050;
  NbChannels := 1;
  BitsPerSample := 8;
end;
{ @end $513064 }

{ @routine $5130B8 TOSWSoundSampling_Destroy }
destructor TOSWSoundSampling.Destroy;
begin
  inherited Destroy;
end;
{ @end $5130B8 }

{ @routine $5130E0 TOSWSoundSampling_Assign }
procedure TOSWSoundSampling.Assign(Source: TPersistent);
begin
  if Source is TOSWSoundSampling then
  begin
    Frequency := TOSWSoundSampling(Source).Frequency;
    NbChannels := TOSWSoundSampling(Source).NbChannels;
    BitsPerSample := TOSWSoundSampling(Source).BitsPerSample;
  end
  else inherited Assign(Source);
end;
{ @end $5130E0 }

{ @routine $51311C TOSWSoundSampling_GetOwner }
function TOSWSoundSampling.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $51311C }

{ @routine $513120 TOSWSoundSampling_BytesPerSec }
function TOSWSoundSampling.BytesPerSec: Integer;
begin
  Result := (Frequency * BitsPerSample * NbChannels) shr 3;
end;
{ @end $513120 }

{ @routine $513134 TOSWSoundSampling_BytesPerSample }
function TOSWSoundSampling.BytesPerSample: Integer;
begin
  Result := BitsPerSample shr 3;
end;
{ @end $513134 }

{$IFNDEF LINUX}
{ @routine $51313C TOSWSoundSampling_WaveFormat }
function TOSWSoundSampling.WaveFormat: MMSystem.TWaveFormatEx;
var
  BlockAlign: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.nSamplesPerSec := Frequency;
  Result.nChannels := NbChannels;
  Result.wFormatTag := WAVE_FORMAT_PCM;
  Result.nAvgBytesPerSec := BytesPerSec;
  Result.wBitsPerSample := BitsPerSample;
  BlockAlign := (BitsPerSample * NbChannels) shr 3;
  if BlockAlign < 1 then BlockAlign := 1;
  Result.nBlockAlign := BlockAlign;
  Result.cbSize := 0;
end;
{ @end $51313C }
{$ENDIF}

{ @routine $513178 TOSWSoundFile_Create }
constructor TOSWSoundFile.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FSampling := TOSWSoundSampling.Create(Self);
end;
{ @end $513178 }

{ @routine $5131C0 TOSWSoundFile_Destroy }
destructor TOSWSoundFile.Destroy;
begin
  Sampling.Free;
  inherited Destroy;
end;
{ @end $5131C0 }

procedure TOSWSoundFile.SetSampling(const Value: TOSWSoundSampling);
begin
  FSampling.Assign(Value);
end;

{ @routine $5131F0 TOSWSoundFile_PlayOnWaveOut }
procedure TOSWSoundFile.PlayOnWaveOut;
begin
  {$IFNDEF LINUX}
  PlayPCMOnWaveOut(PCMData, LengthInBytes, Sampling);
  {$ENDIF}
end;
{ @end $5131F0 }

{ @routine $513210 TOSWSoundFile_LengthInSamples }
function TOSWSoundFile.LengthInSamples: Integer;
var
  BytesPerFrame: Integer;
begin
  BytesPerFrame := Sampling.BytesPerSample * Sampling.NbChannels;
  if BytesPerFrame > 0 then Result := LengthInBytes div BytesPerFrame
  else Result := 0;
end;
{ @end $513210 }

function TOSWSoundFile.LengthInSec: Single;
var
  Rate: Integer;
begin
  Rate := Sampling.BytesPerSec;
  if Rate > 0 then
    Result := LengthInBytes / Rate
  else
    Result := 0;
end;

{ @routine $51323C TOSWWAVFile_CreateCopy }
function TOSWWAVFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Assigned(Result) then
  begin
  {$IFNDEF LINUX}
    TOSWWAVFile(Result).WaveFormat := WaveFormat;
    TOSWWAVFile(Result).PCMOffset := PCMOffset;
  {$ENDIF}
    TOSWWAVFile(Result).PCMSize := PCMSize;
    TOSWWAVFile(Result).Data := Copy(Data);
    TOSWWAVFile(Result).Sampling.Assign(Sampling);
  end;
end;
{ @end $51323C }

{ @routine $513278 TOSWWAVFile_Capabilities }
class function TOSWWAVFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;
{ @end $513278 }

{ @routine $513284 TOSWWAVFile_LoadFromStream }
procedure TOSWWAVFile.LoadFromStream(Stream: TStream);
{$IFDEF LINUX}
begin
  SetLength(Data, Stream.Size);
  if Length(Data) > 0 then Stream.Read(Data[0], Length(Data));
{$ELSE}
var
  Chunk: TRIFFChunkInfo;
  BytesRead, BytesToGo: Integer;
  StartPosition, StreamSize, TotalSize, Remaining: Int64;
  FormatID: Cardinal;
  DataOffset, DataSamples, DataSize: Integer;
begin
  FillChar(WaveFormat, SizeOf(WaveFormat), 0);
  FillChar(Chunk, SizeOf(Chunk), 0);
  FormatID := 0;
  DataOffset := 0;
  DataSamples := 0;
  DataSize := 0;
  PCMOffset := 0;
  PCMSize := 0;
  SetLength(Data, 0);
  if Stream = nil then Exit;
  StartPosition := Stream.Position;
  StreamSize := Stream.Size;
  if StreamSize - StartPosition < SizeOf(Chunk) + SizeOf(FormatID) then Exit;
  if Stream.Read(Chunk, SizeOf(Chunk)) < SizeOf(Chunk) then Exit;
  if Chunk.Size < 0 then Exit;
  TotalSize := Int64(Chunk.Size) + SizeOf(Chunk);
  if TotalSize > StreamSize - StartPosition then
    TotalSize := StreamSize - StartPosition;
  if Stream.Read(FormatID, SizeOf(FormatID)) < SizeOf(FormatID) then Exit;
  while (Stream.Position - StartPosition) + SizeOf(Chunk) <= TotalSize do
  begin
    if Stream.Read(Chunk, SizeOf(Chunk)) < SizeOf(Chunk) then Break;
    if Chunk.Size < 0 then Break;
    Remaining := TotalSize - (Stream.Position - StartPosition);
    BytesToGo := Chunk.Size;
    if BytesToGo > Remaining then
      BytesToGo := Integer(Remaining);
    if Chunk.ID = mmioStringToFOURCC('fmt ', 0) then
    begin
      if WaveFormat.wFormatTag = 0 then
      begin
        BytesRead := BytesToGo;
        if BytesRead > SizeOf(TWaveFormatEx) then BytesRead := SizeOf(TWaveFormatEx);
        if BytesRead > 0 then
          BytesRead := Stream.Read(WaveFormat, BytesRead);
        Dec(BytesToGo, BytesRead);
      end;
    end
    else if Chunk.ID = mmioStringToFOURCC('fact', 0) then
    begin
      if (DataSamples = 0) and (WaveFormat.wFormatTag = 2) and (BytesToGo >= SizeOf(DataSamples)) then
      begin
        Stream.Read(DataSamples, SizeOf(DataSamples));
        Dec(BytesToGo, SizeOf(DataSamples));
      end;
    end
    else if Chunk.ID = mmioStringToFOURCC('data', 0) then
    begin
      DataOffset := Integer(Stream.Position - StartPosition);
      DataSize := BytesToGo;
      Break;
    end;
    { RIFF chunks are word-aligned (even byte boundary) }
    if ((Chunk.Size and 1) <> 0) and (Int64(BytesToGo) < TotalSize - (Stream.Position - StartPosition)) then
      Inc(BytesToGo);
    if BytesToGo > 0 then
      Stream.Seek(BytesToGo, soFromCurrent);
  end;
  PCMOffset := DataOffset;
  PCMSize := DataSize;
  if TotalSize > 0 then
  begin
    SetLength(Data, Integer(TotalSize));
    Stream.Position := StartPosition;
    Stream.Read(Data[0], Integer(TotalSize));
  end;
  if (PCMOffset < 0) or (PCMOffset >= Length(Data)) then
  begin
    PCMOffset := 0;
    PCMSize := 0;
  end
  else if PCMSize > Length(Data) - PCMOffset then
    PCMSize := Length(Data) - PCMOffset;
  with WaveFormat do
  begin
    Sampling.Frequency := nSamplesPerSec;
    Sampling.NbChannels := nChannels;
    Sampling.BitsPerSample := wBitsPerSample;
  end;
{$ENDIF}
end;
{ @end $513284 }

{ @routine $513430 TOSWWAVFile_SaveToStream }
procedure TOSWWAVFile.SaveToStream(Stream: TStream);
begin
  if Length(Data) > 0 then Stream.Write(Data[0], Length(Data));
end;
{ @end $513430 }

{ @routine $51345C TOSWWAVFile_PlayOnWaveOut }
procedure TOSWWAVFile.PlayOnWaveOut;
begin
  {$IFNDEF LINUX}
  PlaySound(WAVData, 0, SND_ASYNC or SND_MEMORY);
  {$ENDIF}
end;
{ @end $51345C }

{ @routine $513474 TOSWWAVFile_WAVData }
function TOSWWAVFile.WAVData: Pointer;
begin
  if Length(Data) > 0 then Result := @Data[0] else Result := nil;
end;
{ @end $513474 }

{ @routine $51348C TOSWWAVFile_WAVDataSize }
function TOSWWAVFile.WAVDataSize: Integer;
begin
  Result := Length(Data);
end;
{ @end $51348C }

{ @routine $513498 TOSWWAVFile_PCMData }
function TOSWWAVFile.PCMData: Pointer;
begin
  {$IFDEF LINUX}
  Result := nil;
  {$ELSE}
  if (Length(Data) > 0) and (PCMOffset >= 0) and (PCMOffset < Length(Data)) and (PCMSize > 0) then
    Result := @Data[PCMOffset]
  else
    Result := nil;
  {$ENDIF}
end;
{ @end $513498 }

{ @routine $5134B8 TOSWWAVFile_LengthInBytes }
function TOSWWAVFile.LengthInBytes: Integer;
begin
  Result := PCMSize;
end;
{ @end $5134B8 }

{ @routine $5134BC TOSWMP3File_CreateCopy }
function TOSWMP3File.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Assigned(Result) then
  begin
    TOSWMP3File(Result).Data := Copy(Data);
    TOSWMP3File(Result).Sampling.Assign(Sampling);
  end;
end;
{ @end $5134BC }

{ @routine $5134E4 TOSWMP3File_Capabilities }
class function TOSWMP3File.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;
{ @end $5134E4 }

{ @routine $5134F0 TOSWMP3File_LoadFromStream }
procedure TOSWMP3File.LoadFromStream(Stream: TStream);
begin
  SetLength(Data, Stream.Size);
  if Length(Data) > 0 then Stream.Read(Data[0], Length(Data));
end;
{ @end $5134F0 }

{ @routine $513538 TOSWMP3File_SaveToStream }
procedure TOSWMP3File.SaveToStream(Stream: TStream);
begin
  if Length(Data) > 0 then Stream.Write(Data[0], Length(Data));
end;
{ @end $513538 }

{ @routine $513564 TOSWMP3File_PlayOnWaveOut }
procedure TOSWMP3File.PlayOnWaveOut;
begin
end;
{ @end $513564 }

{ @routine $513568 TOSWMP3File_WAVData }
function TOSWMP3File.WAVData: Pointer;
begin
  if Length(Data) > 0 then Result := @Data[0] else Result := nil;
end;
{ @end $513568 }

{ @routine $513580 TOSWMP3File_WAVDataSize }
function TOSWMP3File.WAVDataSize: Integer;
begin
  Result := Length(Data);
end;
{ @end $513580 }

{ @routine $51358C TOSWMP3File_PCMData }
function TOSWMP3File.PCMData: Pointer;
begin
  Result := nil;
end;
{ @end $51358C }

{ @routine $513590 TOSWMP3File_LengthInBytes }
function TOSWMP3File.LengthInBytes: Integer;
begin
  Result := 0;
end;
{ @end $513590 }

{ @routine $513594 TOSWOGGFile_CreateCopy }
function TOSWOGGFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Assigned(Result) then
  begin
    TOSWOGGFile(Result).Data := Copy(Data);
    TOSWOGGFile(Result).Sampling.Assign(Sampling);
  end;
end;
{ @end $513594 }

{ @routine $5135BC TOSWOGGFile_Capabilities }
class function TOSWOGGFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;
{ @end $5135BC }

{ @routine $5135C8 TOSWOGGFile_LoadFromStream }
procedure TOSWOGGFile.LoadFromStream(Stream: TStream);
var
  I, Offset, DataLen: Integer;
  Page: POggPageHeader;
  Packet: POggPacketHeader;
begin
  SetLength(Data, 0);
  if (Stream = nil) or (Stream.Size <= 0) then Exit;
  DataLen := Integer(Stream.Size);
  SetLength(Data, DataLen);
  if DataLen > 0 then
  begin
    DataLen := Stream.Read(Data[0], DataLen);
    if DataLen < Length(Data) then
      SetLength(Data, DataLen);
    if DataLen < SizeOf(TOggPageHeader) then Exit;
    Page := @Data[0];
    if (Page.CapturePattern[0] <> 'O') or (Page.CapturePattern[1] <> 'g') or
       (Page.CapturePattern[2] <> 'g') or (Page.CapturePattern[3] <> 'S') then Exit;
    Offset := SizeOf(TOggPageHeader) + Page.SegmentCount;
    for I := Page.SegmentCount - 1 downto 0 do
    begin
      if (Offset < 0) or (Offset + SizeOf(TOggPacketHeader) > DataLen) then Break;
      Packet := @Data[Offset];
      if Packet.Kind = 3 then Inc(Offset, 0)
      else if Packet.Kind = 1 then
      begin
        if (Packet.Signature[1] = 'v') and (Packet.Signature[2] = 'o') and
          (Packet.Signature[3] = 'r') and (Packet.Signature[4] = 'b') and
          (Packet.Signature[5] = 'i') and (Packet.Signature[6] = 's') then
        begin
          Sampling.NbChannels := Packet.Channels;
          Sampling.Frequency := Packet.SampleRate;
          Sampling.BitsPerSample := 16;
          Break;
        end
        else if (Packet.Signature[1] = 't') and (Packet.Signature[2] = 'e') and
          (Packet.Signature[3] = 'x') and (Packet.Signature[4] = 't') then Inc(Offset, 0)
        else if (Packet.Signature[1] = 'v') and (Packet.Signature[2] = 'i') and
          (Packet.Signature[3] = 'd') and (Packet.Signature[4] = 'e') and
          (Packet.Signature[5] = 'e') then Inc(Offset, 0);
      end;
    end;
  end;
end;
{ @end $5135C8 }

{ @routine $5136C0 TOSWOGGFile_SaveToStream }
procedure TOSWOGGFile.SaveToStream(Stream: TStream);
begin
  if Length(Data) > 0 then Stream.Write(Data[0], Length(Data));
end;
{ @end $5136C0 }

{ @routine $5136EC TOSWOGGFile_PlayOnWaveOut }
procedure TOSWOGGFile.PlayOnWaveOut;
begin
end;
{ @end $5136EC }

{ @routine $5136F0 TOSWOGGFile_WAVData }
function TOSWOGGFile.WAVData: Pointer;
begin
  if Length(Data) > 0 then Result := @Data[0] else Result := nil;
end;
{ @end $5136F0 }

{ @routine $513708 TOSWOGGFile_WAVDataSize }
function TOSWOGGFile.WAVDataSize: Integer;
begin
  Result := Length(Data);
end;
{ @end $513708 }

{ @routine $513714 TOSWOGGFile_PCMData }
function TOSWOGGFile.PCMData: Pointer;
begin
  Result := nil;
end;
{ @end $513714 }

{ @routine $513718 TOSWOGGFile_LengthInBytes }
function TOSWOGGFile.LengthInBytes: Integer;
begin
  Result := 0;
end;
{ @end $513718 }

{ @routine $51371C TOSWSoundFileFormatsList_Destroy }
destructor TOSWSoundFileFormatsList.Destroy;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do Dispose(PSoundFileFormat(Items[I]));
  inherited Destroy;
end;
{ @end $51371C }

{ @routine $513768 TOSWSoundFileFormatsList_Add }
procedure TOSWSoundFileFormatsList.Add(const Ext, Desc: AnsiString; DescID: Integer; AClass: TOSWSoundFileClass);
var
  Entry: PSoundFileFormat;
begin
  New(Entry);
  with Entry^ do
  begin
    Extension := AnsiLowerCase(Ext);
    SoundFileClass := AClass;
    Description := Desc;
    DescResID := DescID;
  end;
  inherited Add(Entry);
end;
{ @end $513768 }

{ @routine $5137FC TOSWSoundFileFormatsList_FindExt }
function TOSWSoundFileFormatsList.FindExt(Ext: AnsiString): TOSWSoundFileClass;
var
  I: Integer;
begin
  Ext := AnsiLowerCase(Ext);
  for I := Count - 1 downto 0 do
    with PSoundFileFormat(Items[I])^ do
      if (Extension = Ext) or ('.' + Extension = Ext) then
      begin
        Result := SoundFileClass;
        Exit;
      end;
  Result := nil;
end;
{ @end $5137FC }

procedure TOSWSoundFileFormatsList.Remove(AClass: TOSWSoundFileClass);
var
  I: Integer;
  Entry: PSoundFileFormat;
begin
  for I := Count - 1 downto 0 do
  begin
    Entry := PSoundFileFormat(Items[I]);
    if Entry^.SoundFileClass.InheritsFrom(AClass) then
    begin
      Dispose(Entry);
      Delete(I);
    end;
  end;
end;

procedure TOSWSoundFileFormatsList.BuildFilterStrings(SoundFileClass: TOSWSoundFileClass; var Descriptions, Filters: AnsiString);
var
  N, I: Integer;
  Entry: PSoundFileFormat;
begin
  Descriptions := '';
  Filters := '';
  N := 0;
  for I := Count - 1 downto 0 do
  begin
    Entry := PSoundFileFormat(Items[I]);
    if Entry^.SoundFileClass.InheritsFrom(SoundFileClass) and (Entry^.Extension <> '') then
      with Entry^ do
      begin
        if N <> 0 then
        begin
          Descriptions := Descriptions + '|';
          Filters := Filters + ';';
        end;
        if (Description = '') and (DescResID <> 0) then Description := LoadStr(DescResID);
        FmtStr(Descriptions, '%s%s (*.%s)|*.%2:s', [Descriptions, Description, Extension]);
        FmtStr(Filters, '%s*.%s', [Filters, Extension]);
        Inc(N);
      end;
  end;
  if N > 1 then FmtStr(Descriptions, '%s (%s)|%1:s|%s', [sAllFilter, Filters, Descriptions]);
end;

// @unit-initialization $5138F8
// @unit-finalization $5138BC

initialization
  RegisterSoundFileFormat('wav', 'Windows WAV files', TOSWWAVFile);
  RegisterSoundFileFormat('mp3', 'MPEG Layer3 files', TOSWMP3File);
  RegisterSoundFileFormat('ogg', 'Vorbis OGG files', TOSWOGGFile);
finalization
  FreeAndNil(vSoundFileFormats);
end.
