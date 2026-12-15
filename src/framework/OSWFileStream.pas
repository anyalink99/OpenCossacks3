unit OSWFileStream;

interface

uses Classes;

type
  TOSWProgressStreamPositionChange = procedure(Sender: TObject) of object;

{$IFDEF LINUX}
  TOSWFileStream = class(THandleStream)
  public
    constructor Create(const FileName: AnsiString; Mode: Word); overload;
    constructor Create(const FileName: AnsiString; Mode: Word; Rights: Cardinal); overload;
    destructor Destroy; override;
  end;
{$ENDIF}

  TOSWMemoryStream = class(TMemoryStream) // @size $1C
  public
    FFileName: AnsiString; // @offset $14
    FMode: Word; // @offset $18
    constructor Create; overload; virtual; // @addr $4A1974 @slot $20
    constructor Create(const FileName: AnsiString; Mode: Word); overload; virtual; // @addr $4A19B0 @slot $24 @identity CreateFromFile
    destructor Destroy; override; // @addr $4A1A28
    function Write(const Buffer; Count: Integer): Integer; override; // @addr $4A1A70 @slot $10
  end;

  TOSWProgressStream = class(TStream) // @size $10
  private
    FStream: TStream; // @offset $04
    FOnProgress: TOSWProgressStreamPositionChange; // @offset $08
  public
    constructor Create(Source: TStream; OnProgress: TOSWProgressStreamPositionChange); virtual; // @addr $4A18F8 @slot $1C
    destructor Destroy; override; // @addr $4A1944
    function GetPositionPercent: Integer; // @addr $4A1810
    function Read(var Buffer; Count: Integer): Integer; override; // @addr $4A187C @slot $0C
    function Write(const Buffer; Count: Integer): Integer; override; // @addr $4A18A0 @slot $10
    function Seek(Offset: Longint; Origin: Word): Longint; overload; override; // @addr $4A18C4 @slot $14 @identity Seek32
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; overload; override; // @addr $4A18D0 @slot $18
  published
    property PositionPercent: Integer read GetPositionPercent;
    property OnFileStreamPositionChange: TOSWProgressStreamPositionChange read FOnProgress write FOnProgress;
  end;

  TOSWDMemoryStream = class(TMemoryStream) // @size $24
  public
    FMode: Word; // @offset $14
    FFileName: AnsiString; // @offset $18
    FBufferedBytes: Integer; // @offset $1C
    FDestination: TStream; // @offset $20
    constructor Create; overload; virtual; // @addr $4A1B3C @slot $20 @identity CreateEmpty
    constructor Create(const FileName: AnsiString; Mode: Word); overload; virtual; // @addr $4A1B78 @slot $24
    destructor Destroy; override; // @addr $4A1C1C
    function Write(const Buffer; Count: Integer): Integer; override; // @addr $4A1C68 @slot $10
  end;

  TOSWZipWriter = class(TMemoryStream) // @size $18
  public
    FFileName: AnsiString; // @offset $14
    constructor Create; overload; virtual; // @addr $4A1CC4 @slot $20 @identity CreateEmpty
    constructor Create(const FileName: AnsiString); overload; virtual; // @addr $4A1D00 @slot $24
    destructor Destroy; override; // @addr $4A1D44
  end;

  TOSWZipReader = class(TStream) // @size $0C
  public
    FData: TStringStream; // @offset $04
    FSource: TStream; // @offset $08
    constructor Create; overload; virtual; // @addr $4A1DEC @slot $1C
    constructor Create(const FileName: AnsiString); overload; virtual; // @addr $4A1E28 @slot $20 @identity CreateFromFile
    constructor Create(Stream: TStream; OwnsStream: Boolean); overload; virtual; // @addr $4A1EF0 @slot $24 @identity CreateFromStream
    destructor Destroy; override; // @addr $4A1FC8
    function Read(var Buffer; Count: Integer): Integer; override; // @addr $4A2008 @slot $0C
    function Write(const Buffer; Count: Integer): Integer; override; // @addr $4A2024 @slot $10
    function Seek(Offset: Longint; Origin: Word): Longint; overload; override; // @addr $4A2040 @slot $14 @identity Seek32
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; overload; override; // @addr $4A205C @slot $18
  end;

function BackToSlash(Value: AnsiString): AnsiString; // @unbound
{$IFDEF LINUX}
function GetLastError: Integer;
function FastFileOpen(const FileName: AnsiString; Mode: Cardinal): Integer;
{$ENDIF}
function FastFileExists(const FileName: AnsiString): Boolean; // @addr $4A1708
function SlashToBack(Value: AnsiString): AnsiString; // @addr $4A1750
function OSWDirSeparators(const FileName: AnsiString): AnsiString; // @addr $4A17E8
function OSWExpandFileName(const FileName: AnsiString): AnsiString; // @addr $4A17FC
function GetFreeMemoryBiggestChunkSize: Integer; // @addr $4A1AC4

implementation

// @unit-initialization $4A20DC
// @unit-finalization $4A20A0

uses SysUtils, {$IFDEF LINUX}LazFileUtils, BaseUnix, RTLConsts, {$ENDIF}{$IFNDEF FPC}FastMM4, {$ENDIF}OSWZipFile;

var
  LastExistingDiskFile: AnsiString = ''; // @addr $8F4A5C

{$IFDEF LINUX}
const
  DefaultFileRights = $1B6; { rw-rw-rw- before the process umask }

function GetLastError: Integer;
begin
  Result := GetLastOSError;
end;

{$ENDIF}

{ @routine $4A1708 FastFileExists }
function FastFileExists(const FileName: AnsiString): Boolean;
begin
  if (FileName <> '') and SameText(LastExistingDiskFile, FileName) then
    Result := True
  else
  begin
    Result := (FileName <> '') and FileExists({$IFDEF LINUX}OSWDirSeparators(FileName){$ELSE}FileName{$ENDIF});
    if Result then LastExistingDiskFile := FileName;
  end;
end;
{ @end $4A1708 }

{$IFDEF LINUX}
function FastFileOpen(const FileName: AnsiString; Mode: Cardinal): Integer;
const
  F_WRLCK = 1;
  ShareLocks: array[0..4] of Byte = (0, F_WRLCK, 0, 0, 0);
var
  Handle: Integer;
  Share: Byte;
  Lock: FLock;
begin
  Result := -1;
  if not FileExists(FileName) then Exit;
  if (Mode and 3 > fmOpenReadWrite) or (Mode and $F0 > fmShareDenyNone) then Exit;
  Handle := fpOpen(PChar(FileName), Mode and 3, DefaultFileRights);
  if Handle = -1 then Exit;
  Share := (Mode and $F0) shr 4;
  if ShareLocks[Share] <> 0 then
  begin
    Lock.l_whence := 0;
    Lock.l_start := 0;
    Lock.l_len := 0;
    Lock.l_type := ShareLocks[Share];
    if fpFcntl(Handle, F_SETLK, Lock) = -1 then
    begin
      fpClose(Handle);
      Exit;
    end;
  end;
  Result := Handle;
end;
{$ENDIF}

function BackToSlash(Value: AnsiString): AnsiString;
var
  I: Integer;
begin
  SetLength(Result, Length(Value));
  for I := 1 to Length(Value) do
    if Value[I] = '\' then Result[I] := '/' else Result[I] := Value[I];
end;

{ @routine $4A1750 SlashToBack }
function SlashToBack(Value: AnsiString): AnsiString;
var
  I: Integer;
begin
  SetLength(Result, Length(Value));
  for I := 1 to Length(Value) do
    if Value[I] = '/' then Result[I] := '\' else Result[I] := Value[I];
end;
{ @end $4A1750 }

{ @routine $4A17E8 OSWDirSeparators }
function OSWDirSeparators(const FileName: AnsiString): AnsiString;
begin
  {$IFDEF LINUX}
  Result := SetDirSeparators(FileName);
  if (Length(Result) >= 2) and (Result[1] = '.') and (Result[2] = '/') then
    Delete(Result, 1, 2);
  {$ELSE}
  Result := SlashToBack(FileName);
  {$ENDIF}
end;
{ @end $4A17E8 }

{ @routine $4A17FC OSWExpandFileName }
function OSWExpandFileName(const FileName: AnsiString): AnsiString;
begin
  Result := {$IFDEF LINUX}ExpandFileNameUTF8{$ELSE}ExpandFileName{$ENDIF}(FileName);
end;
{ @end $4A17FC }

{$IFDEF LINUX}
constructor TOSWFileStream.Create(const FileName: AnsiString; Mode: Word);
var
  Rights: Cardinal;
begin
  Rights := DefaultFileRights;
  Create(FileName, Mode, Rights);
end;

constructor TOSWFileStream.Create(const FileName: AnsiString; Mode: Word; Rights: Cardinal);
begin
  if Mode = fmCreate then
  begin
    inherited Create(FileCreate(FileName, Rights));
    if Handle < 0 then
      raise EFCreateError.CreateResFmt(@SFCreateErrorEx, [OSWExpandFileName(FileName), SysErrorMessage(GetLastError)]);
  end
  else
  begin
    inherited Create(FastFileOpen(FileName, Mode));
    if Handle < 0 then
      raise EFOpenError.CreateResFmt(@SFOpenErrorEx, [OSWExpandFileName(FileName), SysErrorMessage(GetLastError)]);
  end;
end;

destructor TOSWFileStream.Destroy;
begin
  if Handle >= 0 then FileClose(Handle);
  inherited Destroy;
end;
{$ENDIF}

{ @routine $4A1810 TOSWProgressStream_GetPositionPercent }
function TOSWProgressStream.GetPositionPercent: Integer;
var
  Progress: TOSWProgressStreamPositionChange;
  TotalSize: Int64;
begin
  Progress := FOnProgress;
  FOnProgress := nil;
  try
    TotalSize := Size;
    if TotalSize > 0 then
      Result := Round(Position * (100 / TotalSize))
    else
      Result := 0;
  finally
    FOnProgress := Progress;
  end;
end;
{ @end $4A1810 }

{ @routine $4A187C TOSWProgressStream_Read }
function TOSWProgressStream.Read(var Buffer; Count: Integer): Integer;
begin
  Result := FStream.Read(Buffer, Count);
  if Assigned(FOnProgress) then
    FOnProgress(Self);
end;
{ @end $4A187C }

{ @routine $4A18A0 TOSWProgressStream_Write }
function TOSWProgressStream.Write(const Buffer; Count: Integer): Integer;
begin
  Result := FStream.Write(Buffer, Count);
  if Assigned(FOnProgress) then
    FOnProgress(Self);
end;
{ @end $4A18A0 }

{ @routine $4A18C4 TOSWProgressStream_Seek32 }
function TOSWProgressStream.Seek(Offset: Longint; Origin: Word): Longint; // @identity Seek32
begin
  Result := FStream.Seek(Offset, Origin);
end;
{ @end $4A18C4 }

{ @routine $4A18D0 TOSWProgressStream_Seek }
function TOSWProgressStream.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  Result := FStream.Seek(Offset, Origin);
end;
{ @end $4A18D0 }

{ @routine $4A18F8 TOSWProgressStream_Create }
constructor TOSWProgressStream.Create(Source: TStream; OnProgress: TOSWProgressStreamPositionChange);
begin
  FStream := Source;
  FOnProgress := OnProgress;
  inherited Create;
end;
{ @end $4A18F8 }

{ @routine $4A1944 TOSWProgressStream_Destroy }
destructor TOSWProgressStream.Destroy;
begin
  FStream.Free;
  inherited Destroy;
end;
{ @end $4A1944 }

{ @routine $4A1974 TOSWMemoryStream_Create }
constructor TOSWMemoryStream.Create;
begin
  Create('', 0);
end;
{ @end $4A1974 }

{ @routine $4A19B0 TOSWMemoryStream_CreateFromFile }
constructor TOSWMemoryStream.Create(const FileName: AnsiString; Mode: Word); // @identity CreateFromFile
begin
  FFileName := FileName;
  FMode := Mode;
  inherited Create;
  if (FFileName <> '') and ((Mode and fmOpenWrite) = 0){$IFDEF FPC} and ((Mode and fmCreate) <> fmCreate){$ENDIF} then
  begin
    LoadFromFile(FileName);
    Position := 0;
  end;
end;
{ @end $4A19B0 }

{ @routine $4A1A28 TOSWMemoryStream_Destroy }
destructor TOSWMemoryStream.Destroy;
begin
  if (FFileName <> '') and (((FMode and fmOpenWrite) <> 0){$IFDEF FPC} or ((FMode and fmCreate) = fmCreate){$ENDIF}) then
  begin
    Position := 0;
    SaveToFile(FFileName);
  end;
  inherited Destroy;
end;
{ @end $4A1A28 }

{ @routine $4A1A70 TOSWMemoryStream_Write }
function TOSWMemoryStream.Write(const Buffer; Count: Integer): Integer;
var
  MinimumCapacity, Growth: {$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF};
begin
  MinimumCapacity := Position + Count;
  if MinimumCapacity > Capacity then
  begin
    if MinimumCapacity > 64 then
      Growth := MinimumCapacity div 4
    else if MinimumCapacity > 8 then
      Growth := 16
    else
      Growth := 4;
    Capacity := MinimumCapacity + Growth;
  end;
  Result := inherited Write(Buffer, Count);
end;
{ @end $4A1A70 }

{ @routine $4A1AC4 GetFreeMemoryBiggestChunkSize }
function GetFreeMemoryBiggestChunkSize: Integer;
{$IFDEF FPC}
begin
  Result := 1024 * 1024;
{$ELSE}
var
  MemoryMap: TMemoryMap;
  Index, CurrentLength, LargestLength: Integer;
begin
  GetMemoryMap(MemoryMap);
  LargestLength := 0;
  CurrentLength := 0;
  for Index := 0 to $7FFF do
    if MemoryMap[Index] = csUnallocated then
      Inc(CurrentLength)
    else
    begin
      if CurrentLength > LargestLength then LargestLength := CurrentLength;
      CurrentLength := 0;
    end;
  LargestLength := LargestLength * 65536;
  if LargestLength div 1024 div 1024 > 1 then
    Result := 1024 * 1024
  else
    Result := LargestLength;
{$ENDIF}
end;
{ @end $4A1AC4 }

{ @routine $4A1B3C TOSWDMemoryStream_CreateEmpty }
constructor TOSWDMemoryStream.Create; // @identity CreateEmpty
begin
  Create('', 0);
end;
{ @end $4A1B3C }

{ @routine $4A1B78 TOSWDMemoryStream_Create }
constructor TOSWDMemoryStream.Create(const FileName: AnsiString; Mode: Word);
begin
  FFileName := FileName;
  FMode := Mode;
  inherited Create;
  FBufferedBytes := 0;
  FDestination := nil;
  if FFileName <> '' then
  begin
    if ((Mode and fmOpenWrite) = 0){$IFDEF FPC} and ((Mode and fmCreate) <> fmCreate){$ENDIF} then
    begin
      LoadFromFile(FileName);
      Position := 0;
    end
    else
    begin
      FDestination := TFileStream.Create(FileName, Mode);
      Capacity := GetFreeMemoryBiggestChunkSize;
    end;
  end;
end;
{ @end $4A1B78 }

{ @routine $4A1C1C TOSWDMemoryStream_Destroy }
destructor TOSWDMemoryStream.Destroy;
begin
  if (FDestination <> nil) and (((FMode and fmOpenWrite) <> 0){$IFDEF FPC} or ((FMode and fmCreate) = fmCreate){$ENDIF}) then
  begin
    if FBufferedBytes > 0 then FDestination.WriteBuffer(Memory^, FBufferedBytes);
    FDestination.Free;
  end;
  inherited Destroy;
end;
{ @end $4A1C1C }

{ @routine $4A1C68 TOSWDMemoryStream_Write }
function TOSWDMemoryStream.Write(const Buffer; Count: Integer): Integer;
begin
  if (Capacity = 0) and (FDestination <> nil) then
    Result := FDestination.Write(Buffer, Count)
  else
  begin
    if FBufferedBytes + Count > Capacity then
    begin
      if (FDestination <> nil) and (FBufferedBytes > 0) then
      begin
        FDestination.WriteBuffer(Memory^, FBufferedBytes);
        FBufferedBytes := 0;
        Position := 0;
      end;
    end;
    Result := inherited Write(Buffer, Count);
    FBufferedBytes := FBufferedBytes + Count;
  end;
end;
{ @end $4A1C68 }

{ @routine $4A1CC4 TOSWZipWriter_CreateEmpty }
constructor TOSWZipWriter.Create; // @identity CreateEmpty
begin
  Create('');
end;
{ @end $4A1CC4 }

{ @routine $4A1D00 TOSWZipWriter_Create }
constructor TOSWZipWriter.Create(const FileName: AnsiString);
begin
  FFileName := FileName;
  inherited Create;
end;
{ @end $4A1D00 }

{ @routine $4A1D44 TOSWZipWriter_Destroy }
destructor TOSWZipWriter.Destroy;
var
  Archive: TZipFile;
begin
  if FFileName <> '' then
  begin
    Archive := TZipFile.Create;
    Archive.AddFile(ExtractFileName(FFileName), 0);
    Archive.SetUncompressedBuffer(0, Memory, Size);
    Archive.SaveToFile(FFileName);
    Archive.Free;
  end;
  inherited Destroy;
end;
{ @end $4A1D44 }

{ @routine $4A1DEC TOSWZipReader_Create }
constructor TOSWZipReader.Create;
begin
  Create('');
end;
{ @end $4A1DEC }

{ @routine $4A1E28 TOSWZipReader_CreateFromFile }
constructor TOSWZipReader.Create(const FileName: AnsiString); // @identity CreateFromFile
var
  Archive: TZipFile;
begin
  inherited Create;
  Archive := TZipFile.Create;
  Archive.LoadFromFile(FileName);
  if Archive.GetCount > 0 then
    FData := TStringStream.Create(Archive.GetUncompressed(0))
  else
    FData := nil;
  Archive.Free;
  FSource := nil;
end;
{ @end $4A1E28 }

{ @routine $4A1EF0 TOSWZipReader_CreateFromStream }
constructor TOSWZipReader.Create(Stream: TStream; OwnsStream: Boolean); // @identity CreateFromStream
var
  Archive: TZipFile;
begin
  inherited Create;
  Archive := TZipFile.Create;
  Archive.LoadFromStream(Stream);
  if Archive.GetCount > 0 then
    FData := TStringStream.Create(Archive.GetUncompressed(0))
  else
    FData := nil;
  Archive.Free;
  if OwnsStream then FSource := Stream else FSource := nil;
end;
{ @end $4A1EF0 }

{ @routine $4A1FC8 TOSWZipReader_Destroy }
destructor TOSWZipReader.Destroy;
begin
  if FData <> nil then FData.Free;
  if FSource <> nil then FSource.Free;
  inherited Destroy;
end;
{ @end $4A1FC8 }

{ @routine $4A2008 TOSWZipReader_Read }
function TOSWZipReader.Read(var Buffer; Count: Integer): Integer;
begin
  if Assigned(FData) then
    Result := FData.Read(Buffer, Count)
  else
    Result := inherited Read(Buffer, Count);
end;
{ @end $4A2008 }

{ @routine $4A2024 TOSWZipReader_Write }
function TOSWZipReader.Write(const Buffer; Count: Integer): Integer;
begin
  if Assigned(FData) then
    Result := FData.Write(Buffer, Count)
  else
    Result := inherited Write(Buffer, Count);
end;
{ @end $4A2024 }

{ @routine $4A2040 TOSWZipReader_Seek32 }
function TOSWZipReader.Seek(Offset: Longint; Origin: Word): Longint; // @identity Seek32
begin
  if FData <> nil then
    Result := FData.Seek(Offset, Origin)
  else
    Result := inherited Seek(Offset, Origin);
end;
{ @end $4A2040 }

{ @routine $4A205C TOSWZipReader_Seek }
function TOSWZipReader.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  if FData <> nil then
    Result := FData.Seek(Offset, Origin)
  else
    Result := inherited Seek(Offset, Origin);
end;
{ @end $4A205C }

initialization
finalization
end.
