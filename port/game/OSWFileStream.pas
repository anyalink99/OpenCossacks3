unit OSWFileStream;
{$I oc3.inc}

{ File stream helpers of the game engine: progress stream wrapper, memory streams
  bound to a file, a zip writer (memory stream saved as a one-entry zip on destroy)
  and a zip reader (first entry of a zip as a read-only stream).
  Ported from this repository's decomp/ recovery and the game binary (0x4A1708..0x4A20DC). }

interface

uses
  Windows, Classes, SysUtils, OSWZipFile;

type
  { 0x4A1630 region VMT; instance size 0x10 }
  TOSWProgressStream = class(TStream)
  private
    FStream: TStream;                 { 04 }
    FOnProgress: TNotifyEvent;        { 08 }
  protected
  public
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; override;
    constructor Create(AStream: TStream; AOnProgress: TNotifyEvent);
    destructor Destroy; override;
    function GetPositionPercent: Integer;
    function Sub_004A1810: Integer; inline;
    property Stream: TStream read FStream;
    property OnProgress: TNotifyEvent read FOnProgress write FOnProgress;
  end;

  { instance size 0x1C }
  TOSWMemoryStream = class(TMemoryStream)
  private
    FFileName: AnsiString;            { 14 }
    FMode: Word;                      { 18 }
  public
    constructor Create; overload; virtual;
    constructor Create(const FileName: AnsiString; Mode: Word); overload; virtual;
    destructor Destroy; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    property FileName: AnsiString read FFileName;
    property Mode: Word read FMode;
  end;

  { instance size 0x24 }
  TOSWDMemoryStream = class(TMemoryStream)
  private
    FMode: Word;                      { 14 }
    FFileName: AnsiString;            { 18 }
    FBufferCount: Integer;            { 1C }
    FFileStream: TFileStream;         { 20 }
  public
    constructor Create; overload; virtual;
    constructor Create(const FileName: AnsiString; Mode: Word); overload; virtual;
    destructor Destroy; override;
    function Write(const Buffer; Count: Longint): Longint; override;
  end;

  { instance size 0x18 }
  TOSWZipWriter = class(TMemoryStream)
  private
    FFileName: AnsiString;            { 14 }
  public
    constructor Create; overload; virtual;
    constructor Create(const FileName: AnsiString); overload; virtual;
    destructor Destroy; override;
  end;

  { instance size 0x0C }
  TOSWZipReader = class(TStream)
  private
    FStream: TStream;                 { 04 }
    FSource: TStream;                 { 08 }
  public
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; override;
    constructor Create; overload; virtual;
    constructor Create(const FileName: AnsiString); overload; virtual;
    constructor Create(Source: TStream; OwnsSource: Boolean); overload;
    destructor Destroy; override;
  end;

function FastFileExists(const FileName: AnsiString): Boolean;
function SlashToBack(const S: AnsiString): AnsiString;
function OSWDirSeparators(const FileName: AnsiString): AnsiString;
function OSWExpandFileName(const FileName: AnsiString): AnsiString;
function GetFreeMemoryBiggestChunkSize: Integer;

{ address aliases used by other units }
function Sub_004A1708(const FileName: AnsiString): Boolean; inline;
function Sub_004A1750(const S: AnsiString): AnsiString; inline;
function Sub_004A17E8(const FileName: AnsiString): AnsiString; inline;
function Sub_004A17FC(const FileName: AnsiString): AnsiString; inline;
function Sub_004A1AC4: Integer; inline;

var
  { 0x8F4A5C: last file name FastFileExists found on disk }
  LastExistingFileName: AnsiString;

implementation

{ ---------------------------------------------------------------- routines }

{ 0x4A1708 }
function FastFileExists(const FileName: AnsiString): Boolean;
var
  H: THandle;
begin
  if (FileName <> '') and SameText(LastExistingFileName, FileName) then
    Result := True
  else
  begin
    H := FileOpen(FileName, 0);
    Result := H <> THandle(-1);
    { the original closes the handle even when the open failed }
    FileClose(H);
    if Result then
      LastExistingFileName := FileName;
  end;
end;

{ 0x4A1750 }
function SlashToBack(const S: AnsiString): AnsiString;
var
  I: Integer;
begin
  SetLength(Result, Length(S));
  for I := 1 to Length(S) do
    if S[I] = '/' then
      Result[I] := '\'
    else
      Result[I] := S[I];
end;

{ 0x4A17E8 }
function OSWDirSeparators(const FileName: AnsiString): AnsiString;
begin
  Result := SlashToBack(FileName);
end;

{ 0x4A17FC }
function OSWExpandFileName(const FileName: AnsiString): AnsiString;
begin
  Result := ExpandFileName(FileName);
end;

{ 0x4A1AC4: builds a 64K-entry map of the 4 GB address space (one byte per 64 KB,
  0 = free), takes the longest run of free entries in the lower 2 GB and returns
  its size in bytes, capped at 1 MB when it exceeds 1 MB. }
procedure GetAddressSpaceMap(var Map: array of Byte);
{ PORT: the original fills the map from the Delphi memory manager's own block lists
  (System unit 0x40A340: regions it reserved are marked used); FPC has no such map,
  so regions that are not MEM_FREE according to VirtualQuery are marked used. }
var
  Info: TMemoryBasicInformation;
  A, E: PtrUInt;
  I: PtrUInt;
begin
  FillChar(Map[0], Length(Map), 0);
  A := 0;
  while A < $80000000 do
  begin
    if VirtualQuery(Pointer(A), Info, SizeOf(Info)) = 0 then
      Break;
    E := PtrUInt(Info.BaseAddress) + Info.RegionSize;
    if Info.State <> MEM_FREE then
      for I := (PtrUInt(Info.BaseAddress) shr 16) to ((E - 1) shr 16) do
        if I <= $FFFF then
          Map[I] := 1;
    if E <= A then
      Break;
    A := E;
  end;
end;

function GetFreeMemoryBiggestChunkSize: Integer;
var
  Buf: array[0..$FFFF] of Byte;
  Max, Run, I: Integer;
begin
  GetAddressSpaceMap(Buf);
  Max := 0;
  Run := 0;
  for I := 0 to $7FFF do
    if Buf[I] = 0 then
      Inc(Run)
    else
    begin
      if Max < Run then
        Max := Run;
      Run := 0;
    end;
  Max := Max shl 16;
  if (Max div 1024) div 1024 > 1 then
    Result := $100000
  else
    Result := Max;
end;

function Sub_004A1708(const FileName: AnsiString): Boolean;
begin
  Result := FastFileExists(FileName);
end;

function Sub_004A1750(const S: AnsiString): AnsiString;
begin
  Result := SlashToBack(S);
end;

function Sub_004A17E8(const FileName: AnsiString): AnsiString;
begin
  Result := OSWDirSeparators(FileName);
end;

function Sub_004A17FC(const FileName: AnsiString): AnsiString;
begin
  Result := OSWExpandFileName(FileName);
end;

function Sub_004A1AC4: Integer;
begin
  Result := GetFreeMemoryBiggestChunkSize;
end;

{ ---------------------------------------------------------------- TOSWProgressStream }

{ 0x4A1810 }
function TOSWProgressStream.GetPositionPercent: Integer;
var
  Save: TNotifyEvent;
  K: Extended;
begin
  Save := FOnProgress;
  FOnProgress := nil;
  K := Extended(100.0) / GetSize;
  Result := Round(GetPosition * K);
  FOnProgress := Save;
end;

function TOSWProgressStream.Sub_004A1810: Integer;
begin
  Result := GetPositionPercent;
end;

{ 0x4A187C }
function TOSWProgressStream.Read(var Buffer; Count: Longint): Longint;
begin
  Result := FStream.Read(Buffer, Count);
  if Assigned(FOnProgress) then
    FOnProgress(Self);
end;

{ 0x4A18A0 }
function TOSWProgressStream.Write(const Buffer; Count: Longint): Longint;
begin
  Result := FStream.Write(Buffer, Count);
  if Assigned(FOnProgress) then
    FOnProgress(Self);
end;

{ 0x4A18C4 }
function TOSWProgressStream.Seek(Offset: Longint; Origin: Word): Longint;
begin
  Result := FStream.Seek(Offset, Origin);
end;

{ 0x4A18D0 }
function TOSWProgressStream.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  Result := FStream.Seek(Offset, Origin);
end;

{ 0x4A18F8 }
constructor TOSWProgressStream.Create(AStream: TStream; AOnProgress: TNotifyEvent);
begin
  FStream := AStream;
  FOnProgress := AOnProgress;
  inherited Create;
end;

{ 0x4A1944 }
destructor TOSWProgressStream.Destroy;
begin
  FStream.Free;
  inherited Destroy;
end;

{ ---------------------------------------------------------------- TOSWMemoryStream }

{ 0x4A1974 }
constructor TOSWMemoryStream.Create;
begin
  Create('', 0);
end;

{ 0x4A19B0 }
constructor TOSWMemoryStream.Create(const FileName: AnsiString; Mode: Word);
begin
  FFileName := FileName;
  FMode := Mode;
  inherited Create;
  if (FFileName <> '') and (Mode and 1 = 0) then
  begin
    LoadFromFile(FileName);
    Position := 0;
  end;
end;

{ 0x4A1A28 }
destructor TOSWMemoryStream.Destroy;
begin
  if (FFileName <> '') and (FMode and 1 <> 0) then
  begin
    Position := 0;
    SaveToFile(FFileName);
  end;
  inherited Destroy;
end;

{ 0x4A1A70 }
function TOSWMemoryStream.Write(const Buffer; Count: Longint): Longint;
var
  N, D: Integer;
begin
  N := Integer(Position) + Count;
  if N > Capacity then
  begin
    if N > 64 then
      D := N div 4
    else if N > 8 then
      D := 16
    else
      D := 4;
    Capacity := N + D;
  end;
  Result := inherited Write(Buffer, Count);
end;

{ ---------------------------------------------------------------- TOSWDMemoryStream }

{ 0x4A1B3C }
constructor TOSWDMemoryStream.Create;
begin
  Create('', 0);
end;

{ 0x4A1B78 }
constructor TOSWDMemoryStream.Create(const FileName: AnsiString; Mode: Word);
begin
  FFileName := FileName;
  FMode := Mode;
  inherited Create;
  FBufferCount := 0;
  FFileStream := nil;
  if FFileName <> '' then
    if Mode and 1 = 0 then
    begin
      LoadFromFile(FileName);
      Position := 0;
    end
    else
    begin
      FFileStream := TFileStream.Create(FileName, Mode);
      Capacity := GetFreeMemoryBiggestChunkSize;
    end;
end;

{ 0x4A1C1C }
destructor TOSWDMemoryStream.Destroy;
begin
  if (FFileStream <> nil) and (FMode and 1 <> 0) then
  begin
    if FBufferCount > 0 then
      FFileStream.WriteBuffer(Memory^, FBufferCount);
    FFileStream.Free;
  end;
  inherited Destroy;
end;

{ 0x4A1C68: buffers writes in memory and flushes the buffer to the file when full }
function TOSWDMemoryStream.Write(const Buffer; Count: Longint): Longint;
var
  C: Integer;
begin
  C := Capacity;
  if C = 0 then
    Result := FFileStream.Write(Buffer, Count)
  else
  begin
    if C < FBufferCount + Count then
      if FFileStream <> nil then
      begin
        FFileStream.WriteBuffer(Memory^, FBufferCount);
        FBufferCount := 0;
        Position := 0;
      end;
    Result := inherited Write(Buffer, Count);
    Inc(FBufferCount, Count);
  end;
end;

{ ---------------------------------------------------------------- TOSWZipWriter }

{ 0x4A1CC4 }
constructor TOSWZipWriter.Create;
begin
  Create('');
end;

{ 0x4A1D00 }
constructor TOSWZipWriter.Create(const FileName: AnsiString);
begin
  FFileName := FileName;
  inherited Create;
end;

{ 0x4A1D44 }
destructor TOSWZipWriter.Destroy;
var
  Z: TZipFile;
begin
  if FFileName <> '' then
  begin
    Z := TZipFile.Create;
    Z.Sub_004A1174(ExtractFileName(FFileName), 0);
    Z.Sub_004A0F60(0, Memory, GetSize);
    Z.Sub_004A07EC(FFileName);
    Z.Free;
  end;
  inherited Destroy;
end;

{ ---------------------------------------------------------------- TOSWZipReader }

{ 0x4A1DEC }
constructor TOSWZipReader.Create;
begin
  Create('');
end;

{ 0x4A1E28 }
constructor TOSWZipReader.Create(const FileName: AnsiString);
var
  Z: TZipFile;
begin
  inherited Create;
  Z := TZipFile.Create;
  Z.Sub_004A0D20(FileName);
  if Z.Sub_004A1330 > 0 then
    FStream := TStringStream.Create(Z.Sub_004A0D74(0))
  else
    FStream := nil;
  Z.Free;
  FSource := nil;
end;

{ 0x4A1EF0 }
constructor TOSWZipReader.Create(Source: TStream; OwnsSource: Boolean);
var
  Z: TZipFile;
begin
  inherited Create;
  Z := TZipFile.Create;
  Z.Sub_004A0A78(Source);
  if Z.Sub_004A1330 > 0 then
    FStream := TStringStream.Create(Z.Sub_004A0D74(0))
  else
    FStream := nil;
  Z.Free;
  if OwnsSource then
    FSource := Source
  else
    FSource := nil;
end;

{ 0x4A1FC8 }
destructor TOSWZipReader.Destroy;
begin
  if FStream <> nil then FStream.Free;
  if FSource <> nil then FSource.Free;
  inherited Destroy;
end;

{ 0x4A2008 }
function TOSWZipReader.Read(var Buffer; Count: Longint): Longint;
begin
  if FStream <> nil then
    Result := FStream.Read(Buffer, Count)
  else
  begin
    { the original falls through to the abstract TStream.Read }
    Result := 0;
    AbstractError;
  end;
end;

{ 0x4A2024 }
function TOSWZipReader.Write(const Buffer; Count: Longint): Longint;
begin
  if FStream <> nil then
    Result := FStream.Write(Buffer, Count)
  else
  begin
    { the original falls through to the abstract TStream.Write }
    Result := 0;
    AbstractError;
  end;
end;

{ 0x4A2040 }
function TOSWZipReader.Seek(Offset: Longint; Origin: Word): Longint;
begin
  if FStream <> nil then
    Result := FStream.Seek(Offset, Origin)
  else
    Result := inherited Seek(Offset, Origin);
end;

{ 0x4A205C }
function TOSWZipReader.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  if FStream <> nil then
    Result := FStream.Seek(Offset, Origin)
  else
    Result := inherited Seek(Offset, Origin);
end;

initialization

finalization
  LastExistingFileName := '';

end.
