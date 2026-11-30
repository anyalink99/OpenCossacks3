unit GB00513284_Q2;

interface

uses
  Windows, MMSystem;

type
  { Classes.TStream: virtual methods in VMT order, Position accessors bound by address }
  TStream = class(TObject)
  private
    function dep_00427C64: Int64;                           { TStream.GetPosition }
    procedure dep_00427C84(const Pos: Int64);               { TStream.SetPosition }
  protected
    function GetSize: Int64; virtual; abstract;
    procedure SetSize(NewSize: Longint); overload; virtual; abstract;
    procedure SetSize(const NewSize: Int64); overload; virtual; abstract;
  public
    function Read(var Buffer; Count: Longint): Longint; virtual; abstract;
    function Write(const Buffer; Count: Longint): Longint; virtual; abstract;
    function Seek(Offset: Longint; Origin: Word): Longint; overload; virtual; abstract;
    property Position: Int64 read dep_00427C64 write dep_00427C84;
  end;

  { OSWSoundFileObjects.TOSWSoundSampling (20 bytes) }
  TOSWSoundSampling = class(TObject)
  private
    FOwner: TObject;
    FFrequency: Integer;
    FNbChannels: Integer;
    FBitsPerSample: Integer;
  public
    property Frequency: Integer read FFrequency write FFrequency;
    property NbChannels: Integer read FNbChannels write FNbChannels;
    property BitsPerSample: Integer read FBitsPerSample write FBitsPerSample;
  end;

  { ApplicationFileIO.TDataFile (TPersistent descendant, 12 bytes) }
  TDataFile = class(TObject)
  private
    FOwner: TObject;
    FResourceName: string;
  public
    procedure LoadFromStream(Stream: TStream); virtual; abstract;
  end;

  { OSWSoundFileObjects.TOSWSoundFile (16 bytes) }
  TOSWSoundFile = class(TDataFile)
  private
    FSampling: TOSWSoundSampling;
  public
    property Sampling: TOSWSoundSampling read FSampling;
  end;

  TRIFFChunkInfo = packed record
    ckID: FOURCC;
    ckSize: Longint;
  end;

  { OSWSoundFileObjects.TOSWWAVFile (VMT 00512C2C, 48 bytes) }
  TOSWWAVFile = class(TOSWSoundFile)
  private
    WaveFormat: TWaveFormatEx;                              { 10 }
    PcmOffset: Integer;                                     { 24 }
    PcmSize: Integer;                                       { 28 }
    Data: array of Byte;                                    { 2C }
  public
    procedure LoadFromStream(Stream: TStream); override;
  end;

function dep_00512960(sz: PChar; uFlags: UINT): FOURCC; stdcall;   { mmioStringToFOURCCA }

implementation

const
  WAVE_FORMAT_ADPCM = 2;
  soFromCurrent = 1;                                      { Classes.soFromCurrent }

function dep_00512960(sz: PChar; uFlags: UINT): FOURCC; stdcall;
begin
  Result := 0;
end;

function TStream.dep_00427C64: Int64;
begin
  Result := 0;
end;

procedure TStream.dep_00427C84(const Pos: Int64);
begin
end;

procedure TOSWWAVFile.LoadFromStream(Stream: TStream);
var
  ck: TRIFFChunkInfo;
  dw, bytesToGo, startPosition, totalSize: Integer;
  id: Cardinal;
  dwDataOffset, dwDataSamples, dwDataSize: Integer;
begin
  dwDataOffset := 0;
  dwDataSize := 0;
  startPosition := Stream.Position;
  // read the RIFF header
  Stream.Read(ck, SizeOf(ck));
  totalSize := ck.ckSize + SizeOf(ck);
  Stream.Read(id, SizeOf(id));
  repeat
    Stream.Read(ck, SizeOf(ck));
    bytesToGo := ck.ckSize;
    if ck.ckID = dep_00512960('fmt ', 0) then
    begin
      if WaveFormat.wFormatTag = 0 then
      begin
        dw := ck.ckSize;
        if dw > SizeOf(TWaveFormatEx) then
          dw := SizeOf(TWaveFormatEx);
        Stream.Read(WaveFormat, dw);
        bytesToGo := ck.ckSize - dw;
      end;
    end
    else if ck.ckID = dep_00512960('fact', 0) then
    begin
      if (dwDataSamples = 0) and (WaveFormat.wFormatTag = WAVE_FORMAT_ADPCM) then
      begin
        Stream.Read(dwDataSamples, SizeOf(Longint));
        Dec(bytesToGo, SizeOf(Longint));
      end;
    end
    else if ck.ckID = dep_00512960('data', 0) then
    begin
      dwDataOffset := Stream.Position - startPosition;
      dwDataSize := ck.ckSize;
      Break;
    end;
    // all other chunks are skipped
    Stream.Seek(bytesToGo, soFromCurrent);
  until Stream.Position = 2048;
  PcmOffset := dwDataOffset;
  PcmSize := dwDataSize;
  SetLength(Data, totalSize);
  Stream.Position := startPosition;
  if totalSize > 0 then
    Stream.Read(Data[0], totalSize);
  with WaveFormat do
  begin
    Sampling.Frequency := nSamplesPerSec;
    Sampling.NbChannels := nChannels;
    Sampling.BitsPerSample := wBitsPerSample;
  end;
end;

end.
