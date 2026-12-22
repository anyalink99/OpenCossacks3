unit XCastleScheme;
{$I oc3.inc}

{ Castle schemes (native unit XCastleScheme, code 0x5E0050..0x5E0599): named lists of plateau patterns loaded
  from a parser file. Layout from port/decl; bodies from the game disassembly. }

interface

uses Classes, OSWPersistentClasses, OSWApplicationFileIO, OSWSerializer, XPattern;

type
  TXCastleScheme = class(TObject)
  public
    FFileName: String;                           { 04 }
    FPatternName: String;                        { 08 }
    FPattern: TXPattern;                         { 0C }
    FGreen: Integer;                             { 10 }
    FPlateauHeight: Single;                      { 14 }
    constructor Create;                                              { 0x5E0050 }
    procedure Sub_005E00A4(Node: TOSWParserStruct);                  { load from a parser node }
  end;

  TXCastleSchemeList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                    { 0x5E0194 }
    function Sub_005E01C0: TXCastleScheme;                           { add a new scheme }
    function Sub_005E01E0(I: Integer): TXCastleScheme;               { scheme by index (nil out of range) }
    procedure Sub_005E0204(Node: TOSWParserStruct);                  { load all children }
  end;

  TXCastleSchemesItem = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FCastleSchemeList: TXCastleSchemeList;       { 10 }
    constructor Create(ACollection: TCollection); override;          { 0x5E0254 }
    destructor Destroy; override;                                    { 0x5E02A0 }
    procedure Sub_005E02D0(Node: TOSWParserStruct);                  { load Name and Schemes }
  published
    property Name: String read FName write FName;
    property CastleSchemeList: TXCastleSchemeList read FCastleSchemeList write FCastleSchemeList;
  end;

  TXCastleSchemesCollection = class(TCollection)
  public
    constructor Create;                                              { 0x5E0364 }
    destructor Destroy; override;                                    { 0x5E03A0 }
    function Sub_005E03C8: TXCastleSchemesItem;                      { Add }
    function Sub_005E03D4(I: Integer): TXCastleSchemesItem;          { item by index (nil out of range) }
    function Sub_005E03FC(const S: AnsiString): TXCastleSchemesItem; { item by name }
    procedure Sub_005E044C(const FileName: AnsiString);              { load from file }
    procedure Sub_005E04AC(Stream: TStream);                         { load from stream }
  end;

implementation

var
  G009043A8: Integer;   { unit init counter }

{ TXCastleScheme }

constructor TXCastleScheme.Create;
begin
  inherited Create;
  FFileName := '';
  FPatternName := '';
  FPattern := nil;
  FGreen := 0;
  FPlateauHeight := 0;
end;

procedure TXCastleScheme.Sub_005E00A4(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FFileName := Node.Sub_00896BAC('FileName', '');
    FPatternName := Node.Sub_00896BAC('Pattern', '');
    FGreen := Node.Sub_00896A8C('Green', 0);
    FPlateauHeight := Node.Sub_00896B1C('PlateauHeight', 0);
  end;
end;

{ TXCastleSchemeList }

destructor TXCastleSchemeList.Destroy;
begin
  Clean;                       { VMT +4C: frees the items }
  inherited Destroy;
end;

function TXCastleSchemeList.Sub_005E01C0: TXCastleScheme;
begin
  Result := TXCastleScheme.Create;
  Sub_0089DD90(Result);
end;

function TXCastleSchemeList.Sub_005E01E0(I: Integer): TXCastleScheme;
begin
  if (I > -1) and (I < FCount) then
    Result := TXCastleScheme(Sub_0089DF30(I))
  else
    Result := nil;
end;

procedure TXCastleSchemeList.Sub_005E0204(Node: TOSWParserStruct);
var
  I: Integer;
  Scheme: TXCastleScheme;
begin
  if Node = nil then
    Exit;
  Clean;                       { VMT +4C: frees the items }
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    Scheme := Sub_005E01C0;
    Scheme.Sub_005E00A4(Node.Sub_00895D5C(I));
  end;
end;

{ TXCastleSchemesItem }

constructor TXCastleSchemesItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := '';
  FCastleSchemeList := TXCastleSchemeList.Create;
end;

destructor TXCastleSchemesItem.Destroy;
begin
  FCastleSchemeList.Destroy;
  inherited Destroy;
end;

procedure TXCastleSchemesItem.Sub_005E02D0(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FCastleSchemeList.Sub_005E0204(Node.Sub_008959F8('Schemes'));
end;

{ TXCastleSchemesCollection }

constructor TXCastleSchemesCollection.Create;
begin
  inherited Create(TXCastleSchemesItem);
end;

destructor TXCastleSchemesCollection.Destroy;
begin
  inherited Destroy;
end;

function TXCastleSchemesCollection.Sub_005E03C8: TXCastleSchemesItem;
begin
  Result := TXCastleSchemesItem(Add);
end;

function TXCastleSchemesCollection.Sub_005E03D4(I: Integer): TXCastleSchemesItem;
begin
  if (I > -1) and (I < Count) then
    Result := TXCastleSchemesItem(Items[I])
  else
    Result := nil;
end;

function TXCastleSchemesCollection.Sub_005E03FC(const S: AnsiString): TXCastleSchemesItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_005E03D4(I).FName = S then
    begin
      Result := Sub_005E03D4(I);
      Break;
    end;
end;

procedure TXCastleSchemesCollection.Sub_005E044C(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_005E04AC(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCastleSchemesCollection.Sub_005E04AC(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    Node := Node.Sub_008959F8('CastleSchemeLists');
    if Node <> nil then
    begin
      Clear;
      for I := 0 to Node.Sub_008959B0 - 1 do
        Sub_005E03C8.Sub_005E02D0(Node.Sub_00895D5C(I));
    end;
  end;
  Parser.Free;
end;

initialization
  Dec(G009043A8);   { 0x5E0594 }
finalization
  Inc(G009043A8);   { 0x5E0564 }
end.
