unit XWideTable;
{$I oc3.inc}

{ Wide string tables (native unit XWideTable): TXWideStack (name = wide value pairs), TXWideTable (one table file
  with its character code range) and TXWideTableList (the tables listed by an .osw file). Layouts from
  port/decl/XWideTable.pas; ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWSerializer;

type
  { the element record of TXWideStack.FItems: the native TypeInfo record TXWideStackItem (size 8) }
  TXWideStackItem = record
    Name: AnsiString;
    Value: WideString;
  end;

  TXWideStack = class(TObject)
  public
    FItems: array of TXWideStackItem;            { 04 }
    constructor Create;                                                    { 0x5DE91C }
    destructor Destroy; override;                                          { 0x5DE954 }
    procedure Sub_005DE980;                                                { clear }
    function Sub_005DE994: Integer;                                        { count }
    function Sub_005DE9A4(const Name: AnsiString): Integer;               { index of a name, -1 }
    procedure Sub_005DE9DC(Index: Integer; var Value: WideString);        { value by index }
    function Sub_005DEA18(const Name: AnsiString): WideString;            { value by name }
    procedure Sub_005DEA50(const Name: AnsiString; const Value: WideString);  { set or append }
    procedure Sub_005DEB28(const Line: WideString);                       { add a 'name=value' line }
    procedure Sub_005DEC00(Stream: TStream);                              { load }
  end;

  TXWideTable = class(TObject)
  public
    FWideStack: TXWideStack;                     { 04 }
    FMinCharCode: Integer;                       { 08 }
    FMaxCharCode: Integer;                       { 0C }
    FFileName: AnsiString;                       { 10 }
    FID: AnsiString;                             { 14 }
    constructor Create;                                                    { 0x5DEC7C }
    destructor Destroy; override;                                          { 0x5DECDC }
    procedure Sub_005DED10;                                                { clear }
    procedure Sub_005DED1C(const FileName: AnsiString);                   { load a table file }
    function Sub_005DED98(const Name: AnsiString): WideString;            { value by name }
    procedure Sub_005DEDB4;                                                { character code range }
  end;

  TXWideTableList = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FFileName: AnsiString;                       { 08 }
    constructor Create;                                                    { 0x5DEE54 }
    destructor Destroy; override;                                          { 0x5DEEA0 }
    function Sub_005DEED8: TXWideTable;                                    { add a new table }
    procedure Sub_005DEF4C;                                                { clean }
    function Sub_005DEF58(const ID: AnsiString): Integer;                 { index of a table ID }
    function Sub_005DEFAC(Index: Integer): TXWideTable;
    function Sub_005DEFC0(Index: Integer; const Name: AnsiString): WideString;
    function Sub_005DF00C(const ID, Name: AnsiString): WideString;
    procedure Sub_005DF068(const FileName: AnsiString);                   { load the table list }
    procedure Sub_005DF0C8(Node: TOSWParserStruct);
  end;

implementation

uses
  OSWApplicationFileIO, OSWUtils, ValueReader;

{ the game returns the global empty wide string read through the pointer at 0x8FBEE4 (variable 0x8F27EC) }

{ 0x5DE91C }
constructor TXWideStack.Create;
begin
  inherited Create;
end;

{ 0x5DE954 }
destructor TXWideStack.Destroy;
begin
  Sub_005DE980;
  inherited Destroy;
end;

{ 0x5DE980 }
procedure TXWideStack.Sub_005DE980;
begin
  FItems := nil;
end;

{ 0x5DE994 }
function TXWideStack.Sub_005DE994: Integer;
begin
  Result := High(FItems) + 1;
end;

{ 0x5DE9A4 }
function TXWideStack.Sub_005DE9A4(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  for I := High(FItems) downto 0 do
    if SameText(FItems[I].Name, Name) then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

{ 0x5DE9DC }
procedure TXWideStack.Sub_005DE9DC(Index: Integer; var Value: WideString);
begin
  if (Index >= 0) and (Index < Sub_005DE994) then
    Value := FItems[Index].Value
  else
    Value := '';
end;

{ 0x5DEA18 }
function TXWideStack.Sub_005DEA18(const Name: AnsiString): WideString;
var
  I: Integer;
begin
  I := Sub_005DE9A4(Name);
  if I >= 0 then
    Result := FItems[I].Value
  else
    Result := '';
end;

{ 0x5DEA50 }
procedure TXWideStack.Sub_005DEA50(const Name: AnsiString; const Value: WideString);
var
  I: Integer;
begin
  if Length(Name) > 0 then
  begin
    I := Sub_005DE9A4(Name);
    if I >= 0 then
      FItems[I].Value := Value
    else
    begin
      SetLength(FItems, High(FItems) + 2);
      FItems[High(FItems)].Name := Name;
      FItems[High(FItems)].Value := Value;
    end;
  end
  else
  begin
    SetLength(FItems, High(FItems) + 2);
    FItems[High(FItems)].Name := Name;
    FItems[High(FItems)].Value := Value;
  end;
end;

{ 0x5DEB28: the name part goes through the system code page (WideString -> AnsiString), as in the game }
procedure TXWideStack.Sub_005DEB28(const Line: WideString);
var
  P: Integer;
  ValuePart: WideString;
  NamePart: AnsiString;
begin
  P := Pos(WideString('='), Line);
  if P > 0 then
  begin
    ValuePart := Copy(Line, P + 1, Length(Line));
    NamePart := AnsiString(Copy(Line, 1, P - 1));
    Sub_005DEA50(NamePart, ValuePart);
  end
  else
    Sub_005DEA50(AnsiString(Line), '');
end;

{ 0x5DEC00 }
procedure TXWideStack.Sub_005DEC00(Stream: TStream);
var
  N: LongInt;
  I: Integer;
  W: WideString;
begin
  Sub_005DE980;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    W := ValueReader.Sub_00846AFC(Stream);
    Sub_005DEB28(W);
  end;
end;

{ 0x5DEC7C }
constructor TXWideTable.Create;
begin
  inherited Create;
  FWideStack := TXWideStack.Create;
  FMinCharCode := 0;
  FMaxCharCode := 255;
  FFileName := '';
  FID := '';
end;

{ 0x5DECDC }
destructor TXWideTable.Destroy;
begin
  Sub_005DED10;
  FWideStack.Free;
  inherited Destroy;
end;

{ 0x5DED10 }
procedure TXWideTable.Sub_005DED10;
begin
  FWideStack.Sub_005DE980;
end;

{ 0x5DED1C }
procedure TXWideTable.Sub_005DED1C(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  Sub_005DED10;
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    try
      Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
      FWideStack.Sub_005DEC00(Stream);
    finally
      Stream.Free;
    end;
  end;
  Sub_005DEDB4;
end;

{ 0x5DED98 }
function TXWideTable.Sub_005DED98(const Name: AnsiString): WideString;
begin
  Result := FWideStack.Sub_005DEA18(Name);
end;

{ 0x5DEDB4 }
procedure TXWideTable.Sub_005DEDB4;
var
  A, B, I: Integer;
  W: WideString;
begin
  FMinCharCode := MaxInt;
  FMaxCharCode := -MaxInt;
  for I := 0 to FWideStack.Sub_005DE994 - 1 do
  begin
    FWideStack.Sub_005DE9DC(I, W);
    OSWUtils.Sub_0089A7EC(W, A, B);
    if A < FMinCharCode then FMinCharCode := A;
    if B > FMaxCharCode then FMaxCharCode := B;
  end;
end;

{ 0x5DEE54 }
constructor TXWideTableList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FFileName := '';
end;

{ 0x5DEEA0 }
destructor TXWideTableList.Destroy;
begin
  Sub_005DEF4C;
  FItems.Free;
  inherited Destroy;
end;

{ 0x5DEED8 }
function TXWideTableList.Sub_005DEED8: TXWideTable;
begin
  Result := TXWideTable.Create;
  Result.FID := IntToStr(FItems.Count);
  Result.FFileName := '';
  FItems.Sub_0089DD90(Result);
end;

{ 0x5DEF4C }
procedure TXWideTableList.Sub_005DEF4C;
begin
  FItems.Clean;
end;

{ 0x5DEF58 }
function TXWideTableList.Sub_005DEF58(const ID: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, Sub_005DEFAC(I).FID) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x5DEFAC }
function TXWideTableList.Sub_005DEFAC(Index: Integer): TXWideTable;
begin
  Result := TXWideTable(FItems.Sub_0089DF30(Index));
end;

{ 0x5DEFC0 }
function TXWideTableList.Sub_005DEFC0(Index: Integer; const Name: AnsiString): WideString;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TXWideTable(FItems.Sub_0089DF30(Index)).Sub_005DED98(Name)
  else
    Result := '';
end;

{ 0x5DF00C }
function TXWideTableList.Sub_005DF00C(const ID, Name: AnsiString): WideString;
var
  I: Integer;
begin
  I := Sub_005DEF58(ID);
  if (I >= 0) and (I < FItems.Count) then
    Result := TXWideTable(FItems.Sub_0089DF30(I)).Sub_005DED98(Name)
  else
    Result := '';
end;

{ 0x5DF068 }
procedure TXWideTableList.Sub_005DF068(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_008990CC(FileName);
  if Parser.Sub_008990A4(0) <> nil then
    Sub_005DF0C8(Parser.Sub_008990A4(0));
  Parser.Free;
  FFileName := FileName;
end;

{ 0x5DF0C8 }
procedure TXWideTableList.Sub_005DF0C8(Node: TOSWParserStruct);
var
  I: Integer;
  Item: TOSWParserStruct;
  Table: TXWideTable;
begin
  Sub_005DEF4C;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    Item := Node.Sub_00895D5C(I);
    Table := Sub_005DEED8;
    Table.FFileName := Item.Sub_00896BAC('FileName', '');
    Table.FID := Item.Sub_00896BAC('ID', '');
    Table.Sub_005DED1C(Table.FFileName);
  end;
end;

{ 0x5DF1E8 / 0x5DF1B8: only the unit init counter }

end.
