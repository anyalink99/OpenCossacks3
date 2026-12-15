unit OSWPak;

interface

uses Classes, {$IFDEF FPC}SyncObjs, {$ENDIF}OSWPersistentClasses;

type
  TOSWPakZCompressedMode = (pcNone, pcGood, pcFast, pcAuto); // @size $01

  TOSWPakHeader = {$IFDEF FPC}packed {$ENDIF}record // @size $18
    Signature: array[0..3] of Char; // @offset $00
    Encrypted: Integer; // @offset $04
    TableOffset: Int64; // @offset $08
    EntryCount: Int64; // @offset $10
  end;
  TOSWPakFileHeader = {$IFDEF FPC}packed {$ENDIF}record // @size $18
    Offset: Int64; // @offset $00
    Size: Int64; // @offset $08
    NameLength: Integer; // @offset $10
    Flags: Integer; // @offset $14
  end;
{$IFDEF FPC}
  {$IF SizeOf(TOSWPakHeader) <> 24}
    {$FATAL TOSWPakHeader wire size mismatch: expected 24 bytes}
  {$IFEND}
  {$IF SizeOf(TOSWPakFileHeader) <> 24}
    {$FATAL TOSWPakFileHeader wire size mismatch: expected 24 bytes}
  {$IFEND}
{$ENDIF}
  TOSWPakFileTable = record // @size $20
    FileName: AnsiString; // @offset $00
    Offset: Int64; // @offset $08
    Size: Int64; // @offset $10
    Stream: TStream; // @offset $18
    Flags: Integer; // @offset $1C
  end;
  TOSWPak = class;
  TOSWPakFileStream = class;
  TOSWPakCollection = class;

  TOSWPakCollection = class(TObject) // @size $08
  {$IFDEF FPC}
  private
    FLock: SyncObjs.TCriticalSection;
  {$ENDIF}
  public
    FPaks: TPersistentObjectList; // @offset $04
    constructor Create; virtual; // @addr $89CD54 @slot $00
    destructor Destroy; override; // @addr $89CD98
    procedure Clear; // @addr $89CDCC
    function GetCount: Integer; // @addr $89CDD8
    function GetPakByIndex(Index: Integer): TOSWPak; // @addr $89CDE0
    function LoadPackage(const FileName: AnsiString): TOSWPak; // @addr $89CDF4
    procedure RemovePackage(Pak: TOSWPak); // @addr $89CE34
    function GetPakByFile(const FileName: AnsiString): TOSWPak; // @addr $89CE40
    function FilePackage(const FileName: AnsiString): TOSWPak; // @addr $89CEE4
    function LoadFile(const FileName: AnsiString; InMemory: Boolean): TStream; // @addr $89CE80
    procedure GetDir(const Mask: AnsiString; List: TStringList); // @addr $89CF24
  end;

  TOSWPakFileStream = class(TStream) // @size $38
  public
    FOwner: TOSWPak; // @offset $04
    FEntry: TOSWPakFileTable; // @offset $08
    FStream: TStream; // @offset $28
    FPosition: Int64; // @offset $30
    function GetSize: Int64; override; // @addr $89CBC4 @slot $00
    function Read(var Buffer; Count: Integer): Integer; override; // @addr $89CBE0 @slot $0C
    function Write(const Buffer; Count: Integer): Integer; override; // @addr $89CC78 @slot $10
    procedure SetSize(NewSize: Longint); overload; override; // @addr $89CC7C @slot $04 @identity SetSize32
    procedure SetSize(const NewSize: Int64); overload; override; // @addr $89CC80 @slot $08
    function Seek(Offset: Longint; Origin: Word): Longint; overload; override; // @addr $89CC88 @slot $14 @identity Seek32
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; overload; override; // @addr $89CCA4 @slot $18
    constructor Create(AOwner: TOSWPak; const Entry: TOSWPakFileTable; InMemory: Boolean); virtual; // @addr $89CABC @slot $1C
    destructor Destroy; override; // @addr $89CB84
  end;

  TOSWPak = class(TObject) // @size $40
  {$IFDEF FPC}
  private
    FLock: SyncObjs.TCriticalSection;
    procedure RebuildFileNameIndex;
  {$ENDIF}
  public
    FOwner: TOSWPakCollection; // @offset $04
    FHeader: TOSWPakHeader; // @offset $08
    FStream: TStream; // @offset $20
    FFileName: AnsiString; // @offset $24
    FDirectory: AnsiString; // @offset $28
    FCompressed: Boolean; // @offset $2C
    FActiveStream: TOSWPakFileStream; // @offset $30
    FFileNames: TStringList; // @offset $34
    FEntries: array of TOSWPakFileTable; // @offset $38
    FLinearSearch: Boolean; // @offset $3C
    constructor Create(AOwner: TOSWPakCollection; const FileName: AnsiString); virtual; // @addr $89C250 @slot $00
    procedure LoadPackage; // @addr $89C3F8
    function GetCount: Integer; // @addr $89C6FC
    function GetFileNameByIndex(Index: Integer): AnsiString; // @addr $89C700
    function GetEncrypted: Integer; // @addr $89C720
    function GetFile(Index: Integer; InMemory: Boolean): TStream; overload; // @addr $89C910
    function NormalizeFilePath(const Path: AnsiString): AnsiString; // @addr $89C724
    function IndexOf(const FileName: AnsiString): Integer; // @addr $89C820
    procedure GetDir(const Mask: AnsiString; List: TStringList); // @addr $89C950
    destructor Destroy; override; // @addr $89C3B4
    procedure Clear; // @addr $89C664
    function FileStreamExists(const FileName: AnsiString): Boolean; // @unbound
    function GetFile(const FileName: AnsiString; InMemory: Boolean): TStream; overload; // @unbound @identity GetFileByName
    function GetFileSize(Index: Integer): Integer; overload; // @unbound
    function GetFileSize(const FileName: AnsiString): Integer; overload; // @unbound @identity GetFileSizeByName
    function AddFromStream(const FileName: AnsiString; Stream: TStream): Boolean; // @unbound
    function AddFromFile(const FileName, Directory: AnsiString): Boolean; // @unbound
    function CreateFile(const FileName, Directory: AnsiString; Mode: Word): TStream; // @unbound
    procedure RemoveFile(Index: Integer); overload; // @unbound
    procedure RemoveFile(const FileName: AnsiString); overload; // @unbound @identity RemoveFileByName
    procedure Extract(Index: Integer; const Destination: AnsiString); overload; // @unbound
    procedure Extract(const FileName, Destination: AnsiString); overload; // @unbound @identity ExtractByName
    procedure SavePackage; // @unbound
  end;

procedure EncryptBuffer(var Buffer; Offset, Count: Int64); // @addr $89C208
implementation

uses SysUtils, OSWFileStream, OSWApplicationFileIO{$IFNDEF LINUX}, Windows{$ENDIF};

var
  PakKey: array[0..15] of Byte = ($98, $83, $84, $8E, $82, $9F, $83, $92, $9E, $83, $82, $9A, $8F, $84, $9F, $89); // @addr $8FB30C

// @unit-initialization $89CF8C
// @unit-finalization $89CF5C

{ @routine $89C208 EncryptBuffer }
procedure EncryptBuffer(var Buffer; Offset, Count: Int64);
{$IFDEF FPC}
var
  I: Int64;
  P: PByte;
begin
  if Count <= 0 then Exit;
  P := @Buffer;
  for I := 0 to Count - 1 do
  begin
    P^ := P^ xor PakKey[Offset and 15];
    Inc(P);
    Inc(Offset);
  end;
end;
{$ELSE}
var
  I: Cardinal;
  Bytes: PByteArray;
begin
  Bytes := @Buffer;
  for I := 0 to Count - 1 do
  begin
    Bytes^[I] := Bytes^[I] xor PakKey[Offset and 15];
    Offset := Offset + 1;
  end;
end;
{$ENDIF}
{ @end $89C208 }

{ @routine $89C250 TOSWPak_Create }
constructor TOSWPak.Create(AOwner: TOSWPakCollection; const FileName: AnsiString);
begin
  inherited Create;
  {$IFDEF FPC}
  FLock := SyncObjs.TCriticalSection.Create;
  {$ENDIF}
  FFileNames := TStringList.Create;
  FFileNames.CaseSensitive := False;
  FFileNames.Sorted := True;
  FFileNames.Duplicates := dupAccept;
  FOwner := AOwner;
  FCompressed := False;
  FEntries := nil;
  if FCompressed then FHeader.Signature := 'PACZ' else FHeader.Signature := 'PACK';
  FHeader.EntryCount := 0;
  FHeader.TableOffset := 24;
  FStream := nil;
  FFileName := StringReplace(OSWDirSeparators(FileName), PathDelim + PathDelim, PathDelim, [rfReplaceAll, rfIgnoreCase]);
  FDirectory := ExtractFilePath(FFileName);
end;
{ @end $89C250 }

{ @routine $89C3B4 TOSWPak_Destroy }
destructor TOSWPak.Destroy;
begin
  Clear;
  if Assigned(FOwner) then FOwner.RemovePackage(Self);
  FFileNames.Free;
  {$IFDEF FPC}
  FLock.Free;
  {$ENDIF}
  inherited;
end;
{ @end $89C3B4 }

{$IFDEF FPC}
procedure TOSWPak.RebuildFileNameIndex;
var
  I, Cnt: Integer;
begin
  Cnt := Integer(FHeader.EntryCount);
  FFileNames.BeginUpdate;
  try
    FFileNames.Sorted := False;
    FFileNames.Clear;
    if Cnt > 0 then
    begin
      FFileNames.Capacity := Cnt;
      for I := Cnt - 1 downto 0 do
        FFileNames.AddObject(FEntries[I].FileName, TObject(PtrInt(I)));
    end;
    FFileNames.Sorted := True;
  finally
    FFileNames.EndUpdate;
  end;
end;
{$ENDIF}

procedure TOSWPak.SavePackage;
var
  Header: TOSWPakHeader;
  Entry: TOSWPakFileHeader;
  Offsets: array of Int64;
  I: Integer;
  Output, Input, PreviousStream: TStream;
  TemporaryName: AnsiString;
  Replaced: Boolean;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  FActiveStream := nil;
  FLinearSearch := False;
  Header := FHeader;
  if FCompressed then Header.Signature := 'PACZ' else Header.Signature := 'PACK';
  Header.Encrypted := 0;
  SetLength(Offsets, Header.EntryCount);
  TemporaryName := FFileName + '.new';
  Replaced := False;
  Output := TFileStream.Create(TemporaryName, fmCreate);
  try
    try
      Output.WriteBuffer(Header, SizeOf(Header));
      for I := 0 to Header.EntryCount - 1 do
      begin
        Offsets[I] := Output.Position;
        Input := GetFile(I, False);
        try
          Output.CopyFrom(Input, 0);
        finally
          Input.Free;
        end;
      end;
      Header.TableOffset := Output.Position;
      Output.Seek(0, soBeginning);
      Output.WriteBuffer(Header, SizeOf(Header));
      Output.Seek(Header.TableOffset, soBeginning);
      for I := 0 to Header.EntryCount - 1 do
      begin
        Entry.Offset := Offsets[I];
        Entry.Size := FEntries[I].Size;
        Entry.NameLength := Length(FEntries[I].FileName);
        Entry.Flags := 0;
        Output.WriteBuffer(Entry, SizeOf(Entry));
        if Entry.NameLength > 0 then
          Output.WriteBuffer(FEntries[I].FileName[1], Entry.NameLength);
      end;
    finally
      Output.Free;
    end;
    PreviousStream := FStream;
    FreeAndNil(FStream);
    try
      {$IFDEF LINUX}
      Replaced := OSWRenameFile(TemporaryName, FFileName);
      {$ELSE}
      Replaced := MoveFileEx(PChar(TemporaryName), PChar(FFileName), MOVEFILE_REPLACE_EXISTING);
      {$ENDIF}
      if not Replaced then RaiseLastOSError;
    finally
      if Replaced or Assigned(PreviousStream) then
        FStream := TFileStream.Create(FFileName, fmOpenRead or fmShareDenyWrite);
      for I := 0 to FHeader.EntryCount - 1 do
        if FEntries[I].Stream = PreviousStream then
          FEntries[I].Stream := FStream;
    end;
    FHeader := Header;
    for I := 0 to FHeader.EntryCount - 1 do
    begin
      if FEntries[I].Stream <> FStream then FEntries[I].Stream.Free;
      FEntries[I].Stream := FStream;
      FEntries[I].Offset := Offsets[I];
      FEntries[I].Flags := 0;
    end;
  finally
    if not Replaced then OSWDeleteFile(TemporaryName);
  end;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;

{ @routine $89C3F8 TOSWPak_LoadPackage }
procedure TOSWPak.LoadPackage;
var
  TablePosition: Cardinal;
  I: Integer;
  Handle: {$IFDEF FPC}THandle{$ELSE}Integer{$ENDIF};
  Header: TOSWPakFileHeader;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  Clear;
  Handle := FileOpen(FFileName, fmOpenRead or fmShareDenyWrite);
  if Handle <> {$IFDEF FPC}feInvalidHandle{$ELSE}-1{$ENDIF} then
  begin
    {$IFDEF FPC}
    FileClose(Handle);
    FStream := TFileStream.Create(FFileName, fmOpenRead or fmShareDenyWrite);
    {$ELSE}
    FStream := TFileStream.Create(Handle);
    {$ENDIF}
    FStream.ReadBuffer(FHeader, SizeOf(FHeader));
    if (FHeader.Signature <> 'PACK') and (FHeader.Signature <> 'PACZ') then
    begin
      Clear;
      raise Exception.Create(FFileName + ' - This is not Pak file');
    end
    else
    begin
      TablePosition := 0;
      SetLength(FEntries, FHeader.EntryCount);
      FStream.Seek(FHeader.TableOffset, soBeginning);
      for I := 0 to FHeader.EntryCount - 1 do
      begin
        FStream.Read(Header, SizeOf(Header));
        if GetEncrypted > 0 then EncryptBuffer(Header, TablePosition, SizeOf(Header));
        Inc(TablePosition, SizeOf(Header));
        FEntries[I].Offset := Header.Offset;
        FEntries[I].Size := Header.Size;
        FEntries[I].Stream := FStream;
        FEntries[I].Flags := Header.Flags;
        SetLength(FEntries[I].FileName, Header.NameLength);
        if Header.NameLength > 0 then FStream.Read(FEntries[I].FileName[1], Header.NameLength);
        if GetEncrypted > 0 then EncryptBuffer(FEntries[I].FileName[1], TablePosition, Header.NameLength);
        Inc(TablePosition, Header.NameLength);
      end;
      {$IFDEF FPC}
      RebuildFileNameIndex;
      {$ENDIF}
    end;
  end;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89C3F8 }

{ @routine $89C664 TOSWPak_Clear }
procedure TOSWPak.Clear;
var
  I: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  FActiveStream := nil;
  for I := GetCount - 1 downto 0 do
    if FEntries[I].Stream <> FStream then FEntries[I].Stream.Free;
  FEntries := nil;
  FHeader.EntryCount := 0;
  FHeader.TableOffset := 24;
  FStream.Free;
  FStream := nil;
  if FCompressed then FHeader.Signature := 'PACZ' else FHeader.Signature := 'PACK';
  FFileNames.Clear;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89C664 }

{ @routine $89C6FC TOSWPak_GetCount }
function TOSWPak.GetCount: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    Result := FHeader.EntryCount;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  Result := FHeader.EntryCount;
  {$ENDIF}
end;
{ @end $89C6FC }

{ @routine $89C700 TOSWPak_GetFileNameByIndex }
function TOSWPak.GetFileNameByIndex(Index: Integer): AnsiString;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    Result := FEntries[Index].FileName;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  Result := FEntries[Index].FileName;
  {$ENDIF}
end;
{ @end $89C700 }

{ @routine $89C720 TOSWPak_GetEncrypted }
function TOSWPak.GetEncrypted: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    Result := FHeader.Encrypted;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  Result := FHeader.Encrypted;
  {$ENDIF}
end;
{ @end $89C720 }

function TOSWPak.FileStreamExists(const FileName: AnsiString): Boolean;
begin
  Result := IndexOf(FileName) > -1;
end;

{ @routine $89C724 TOSWPak_NormalizeFilePath }
function TOSWPak.NormalizeFilePath(const Path: AnsiString): AnsiString;
var
  Normalized: AnsiString;
begin
  Normalized := StringReplace(OSWDirSeparators(Path), PathDelim + PathDelim, PathDelim, [rfReplaceAll, rfIgnoreCase]);
  Result := Normalized;
  if Pos(FDirectory, Result) = 1 then Delete(Result, 1, Length(FDirectory));
  if (Pos(('.' + PathDelim), Result) <> 1) and (Pos((':' + PathDelim), Result) = 0) then Result := ('.' + PathDelim) + Result;
end;
{ @end $89C724 }

{ @routine $89C820 TOSWPak_IndexOf }
function TOSWPak.IndexOf(const FileName: AnsiString): Integer;
var
  I: Integer;
  Name: AnsiString;
begin
  Result := -1;
  Name := NormalizeFilePath(FileName);
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  if FLinearSearch then
  begin
    for I := GetCount - 1 downto 0 do
      if SameText(FEntries[I].FileName, Name) then
      begin
        Result := I;
        Break;
      end;
  end
  else
  begin
    {$IFDEF FPC}
    if (FFileNames.Count = 0) and (FHeader.EntryCount > 0) then
      RebuildFileNameIndex;
    {$ELSE}
    if FFileNames.Count = 0 then
    begin
      FFileNames.BeginUpdate;
      for I := GetCount - 1 downto 0 do
        FFileNames.AddObject(FEntries[I].FileName, TObject(Integer(I)));
      FFileNames.EndUpdate;
    end;
    {$ENDIF}
    Result := FFileNames.IndexOf(Name);
    if Result <> -1 then Result := {$IFDEF FPC}PtrInt{$ELSE}Integer{$ENDIF}(FFileNames.Objects[Result]);
  end;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89C820 }

function TOSWPak.GetFile(const FileName: AnsiString; InMemory: Boolean): TStream; // @identity GetFileByName
var
  Index: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  Index := IndexOf(FileName);
  if Index >= 0 then Result := GetFile(Index, InMemory) else Result := nil;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;

{ @routine $89C910 TOSWPak_GetFile }
function TOSWPak.GetFile(Index: Integer; InMemory: Boolean): TStream;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    if (Index < 0) or (Index >= FHeader.EntryCount) then
      Result := nil
    else
      Result := TOSWPakFileStream.Create(Self, FEntries[Index], InMemory);
  finally
    FLock.Leave;
  end;
  {$ELSE}
  if (Index < 0) or (Index > FHeader.EntryCount) then
    Result := nil
  else
    Result := TOSWPakFileStream.Create(Self, FEntries[Index], InMemory);
  {$ENDIF}
end;
{ @end $89C910 }

function TOSWPak.GetFileSize(Index: Integer): Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    if (Index < 0) or (Index >= FHeader.EntryCount) then Result := 0 else Result := FEntries[Index].Size;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  if (Index < 0) or (Index >= FHeader.EntryCount) then Result := 0 else Result := FEntries[Index].Size;
  {$ENDIF}
end;

function TOSWPak.GetFileSize(const FileName: AnsiString): Integer; // @identity GetFileSizeByName
var
  Index: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  Index := IndexOf(FileName);
  if Index >= 0 then Result := GetFileSize(Index) else Result := -1;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;

function TOSWPak.AddFromStream(const FileName: AnsiString; Stream: TStream): Boolean;
var
  Name: AnsiString;
begin
  Result := False;
  Name := NormalizeFilePath(FileName);
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  if IndexOf(Name) >= 0 then Exit;
  if Length(FEntries) <= FHeader.EntryCount then SetLength(FEntries, FHeader.EntryCount + 128);
  FEntries[FHeader.EntryCount].FileName := Name;
  FEntries[FHeader.EntryCount].Offset := 0;
  FEntries[FHeader.EntryCount].Size := Stream.Size;
  FEntries[FHeader.EntryCount].Stream := Stream;
  FEntries[FHeader.EntryCount].Flags := 0;
  Inc(FHeader.EntryCount);
  FFileNames.Clear;
  Result := True;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;

function TOSWPak.AddFromFile(const FileName, Directory: AnsiString): Boolean;
begin
  Result := CreateFile(FileName, Directory, fmOpenRead or fmShareDenyNone) <> nil;
end;

function TOSWPak.CreateFile(const FileName, Directory: AnsiString; Mode: Word): TStream;
var
  Stream: TStream;
  Name: AnsiString;
begin
  Result := nil;
  Stream := nil;
  try
    Name := NormalizeFilePath(Directory + PathDelim + ExtractFileName(FileName));
    if IndexOf(Name) >= 0 then Exit;
    Stream := TFileStream.Create(FileName, Mode);
    if AddFromStream(Name, Stream) then Result := Stream else Stream.Free;
  except
    Stream.Free;
  end;
end;

procedure TOSWPak.RemoveFile(Index: Integer);
var
  I: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  if (Index < 0) or (Index >= FHeader.EntryCount) then Exit;
  if FEntries[Index].Stream <> FStream then FEntries[Index].Stream.Free;
  for I := Index to FHeader.EntryCount - 2 do FEntries[I] := FEntries[I + 1];
  Dec(FHeader.EntryCount);
  FFileNames.Clear;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;

procedure TOSWPak.RemoveFile(const FileName: AnsiString); // @identity RemoveFileByName
begin
  RemoveFile(IndexOf(FileName));
end;

procedure TOSWPak.Extract(Index: Integer; const Destination: AnsiString);
var
  Output, Input: TStream;
begin
  if (Destination = '') or (Index < 0) or (Index >= GetCount) then Exit;
  Output := nil;
  Input := nil;
  try
    Output := TFileStream.Create(Destination, fmCreate);
    Input := GetFile(Index, False);
    Output.CopyFrom(Input, 0);
  finally
    Input.Free;
    Output.Free;
  end;
end;

procedure TOSWPak.Extract(const FileName, Destination: AnsiString); // @identity ExtractByName
begin
  Extract(IndexOf(FileName), Destination);
end;

{ @routine $89C950 TOSWPak_GetDir }
procedure TOSWPak.GetDir(const Mask: AnsiString; List: TStringList);
var
  I: Integer;
  Path, Extension, BaseName, Candidate, CandidateExt, CandidateBase, Name: AnsiString;
begin
  Path := LowerCase(ExtractFilePath(Mask));
  Extension := LowerCase(ExtractFileExt(Mask));
  BaseName := LowerCase(OSWExtractFileName(Mask));
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  for I := 0 to GetCount - 1 do
  begin
    Candidate := LowerCase(GetFileNameByIndex(I));
    if Pos(Path, Candidate) = 1 then
    begin
      CandidateExt := ExtractFileExt(Candidate);
      CandidateBase := OSWExtractFileName(Candidate);
      if ((Extension = '.*') or (Extension = CandidateExt)) and
         ((BaseName = '*') or (BaseName = CandidateBase)) then
      begin
        Name := ExtractFileName(GetFileNameByIndex(I));
        if List.IndexOf(Name) = -1 then List.Add(Name);
      end;
    end;
  end;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89C950 }

{ @routine $89CABC TOSWPakFileStream_Create }
constructor TOSWPakFileStream.Create(AOwner: TOSWPak; const Entry: TOSWPakFileTable; InMemory: Boolean);
begin
  FOwner := AOwner;
  FEntry := Entry;
  FPosition := 0;
  if InMemory then
  begin
    FStream := TOSWMemoryStream.Create;
    FStream.Size := FEntry.Size;
    {$IFDEF FPC}
    if FEntry.Size > 0 then
    begin
      if FOwner <> nil then FOwner.FLock.Enter;
      try
        if FOwner <> nil then FOwner.FActiveStream := nil;
        FEntry.Stream.Seek(FEntry.Offset, soBeginning);
        FEntry.Stream.ReadBuffer(TMemoryStream(FStream).Memory^, FEntry.Size);
      finally
        if FOwner <> nil then FOwner.FLock.Leave;
      end;
    end;
    {$ELSE}
    FOwner.FActiveStream := nil;
    FEntry.Stream.Seek(FEntry.Offset, soBeginning);
    FEntry.Stream.ReadBuffer(TMemoryStream(FStream).Memory^, FEntry.Size);
    {$ENDIF}
    FEntry.Offset := 0;
    FStream.Position := 0;
  end
  else FStream := FEntry.Stream;
end;
{ @end $89CABC }

{ @routine $89CB84 TOSWPakFileStream_Destroy }
destructor TOSWPakFileStream.Destroy;
begin
  {$IFDEF FPC}
  if (FOwner <> nil) and (FStream = FEntry.Stream) then
  begin
    FOwner.FLock.Enter;
    try
      if FOwner.FActiveStream = Self then FOwner.FActiveStream := nil;
    finally
      FOwner.FLock.Leave;
    end;
  end;
  {$ELSE}
  if FOwner.FActiveStream = Self then FOwner.FActiveStream := nil;
  {$ENDIF}
  if FStream <> FEntry.Stream then FStream.Free;
  inherited;
end;
{ @end $89CB84 }

{ @routine $89CBC4 TOSWPakFileStream_GetSize }
function TOSWPakFileStream.GetSize: Int64;
begin
  Result := FEntry.Size;
end;
{ @end $89CBC4 }

{ @routine $89CBE0 TOSWPakFileStream_Read }
function TOSWPakFileStream.Read(var Buffer; Count: Integer): Integer;
var
  ReadCount: Integer;
begin
  {$IFDEF FPC}
  if FPosition + Count > FEntry.Size then ReadCount := Integer(FEntry.Size - FPosition)
  else ReadCount := Count;
  if ReadCount <= 0 then
  begin
    Result := 0;
    Exit;
  end;
  if (FOwner <> nil) and (FStream = FEntry.Stream) then
  begin
    FOwner.FLock.Enter;
    try
      if FOwner.FActiveStream <> Self then
      begin
        FStream.Seek(FPosition + FEntry.Offset, soBeginning);
        FOwner.FActiveStream := Self;
      end;
      Result := FStream.Read(Buffer, ReadCount);
    finally
      FOwner.FLock.Leave;
    end;
  end
  else
  begin
    if FStream.Position <> (FPosition + FEntry.Offset) then
      FStream.Seek(FPosition + FEntry.Offset, soBeginning);
    Result := FStream.Read(Buffer, ReadCount);
  end;
  if (Result > 0) and ((FEntry.Flags and 1) = 1) then
    EncryptBuffer(Buffer, FPosition, Result);
  FPosition := FPosition + Result;
  {$ELSE}
  if FOwner.FActiveStream <> Self then
  begin
    FStream.Seek(FPosition + FEntry.Offset, soBeginning);
    FOwner.FActiveStream := Self;
  end;
  if FPosition + Count > FEntry.Size then ReadCount := FEntry.Size - FPosition
  else ReadCount := Count;
  if ReadCount > 0 then
  begin
    Result := FStream.Read(Buffer, ReadCount);
    if (FEntry.Flags and 1) = 1 then EncryptBuffer(Buffer, FPosition, ReadCount);
    FPosition := FPosition + Result;
  end
  else Result := 0;
  {$ENDIF}
end;
{ @end $89CBE0 }

{ @routine $89CC78 TOSWPakFileStream_Write }
function TOSWPakFileStream.Write(const Buffer; Count: Integer): Integer;
begin
  Result := 0;
end;
{ @end $89CC78 }

{ @routine $89CC7C TOSWPakFileStream_SetSize32 }
procedure TOSWPakFileStream.SetSize(NewSize: Longint); // @identity SetSize32
begin
end;
{ @end $89CC7C }

{ @routine $89CC80 TOSWPakFileStream_SetSize }
procedure TOSWPakFileStream.SetSize(const NewSize: Int64);
begin
end;
{ @end $89CC80 }

{ @routine $89CC88 TOSWPakFileStream_Seek32 }
function TOSWPakFileStream.Seek(Offset: Longint; Origin: Word): Longint; // @identity Seek32
begin
  Result := Longint(Seek(Int64(Offset), TSeekOrigin(Origin)));
end;
{ @end $89CC88 }

{ @routine $89CCA4 TOSWPakFileStream_Seek }
function TOSWPakFileStream.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  {$IFDEF FPC}
  if (FOwner <> nil) and (FStream = FEntry.Stream) then
  begin
    FOwner.FLock.Enter;
    try
      if FOwner.FActiveStream = Self then FOwner.FActiveStream := nil;
    finally
      FOwner.FLock.Leave;
    end;
  end;
  {$ELSE}
  if FOwner.FActiveStream = Self then FOwner.FActiveStream := nil;
  {$ENDIF}
  case Origin of
    soBeginning: FPosition := Offset;
    soCurrent: FPosition := FPosition + Offset;
    soEnd: FPosition := FEntry.Size + Offset;
  end;
  if FPosition < 0 then FPosition := 0
  else if FPosition > FEntry.Size then FPosition := FEntry.Size;
  Result := FPosition;
end;
{ @end $89CCA4 }

{ @routine $89CD54 TOSWPakCollection_Create }
constructor TOSWPakCollection.Create;
begin
  inherited Create;
  {$IFDEF FPC}
  FLock := SyncObjs.TCriticalSection.Create;
  {$ENDIF}
  FPaks := TPersistentObjectList.Create;
end;
{ @end $89CD54 }

{ @routine $89CD98 TOSWPakCollection_Destroy }
destructor TOSWPakCollection.Destroy;
begin
  Clear;
  FPaks.Free;
  {$IFDEF FPC}
  FLock.Free;
  {$ENDIF}
  inherited;
end;
{ @end $89CD98 }

{ @routine $89CDCC TOSWPakCollection_Clear }
procedure TOSWPakCollection.Clear;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    FPaks.Clean;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  FPaks.Clean;
  {$ENDIF}
end;
{ @end $89CDCC }

{ @routine $89CDD8 TOSWPakCollection_GetCount }
function TOSWPakCollection.GetCount: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    Result := FPaks.Count;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  Result := FPaks.Count;
  {$ENDIF}
end;
{ @end $89CDD8 }

{ @routine $89CDE0 TOSWPakCollection_GetPakByIndex }
function TOSWPakCollection.GetPakByIndex(Index: Integer): TOSWPak;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    Result := TOSWPak(FPaks.Get(Index));
  finally
    FLock.Leave;
  end;
  {$ELSE}
  Result := TOSWPak(FPaks.Get(Index));
  {$ENDIF}
end;
{ @end $89CDE0 }

{ @routine $89CDF4 TOSWPakCollection_LoadPackage }
function TOSWPakCollection.LoadPackage(const FileName: AnsiString): TOSWPak;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  Result := GetPakByFile(FileName);
  if Result = nil then
  begin
    Result := TOSWPak.Create(Self, FileName);
    FPaks.Add(Result);
    Result.LoadPackage;
  end;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89CDF4 }

{ @routine $89CE34 TOSWPakCollection_RemovePackage }
procedure TOSWPakCollection.RemovePackage(Pak: TOSWPak);
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
    FPaks.Remove(Pak);
  finally
    FLock.Leave;
  end;
  {$ELSE}
  FPaks.Remove(Pak);
  {$ENDIF}
end;
{ @end $89CE34 }

{ @routine $89CE40 TOSWPakCollection_GetPakByFile }
function TOSWPakCollection.GetPakByFile(const FileName: AnsiString): TOSWPak;
var
  I: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  for I := GetCount - 1 downto 0 do
  begin
    Result := GetPakByIndex(I);
    if SameText(Result.FFileName, FileName) then Exit;
  end;
  Result := nil;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89CE40 }

{ @routine $89CE80 TOSWPakCollection_LoadFile }
function TOSWPakCollection.LoadFile(const FileName: AnsiString; InMemory: Boolean): TStream;
var
  I, Index: Integer;
  {$IFDEF FPC}
  Pak: TOSWPak;
  {$ENDIF}
begin
  if FastFileExists(FileName) then
  begin
    Result := nil;
    Exit;
  end;
  {$IFDEF FPC}
  FLock.Enter;
  try
    for I := FPaks.Count - 1 downto 0 do
    begin
      Pak := TOSWPak(FPaks.Get(I));
      Index := Pak.IndexOf(FileName);
      if Index >= 0 then
      begin
        Result := Pak.GetFile(Index, InMemory);
        Exit;
      end;
    end;
    Result := nil;
  finally
    FLock.Leave;
  end;
  {$ELSE}
  for I := GetCount - 1 downto 0 do
  begin
    Index := GetPakByIndex(I).IndexOf(FileName);
    if Index >= 0 then
    begin
      Result := GetPakByIndex(I).GetFile(Index, InMemory);
      Exit;
    end;
  end;
  Result := nil;
  {$ENDIF}
end;
{ @end $89CE80 }

{ @routine $89CEE4 TOSWPakCollection_FilePackage }
function TOSWPakCollection.FilePackage(const FileName: AnsiString): TOSWPak;
var
  I: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  for I := GetCount - 1 downto 0 do
  begin
    Result := GetPakByIndex(I);
    if Result.IndexOf(FileName) >= 0 then Exit;
  end;
  Result := nil;
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89CEE4 }

{ @routine $89CF24 TOSWPakCollection_GetDir }
procedure TOSWPakCollection.GetDir(const Mask: AnsiString; List: TStringList);
var
  I: Integer;
begin
  {$IFDEF FPC}
  FLock.Enter;
  try
  {$ENDIF}
  for I := GetCount - 1 downto 0 do
    GetPakByIndex(I).GetDir(Mask, List);
  {$IFDEF FPC}
  finally
    FLock.Leave;
  end;
  {$ENDIF}
end;
{ @end $89CF24 }

end.
