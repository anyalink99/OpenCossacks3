unit OSWSoundFileObjects;

{$I oc3.inc}

{ Sound files of the native unit OSWSoundFileObjects (RTTI unit name): the sampling description, the sound file root
  (a TDataFile) with its WAV, MP3 and OGG formats, and the registry of sound file formats. Ported from the recovered
  routines of the unit (decomp/recovered) and from the disassembly of the game binary. Field order and types follow
  port/decl/OSWSoundFileObjects.pas; offsets in braces are those of the 32-bit game.
  Virtual slots are named after the routine that introduced them (Sub_<VA>); the four abstract slots introduced by
  TOSWSoundFile have no body in the image and carry descriptive names. }

interface

uses Classes, SysUtils, Windows, MMSystem, OSWApplicationFileIO, D7StrUtils;

type
  { TOSWSoundSampling (VMT 0x512A14, size $14) }
  TOSWSoundSampling = class(TPersistent)
  private
    FOwner: TPersistent;                         { 04 }
    FFrequency: Integer;                         { 08 }
    FNbChannels: Integer;                        { 0C }
    FBitsPerSample: Integer;                     { 10 }
  protected
    function GetOwner: TPersistent; override;    { 51311C (dynamic in the image) }
  public
    constructor Create(AOwner: TPersistent);     { 513064 }
    destructor Destroy; override;                { 5130B8 }
    procedure Assign(Source: TPersistent); override;  { 5130E0 }
    function Sub_00513120: Integer;              { bytes per second }
    function Sub_00513134: Integer;              { bytes per sample }
    function Sub_0051313C: TWaveFormatEx;        { PCM wave format of the sampling }
  published
    property Frequency: Integer read FFrequency write FFrequency default 22050;
    property NbChannels: Integer read FNbChannels write FNbChannels default 1;
    property BitsPerSample: Integer read FBitsPerSample write FBitsPerSample default 8;
  end;

  { TOSWSoundFile (VMT 0x512B30, size $10) }
  TOSWSoundFile = class(TDataFile)
  private
    FSampling: TOSWSoundSampling;                { 0C }
  public
    constructor Create(AOwner: TPersistent); override;  { 513178 }
    destructor Destroy; override;                { 5131C0 }
    procedure Sub_005131F0; virtual;             { slot +2C: play the PCM data on the wave out device }
    function WAVData: Pointer; virtual; abstract;          { slot +30 }
    function WAVDataSize: Integer; virtual; abstract;      { slot +34 }
    function PCMData: Pointer; virtual; abstract;          { slot +38 }
    function LengthInBytes: Integer; virtual; abstract;    { slot +3C }
    function Sub_00513210: Integer;              { length in samples }
    property Sampling: TOSWSoundSampling read FSampling;
  end;

  TOSWSoundFileClass = class of TOSWSoundFile;

  { TOSWWAVFile (VMT 0x512C2C, size $30) }
  TOSWWAVFile = class(TOSWSoundFile)
  private
    waveFormat: TWaveFormatEx;                   { 10 }
    pcmOffset: Integer;                          { 24 }
    FPCMDataLength: Integer;                     { 28 }
    data: array of Byte;                         { 2C }
  public
    class function Capabilities: TDataFileCapabilities; override;  { 513278 }
    function CreateCopy(AOwner: TPersistent): TDataFile; override;  { 51323C }
    procedure LoadFromStream(Stream: TStream); override;           { 513284 }
    procedure SaveToStream(Stream: TStream); override;             { 513430 }
    procedure Sub_005131F0; override;            { 51345C }
    function WAVData: Pointer; override;         { 513474 }
    function WAVDataSize: Integer; override;     { 51348C }
    function PCMData: Pointer; override;         { 513498 }
    function LengthInBytes: Integer; override;   { 5134B8 }
  end;

  { TOSWMP3File (VMT 0x512D38, size $14) }
  TOSWMP3File = class(TOSWSoundFile)
  private
    data: array of Byte;                         { 10 }
  public
    class function Capabilities: TDataFileCapabilities; override;  { 5134E4 }
    function CreateCopy(AOwner: TPersistent): TDataFile; override;  { 5134BC }
    procedure LoadFromStream(Stream: TStream); override;           { 5134F0 }
    procedure SaveToStream(Stream: TStream); override;             { 513538 }
    procedure Sub_005131F0; override;            { 513564 }
    function WAVData: Pointer; override;         { 513568 }
    function WAVDataSize: Integer; override;     { 513580 }
    function PCMData: Pointer; override;         { 51358C }
    function LengthInBytes: Integer; override;   { 513590 }
  end;

  { TOSWOGGFile (VMT 0x512E44, size $14) }
  TOSWOGGFile = class(TOSWSoundFile)
  private
    data: array of Byte;                         { 10 }
  public
    class function Capabilities: TDataFileCapabilities; override;  { 5135BC }
    function CreateCopy(AOwner: TPersistent): TDataFile; override;  { 513594 }
    procedure LoadFromStream(Stream: TStream); override;           { 5135C8 }
    procedure SaveToStream(Stream: TStream); override;             { 5136C0 }
    procedure Sub_005131F0; override;            { 5136EC }
    function WAVData: Pointer; override;         { 5136F0 }
    function WAVDataSize: Integer; override;     { 513708 }
    function PCMData: Pointer; override;         { 513714 }
    function LengthInBytes: Integer; override;   { 513718 }
  end;

  { one registered sound file format (16 bytes, disposed with its TypeInfo 0x512ED8) }
  PSoundFileFormat = ^TSoundFileFormat;
  TSoundFileFormat = record
    SoundFileClass: TOSWSoundFileClass;          { 0 }
    Extension: String;                           { 4 }
    Description: String;                         { 8 }
    DescResID: Integer;                          { C }
  end;

  { TOSWSoundFileFormatsList (VMT 0x512F58) }
  TOSWSoundFileFormatsList = class(TList)
  public
    destructor Destroy; override;                { 51371C }
    procedure Sub_00513768(const Ext, Desc: String; DescID: Integer; AClass: TOSWSoundFileClass);  { add }
    function Sub_005137FC(Ext: String): TOSWSoundFileClass;  { find by extension }
  end;

{ the registered sound file formats (created on first use; global 0x902F2C) }
function Sub_00512F84: TOSWSoundFileFormatsList;
{ register a sound file format }
procedure Sub_00512FA4(const AExtension, ADescription: String; AClass: TOSWSoundFileClass);
{ wave out callback: closes the device when the buffer is done }
procedure Sub_00512FCC(hwo: HWAVEOUT; uMsg: UINT; dwInstance, dwParam1, dwParam2: DWORD_PTR); stdcall;
{ play PCM data on the wave mapper }
procedure Sub_00512FE8(PCMData: Pointer; LengthInBytes: Integer; Sampling: TOSWSoundSampling);

implementation

type
  TRIFFChunkInfo = packed record
    ckID: FOURCC;
    ckSize: LongInt;
  end;

var
  vSoundFileFormats: TOSWSoundFileFormatsList;   { 902F2C }

function Sub_00512F84: TOSWSoundFileFormatsList;
begin
  if vSoundFileFormats = nil then
    vSoundFileFormats := TOSWSoundFileFormatsList.Create;
  Result := vSoundFileFormats;
end;

procedure Sub_00512FA4(const AExtension, ADescription: String; AClass: TOSWSoundFileClass);
begin
  Classes.RegisterClass(AClass);
  Sub_00512F84.Sub_00513768(AExtension, ADescription, 0, AClass);
end;

procedure Sub_00512FCC(hwo: HWAVEOUT; uMsg: UINT; dwInstance, dwParam1, dwParam2: DWORD_PTR); stdcall;
begin
  if uMsg = WOM_DONE then
    waveOutClose(hwo);
end;

procedure Sub_00512FE8(PCMData: Pointer; LengthInBytes: Integer; Sampling: TOSWSoundSampling);
var
  hwo: HWAVEOUT;
  wfx: TWaveFormatEx;
  hdr: TWaveHdr;
begin
  { PORT: as in the original the header lives on the stack and only lpData, dwBufferLength, dwFlags, dwLoops and
    lpNext are set }
  wfx := Sampling.Sub_0051313C;
  waveOutOpen(@hwo, WAVE_MAPPER, @wfx, DWORD_PTR(@Sub_00512FCC), 0, CALLBACK_FUNCTION);
  hdr.lpData := PChar(PCMData);
  hdr.dwBufferLength := LengthInBytes;
  hdr.dwFlags := 0;
  hdr.dwLoops := 1;
  hdr.lpNext := nil;
  waveOutPrepareHeader(hwo, @hdr, 32);
  waveOutWrite(hwo, @hdr, 32);
end;

{ TOSWSoundSampling }

constructor TOSWSoundSampling.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  FFrequency := 22050;
  FNbChannels := 1;
  FBitsPerSample := 8;
end;

destructor TOSWSoundSampling.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWSoundSampling.Assign(Source: TPersistent);
begin
  if Source is TOSWSoundSampling then begin
    FFrequency := TOSWSoundSampling(Source).FFrequency;
    FNbChannels := TOSWSoundSampling(Source).FNbChannels;
    FBitsPerSample := TOSWSoundSampling(Source).FBitsPerSample;
  end else
    inherited Assign(Source);
end;

function TOSWSoundSampling.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

function TOSWSoundSampling.Sub_00513120: Integer;
begin
  Result := LongInt(Cardinal(FFrequency * FBitsPerSample * FNbChannels) shr 3);
end;

function TOSWSoundSampling.Sub_00513134: Integer;
begin
  Result := LongInt(Cardinal(FBitsPerSample) shr 3);
end;

function TOSWSoundSampling.Sub_0051313C: TWaveFormatEx;
begin
  Result.nSamplesPerSec := FFrequency;
  Result.nChannels := FNbChannels;
  Result.wFormatTag := WAVE_FORMAT_PCM;
  Result.nAvgBytesPerSec := Sub_00513120;
  Result.wBitsPerSample := FBitsPerSample;
  Result.nBlockAlign := 1024;
  Result.cbSize := SizeOf(TWaveFormatEx);
end;

{ TOSWSoundFile }

constructor TOSWSoundFile.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FSampling := TOSWSoundSampling.Create(Self);
end;

destructor TOSWSoundFile.Destroy;
begin
  FSampling.Free;
  inherited Destroy;
end;

procedure TOSWSoundFile.Sub_005131F0;
begin
  { PORT: the original passes the length in samples as the buffer length }
  Sub_00512FE8(PCMData, Sub_00513210, FSampling);
end;

function TOSWSoundFile.Sub_00513210: Integer;
var
  D: Integer;
begin
  D := FSampling.Sub_00513134 * FSampling.NbChannels;
  if D > 0 then
    Result := LengthInBytes div D
  else
    Result := 0;
end;

{ TOSWWAVFile }

class function TOSWWAVFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;

function TOSWWAVFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Result <> nil then begin
    { PORT: pcmOffset and FPCMDataLength are not copied, as in the original }
    TOSWWAVFile(Result).waveFormat := waveFormat;
    TOSWWAVFile(Result).data := Copy(data);
  end;
end;

procedure TOSWWAVFile.LoadFromStream(Stream: TStream);
var
  ck: TRIFFChunkInfo;
  dw, bytesToGo, startPosition, totalSize: Integer;
  id: Cardinal;
  dwDataOffset, dwFact, dwDataSize: Integer;
begin
  dwDataOffset := 0;
  dwDataSize := 0;
  { PORT: dwFact is not initialised in the original; it only decides whether the four bytes of a 'fact' chunk are
    read or skipped, which ends at the same stream position }
  dwFact := 0;
  startPosition := Stream.Position;
  Stream.Read(ck, 8);
  totalSize := ck.ckSize + 8;
  Stream.Read(id, 4);
  repeat
    Stream.Read(ck, 8);
    bytesToGo := ck.ckSize;
    if ck.ckID = mmioStringToFOURCCA('fmt ', 0) then begin
      if waveFormat.wFormatTag = 0 then begin
        dw := ck.ckSize;
        if dw > SizeOf(TWaveFormatEx) then
          dw := SizeOf(TWaveFormatEx);
        Stream.Read(waveFormat, dw);
        bytesToGo := ck.ckSize - dw;
      end;
    end else if ck.ckID = mmioStringToFOURCCA('fact', 0) then begin
      if (dwFact = 0) and (waveFormat.wFormatTag = 2) then begin
        Stream.Read(dwFact, 4);
        Dec(bytesToGo, 4);
      end;
    end else if ck.ckID = mmioStringToFOURCCA('data', 0) then begin
      dwDataOffset := Stream.Position - startPosition;
      dwDataSize := ck.ckSize;
      Break;
    end;
    Stream.Seek(LongInt(bytesToGo), soFromCurrent);
  until Stream.Position = 2048;
  pcmOffset := dwDataOffset;
  FPCMDataLength := dwDataSize;
  SetLength(data, totalSize);
  Stream.Position := startPosition;
  if totalSize > 0 then
    Stream.Read(data[0], totalSize);
  FSampling.Frequency := waveFormat.nSamplesPerSec;
  FSampling.NbChannels := waveFormat.nChannels;
  FSampling.BitsPerSample := waveFormat.wBitsPerSample;
end;

procedure TOSWWAVFile.SaveToStream(Stream: TStream);
begin
  if Length(data) > 0 then
    Stream.Write(data[0], Length(data));
end;

procedure TOSWWAVFile.Sub_005131F0;
begin
  PlaySound(WAVData, 0, SND_ASYNC or SND_MEMORY);
end;

function TOSWWAVFile.WAVData: Pointer;
begin
  if Length(data) > 0 then
    Result := Pointer(data)
  else
    Result := nil;
end;

function TOSWWAVFile.WAVDataSize: Integer;
begin
  Result := Length(data);
end;

function TOSWWAVFile.PCMData: Pointer;
begin
  if Length(data) > 0 then
    Result := PAnsiChar(Pointer(data)) + pcmOffset
  else
    Result := nil;
end;

function TOSWWAVFile.LengthInBytes: Integer;
begin
  Result := FPCMDataLength;
end;

{ TOSWMP3File }

class function TOSWMP3File.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;

function TOSWMP3File.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Result <> nil then
    TOSWMP3File(Result).data := Copy(data);
end;

procedure TOSWMP3File.LoadFromStream(Stream: TStream);
begin
  SetLength(data, Stream.Size);
  if Length(data) > 0 then
    Stream.Read(data[0], Length(data));
end;

procedure TOSWMP3File.SaveToStream(Stream: TStream);
begin
  if Length(data) > 0 then
    Stream.Write(data[0], Length(data));
end;

procedure TOSWMP3File.Sub_005131F0;
begin
end;

function TOSWMP3File.WAVData: Pointer;
begin
  if Length(data) > 0 then
    Result := Pointer(data)
  else
    Result := nil;
end;

function TOSWMP3File.WAVDataSize: Integer;
begin
  Result := Length(data);
end;

function TOSWMP3File.PCMData: Pointer;
begin
  Result := nil;
end;

function TOSWMP3File.LengthInBytes: Integer;
begin
  Result := 0;
end;

{ TOSWOGGFile }

class function TOSWOGGFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;

function TOSWOGGFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Result <> nil then
    TOSWOGGFile(Result).data := Copy(data);
end;

procedure TOSWOGGFile.LoadFromStream(Stream: TStream);
var
  Ofs, I: Integer;
  P: PByteArray;
begin
  SetLength(data, Stream.Size);
  if Length(data) > 0 then begin
    Stream.Read(data[0], Length(data));
    { the segments of the first Ogg page: the identification header gives channels and rate }
    Ofs := $1C;
    for I := data[$1A] - 1 downto 0 do begin
      P := PByteArray(PAnsiChar(Pointer(data)) + Ofs);
      if P^[0] = 3 then
        Inc(Ofs, 0)
      else if P^[0] = 1 then begin
        if (P^[1] = Ord('v')) and (P^[2] = Ord('o')) and (P^[3] = Ord('r')) and (P^[4] = Ord('b')) and
           (P^[5] = Ord('i')) and (P^[6] = Ord('s')) then begin
          FSampling.NbChannels := P^[$B];
          FSampling.Frequency := PLongInt(@P^[$C])^;
          Break;
        end else if (P^[1] = Ord('t')) and (P^[2] = Ord('e')) and (P^[3] = Ord('x')) and (P^[4] = Ord('t')) then
          Inc(Ofs, 0)
        else if (P^[1] = Ord('v')) and (P^[2] = Ord('i')) and (P^[3] = Ord('d')) and (P^[4] = Ord('e')) and
                (P^[5] = Ord('e')) then
          Inc(Ofs, 0);
      end;
    end;
  end;
end;

procedure TOSWOGGFile.SaveToStream(Stream: TStream);
begin
  if Length(data) > 0 then
    Stream.Write(data[0], Length(data));
end;

procedure TOSWOGGFile.Sub_005131F0;
begin
end;

function TOSWOGGFile.WAVData: Pointer;
begin
  if Length(data) > 0 then
    Result := Pointer(data)
  else
    Result := nil;
end;

function TOSWOGGFile.WAVDataSize: Integer;
begin
  Result := Length(data);
end;

function TOSWOGGFile.PCMData: Pointer;
begin
  Result := nil;
end;

function TOSWOGGFile.LengthInBytes: Integer;
begin
  Result := 0;
end;

{ TOSWSoundFileFormatsList }

destructor TOSWSoundFileFormatsList.Destroy;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Dispose(PSoundFileFormat(Items[I]));
  inherited Destroy;
end;

procedure TOSWSoundFileFormatsList.Sub_00513768(const Ext, Desc: String; DescID: Integer; AClass: TOSWSoundFileClass);
var
  NewRec: PSoundFileFormat;
begin
  New(NewRec);
  NewRec^.Extension := D7AnsiLowerCase(Ext);
  NewRec^.SoundFileClass := AClass;
  NewRec^.Description := Desc;
  NewRec^.DescResID := DescID;
  inherited Add(NewRec);
end;

function TOSWSoundFileFormatsList.Sub_005137FC(Ext: String): TOSWSoundFileClass;
var
  I: Integer;
  Rec: PSoundFileFormat;
begin
  Ext := D7AnsiLowerCase(Ext);
  for I := Count - 1 downto 0 do begin
    Rec := PSoundFileFormat(Items[I]);
    if (Rec^.Extension = Ext) or ('.' + Rec^.Extension = Ext) then begin
      Result := Rec^.SoundFileClass;
      Exit;
    end;
  end;
  Result := nil;
end;

initialization
  Sub_00512FA4('wav', 'Windows WAV files', TOSWWAVFile);
  Sub_00512FA4('mp3', 'MPEG Layer3 files', TOSWMP3File);
  Sub_00512FA4('ogg', 'Vorbis OGG files', TOSWOGGFile);

finalization
  FreeAndNil(vSoundFileFormats);

end.
