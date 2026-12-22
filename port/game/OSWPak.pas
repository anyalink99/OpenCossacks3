unit OSWPak;
{$I oc3.inc}

{ Pak archives of the game (PACK/PACZ): header, file table, per-entry read streams and the collection of
  loaded paks. Ported from this repository's decomp/ recovery and the game binary (0x89C208..0x89CF8C).
  The on-disk header (24 bytes) and table entries (24 bytes + name) are read exactly like the original;
  entries and names are XOR-ed with the 16-byte key when the header mode is > 0, file data when the
  entry flag bit 0 is set. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses;

type
  TOSWPakFileTable = record
    FileName: AnsiString;                     { 00 }
    Reserved: Integer;                        { 04 }
    Offset, Size: Int64;                      { 08 }
    Stream: TStream;                          { 18 }
    Flags: Integer;                           { 1C }
  end;
  TOSWPakFileTables = array of TOSWPakFileTable;

  { on-disk header: 24 bytes, read with ReadBuffer(Header, 24) }
  TOSWPakHeader = packed record
    Magic: array[0..3] of AnsiChar;           { 00 }
    Mode: LongInt;                            { 04 }
    TableOffset, Count: Int64;                { 08 }
  end;

  { on-disk table entry: 24 bytes followed by NameLength name bytes }
  TOSWPakDiskEntry = packed record
    Offset, Size: Int64;                      { 00 }
    NameLength, Flags: LongInt;               { 10 }
  end;

  TOSWPak = class;

  TOSWPakCollection = class(TObject)
  public
    FItems: TPersistentObjectList;            { 04 }
    constructor Create;
    destructor Destroy; override;
    procedure Sub_0089CDCC;                                        { Clear }
    function Sub_0089CDD8: Integer;                                { Count }
    function Sub_0089CDE0(Index: Integer): TOSWPak;                { Items }
    function Sub_0089CDF4(const FileName: AnsiString): TOSWPak;    { add (load) a pak }
    function Sub_0089CE34(Pak: TOSWPak): Integer;                  { Remove }
    function Sub_0089CE40(const FileName: AnsiString): TOSWPak;    { find a loaded pak }
    function Sub_0089CE80(const FileName: AnsiString; InMemory: Boolean): TStream; { open a file }
    function Sub_0089CEE4(const FileName: AnsiString): TOSWPak;    { pak containing a file }
    procedure Sub_0089CF24(const Path: AnsiString; List: TStrings); { list files }
  end;

  TOSWPakFileStream = class(TStream)
  public
    FPak: TOSWPak;                            { 04 }
    FEntry: TOSWPakFileTable;                 { 08 }
    FBacking: TStream;                        { 28 }
    FReserved: Integer;                       { 2C }
    FCursor: Int64;                           { 30 }
  protected
    function GetSize: Int64; override;
    procedure SetSize(NewSize: Longint); override;
    procedure SetSize(const NewSize: Int64); override;
  public
    constructor Create(AOwner: TOSWPak; const AEntry: TOSWPakFileTable; InMemory: Boolean);
    destructor Destroy; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; override;
  end;

  TOSWPak = class(TObject)
  public
    FOwner: TOSWPakCollection;                { 04 }
    FHeader: TOSWPakHeader;                   { 08 }
    FStream: THandleStream;                   { 20 }
    FFileName, FBasePath: AnsiString;         { 24 }
    FPackedMagic: Boolean;                    { 2C }
    FActive: TOSWPakFileStream;               { 30 }
    FNames: TStringList;                      { 34 }
    FTable: TOSWPakFileTables;                { 38 }
    FLinearSearch: Boolean;                   { 3C }
    constructor Create(AOwner: TOSWPakCollection; const FileName: AnsiString);
    destructor Destroy; override;
    procedure Sub_0089C3F8;                                        { Load }
    procedure Clear;                                               { 0x89C664 }
    function dep_0089C6FC: Integer;                                { entry count }
    function Sub_0089C6FC: Integer;
    function Sub_0089C700(Index: Integer): AnsiString;             { entry name }
    function Sub_0089C720: Integer;                                { header mode }
    function Sub_0089C724(const FileName: AnsiString): AnsiString; { normalize a name }
    function Sub_0089C820(const FileName: AnsiString): Integer;    { find an entry }
    function Sub_0089C910(Index: Integer; InMemory: Boolean): TStream; { open an entry }
    procedure Sub_0089C950(const Mask: AnsiString; List: TStrings); { list files }
  end;

const
  { 0x8FB30C }
  PakXorKey: array[0..15] of Byte = (152, 131, 132, 142, 130, 159, 131, 146, 158, 131, 130, 154, 143, 132, 159, 137);

procedure Sub_0089C208(Buffer: Pointer; Position, Count: Int64);   { XOR a buffer with the pak key }

implementation

uses
  OSWFileStream, OSWApplicationFileIO;

{$Q-}{$R-}

procedure Sub_0089C208(Buffer: Pointer; Position, Count: Int64);
var
  I, N: Cardinal;
begin
  { the original loop counts the low 32 bits of Count down to zero (a zero count wraps like the original) }
  N := Cardinal(Count);
  I := 0;
  repeat
    PByte(Buffer)[I] := PByte(Buffer)[I] xor PakXorKey[Position and $F];
    Position := Position + 1;
    Inc(I);
    Dec(N);
  until N = 0;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWPak }

constructor TOSWPak.Create(AOwner: TOSWPakCollection; const FileName: AnsiString);
begin
  inherited Create;
  FNames := TStringList.Create;
  FNames.CaseSensitive := False;
  FNames.Sorted := True;
  FNames.Duplicates := dupAccept;
  FOwner := AOwner;
  FPackedMagic := False;
  FTable := nil;
  if FPackedMagic then
    FHeader.Magic := 'PACZ'
  else
    FHeader.Magic := 'PACK';
  FHeader.Count := 0;
  FHeader.TableOffset := 24;
  FStream := nil;
  FFileName := StringReplace(OSWFileStream.Sub_004A17E8(FileName), '\\', '\', [rfReplaceAll, rfIgnoreCase]);
  FBasePath := ExtractFilePath(FFileName);
end;

destructor TOSWPak.Destroy;
begin
  Clear;
  if FOwner <> nil then
    FOwner.Sub_0089CE34(Self);
  FNames.Free;
  inherited Destroy;
end;

procedure TOSWPak.Sub_0089C3F8;
var
  Offset: Cardinal;
  I, N: Integer;
  Disk: TOSWPakDiskEntry;
  Handle: THandle;
begin
  Clear;
  Handle := FileOpen(FFileName, $20);
  if Handle <> THandle(-1) then
  begin
    FStream := THandleStream.Create(Handle);
    FStream.ReadBuffer(FHeader, 24);
    if (AnsiString(FHeader.Magic) <> 'PACK') and (AnsiString(FHeader.Magic) <> 'PACZ') then
    begin
      Clear;
      raise Exception.Create(FFileName + ' - This is not Pak file');
    end;
    Offset := 0;
    SetLength(FTable, Integer(FHeader.Count));
    FStream.Seek(FHeader.TableOffset, soBeginning);
    N := Integer(FHeader.Count);
    for I := 0 to N - 1 do
    begin
      FStream.Read(Disk, 24);
      if Sub_0089C720 > 0 then
        Sub_0089C208(@Disk, Offset, 24);
      Inc(Offset, 24);
      FTable[I].Offset := Disk.Offset;
      FTable[I].Size := Disk.Size;
      FTable[I].Stream := FStream;
      FTable[I].Flags := Disk.Flags;
      SetLength(FTable[I].FileName, Disk.NameLength);
      UniqueString(FTable[I].FileName);
      if Disk.NameLength > 0 then
        FStream.Read(PAnsiChar(FTable[I].FileName)^, Disk.NameLength);
      if Sub_0089C720 > 0 then
        Sub_0089C208(PAnsiChar(FTable[I].FileName), Offset, Disk.NameLength);
      Inc(Offset, Disk.NameLength);
    end;
  end;
end;

function TOSWPak.dep_0089C6FC: Integer;
begin
  Result := Integer(FHeader.Count);
end;

function TOSWPak.Sub_0089C6FC: Integer;
begin
  Result := Integer(FHeader.Count);
end;

procedure TOSWPak.Clear;
var
  I: Integer;
begin
  FActive := nil;
  for I := Sub_0089C6FC - 1 downto 0 do
    if FTable[I].Stream <> FStream then
      FTable[I].Stream.Free;
  FTable := nil;
  FHeader.Count := 0;
  FHeader.TableOffset := 24;
  FStream.Free;
  FStream := nil;
  if FPackedMagic then
    FHeader.Magic := 'PACZ'
  else
    FHeader.Magic := 'PACK';
  FNames.Clear;
end;

function TOSWPak.Sub_0089C700(Index: Integer): AnsiString;
begin
  Result := FTable[Index].FileName;
end;

function TOSWPak.Sub_0089C720: Integer;
begin
  Result := FHeader.Mode;
end;

function TOSWPak.Sub_0089C724(const FileName: AnsiString): AnsiString;
var
  Text: AnsiString;
begin
  Text := StringReplace(OSWFileStream.Sub_004A17E8(FileName), '\\', '\', [rfReplaceAll, rfIgnoreCase]);
  Result := Text;
  if Pos(FBasePath, Result) = 1 then
    Delete(Result, 1, Length(FBasePath));
  if (Pos('.\', Result) <> 1) and (Pos(':\', Result) = 0) then
    Result := '.\' + Result;
end;

function TOSWPak.Sub_0089C820(const FileName: AnsiString): Integer;
var
  Key: AnsiString;
  I: Integer;
begin
  Result := -1;
  Key := Sub_0089C724(FileName);
  if FLinearSearch then
  begin
    for I := Sub_0089C6FC - 1 downto 0 do
      if SameText(FTable[I].FileName, Key) then
      begin
        Result := I;
        Break;
      end;
  end
  else
  begin
    if FNames.Count = 0 then
    begin
      FNames.BeginUpdate;
      for I := Sub_0089C6FC - 1 downto 0 do
        FNames.AddObject(FTable[I].FileName, TObject(PtrInt(I)));
      FNames.EndUpdate;
    end;
    Result := FNames.IndexOf(Key);
    if Result <> -1 then
      Result := Integer(PtrInt(FNames.Objects[Result]));
  end;
end;

function TOSWPak.Sub_0089C910(Index: Integer; InMemory: Boolean): TStream;
begin
  if (Index < 0) or (Index > FHeader.Count) then
    Result := nil
  else
    Result := TOSWPakFileStream.Create(Self, FTable[Index], InMemory);
end;

procedure TOSWPak.Sub_0089C950(const Mask: AnsiString; List: TStrings);
var
  Path, Ext, Base, Key, KeyExt, KeyBase, Name: AnsiString;
  I: Integer;
begin
  Path := LowerCase(ExtractFilePath(Mask));
  Ext := LowerCase(ExtractFileExt(Mask));
  Base := LowerCase(OSWApplicationFileIO.Sub_004C3128(Mask));
  for I := 0 to Sub_0089C6FC - 1 do
  begin
    Key := LowerCase(Sub_0089C700(I));
    if Pos(Path, Key) = 1 then
    begin
      KeyExt := ExtractFileExt(Key);
      KeyBase := OSWApplicationFileIO.Sub_004C3128(Key);
      if ((Ext = '.*') or (Ext = KeyExt)) and ((Base = '*') or (Base = KeyBase)) then
      begin
        Name := ExtractFileName(Sub_0089C700(I));
        if List.IndexOf(Name) = -1 then
          List.Add(Name);
      end;
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWPakFileStream }

constructor TOSWPakFileStream.Create(AOwner: TOSWPak; const AEntry: TOSWPakFileTable; InMemory: Boolean);
begin
  inherited Create;
  FPak := AOwner;
  FEntry := AEntry;
  FCursor := 0;
  if InMemory then
  begin
    FBacking := TOSWMemoryStream.Create;
    FBacking.Size := FEntry.Size;
    FPak.FActive := nil;
    FEntry.Stream.Seek(FEntry.Offset, soBeginning);
    FEntry.Stream.ReadBuffer(TMemoryStream(FBacking).Memory^, FEntry.Size);
    FEntry.Offset := 0;
    FBacking.Position := 0;
  end
  else
    FBacking := FEntry.Stream;
end;

destructor TOSWPakFileStream.Destroy;
begin
  if FPak.FActive = Self then
    FPak.FActive := nil;
  if FBacking <> FEntry.Stream then
    FBacking.Free;
  inherited Destroy;
end;

function TOSWPakFileStream.GetSize: Int64;
begin
  Result := FEntry.Size;
end;

function TOSWPakFileStream.Read(var Buffer; Count: Longint): Longint;
begin
  if FPak.FActive <> Self then
  begin
    FBacking.Seek(FCursor + FEntry.Offset, soBeginning);
    FPak.FActive := Self;
  end;
  if Count + FCursor > FEntry.Size then
    Count := Longint(FEntry.Size - FCursor);
  if Count > 0 then
  begin
    Result := FBacking.Read(Buffer, Count);
    if (FEntry.Flags and 1) = 1 then
      Sub_0089C208(@Buffer, FCursor, Count);
    FCursor := FCursor + Result;
  end
  else
    Result := 0;
end;

function TOSWPakFileStream.Write(const Buffer; Count: Longint): Longint;
begin
  Result := 0;
end;

procedure TOSWPakFileStream.SetSize(NewSize: Longint);
begin
end;

procedure TOSWPakFileStream.SetSize(const NewSize: Int64);
begin
end;

function TOSWPakFileStream.Seek(Offset: Longint; Origin: Word): Longint;
begin
  Result := Longint(Seek(Int64(Offset), TSeekOrigin(Origin)));
end;

function TOSWPakFileStream.Seek(const Offset: Int64; Origin: TSeekOrigin): Int64;
begin
  if FPak.FActive = Self then
    FPak.FActive := nil;
  case Origin of
    soBeginning: FCursor := Offset;
    soCurrent: FCursor := FCursor + Offset;
    soEnd: FCursor := FEntry.Size + Offset;
  end;
  if FCursor < 0 then
    FCursor := 0
  else if FCursor > FEntry.Size then
    FCursor := FEntry.Size;
  Result := FCursor;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWPakCollection }

constructor TOSWPakCollection.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

destructor TOSWPakCollection.Destroy;
begin
  Sub_0089CDCC;
  FItems.Free;
  inherited Destroy;
end;

procedure TOSWPakCollection.Sub_0089CDCC;
begin
  FItems.Clean;                { VMT +4C: frees the items }
end;

function TOSWPakCollection.Sub_0089CDD8: Integer;
begin
  Result := FItems.Count;
end;

function TOSWPakCollection.Sub_0089CDE0(Index: Integer): TOSWPak;
begin
  Result := TOSWPak(FItems.Sub_0089DF30(Index));
end;

function TOSWPakCollection.Sub_0089CDF4(const FileName: AnsiString): TOSWPak;
begin
  Result := Sub_0089CE40(FileName);
  if Result = nil then
  begin
    Result := TOSWPak.Create(Self, FileName);
    FItems.Sub_0089DD90(Result);
    Result.Sub_0089C3F8;
  end;
end;

function TOSWPakCollection.Sub_0089CE34(Pak: TOSWPak): Integer;
begin
  Result := FItems.Sub_0089E038(Pak);
end;

function TOSWPakCollection.Sub_0089CE40(const FileName: AnsiString): TOSWPak;
var
  I: Integer;
begin
  for I := Sub_0089CDD8 - 1 downto 0 do
  begin
    Result := Sub_0089CDE0(I);
    if SameText(Result.FFileName, FileName) then
      Exit;
  end;
  Result := nil;
end;

function TOSWPakCollection.Sub_0089CE80(const FileName: AnsiString; InMemory: Boolean): TStream;
var
  I, Index: Integer;
begin
  if OSWFileStream.Sub_004A1708(FileName) then
  begin
    Result := nil;
    Exit;
  end;
  for I := Sub_0089CDD8 - 1 downto 0 do
  begin
    Index := Sub_0089CDE0(I).Sub_0089C820(FileName);
    if Index >= 0 then
    begin
      Result := Sub_0089CDE0(I).Sub_0089C910(Index, InMemory);
      Exit;
    end;
  end;
  Result := nil;
end;

function TOSWPakCollection.Sub_0089CEE4(const FileName: AnsiString): TOSWPak;
var
  I: Integer;
begin
  for I := Sub_0089CDD8 - 1 downto 0 do
  begin
    Result := Sub_0089CDE0(I);
    if Result.Sub_0089C820(FileName) >= 0 then
      Exit;
  end;
  Result := nil;
end;

procedure TOSWPakCollection.Sub_0089CF24(const Path: AnsiString; List: TStrings);
var
  I: Integer;
begin
  for I := Sub_0089CDD8 - 1 downto 0 do
    Sub_0089CDE0(I).Sub_0089C950(Path, List);
end;

end.
