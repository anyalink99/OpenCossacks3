unit XCastleScheme;

interface

uses Classes, SysUtils, OSWPersistentClasses, OSWSerializer, XPattern;

type
  TXCastleScheme = class;
  TXCastleSchemeList = class;
  TXCastleSchemesItem = class;
  TXCastleSchemesCollection = class;

  TXCastleScheme = class(TObject) // @size $18
  public
    FFileName: AnsiString; // @offset $04
    FPatternName: AnsiString; // @offset $08
    ResolvedPattern: TXPattern; // @offset $0C
    FGreen: Integer; // @offset $10
    FPlateauHeight: Single; // @offset $14
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5E00A4
    constructor Create; // @addr $5E0050
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property FileName: AnsiString read FFileName write FFileName;
    property PatternName: AnsiString read FPatternName write FPatternName;
    property Pattern: TXPattern read ResolvedPattern write ResolvedPattern;
    property Green: Integer read FGreen write FGreen;
    property PlateauHeight: Single read FPlateauHeight write FPlateauHeight;
  end;

  TXCastleSchemeList = class(TPersistentObjectList) // @size $1C
  public
    function AddCastleScheme: TXCastleScheme; // @addr $5E01C0
    destructor Destroy; override; // @addr $5E0194
    function GetCastleScheme(Index: Integer): TXCastleScheme; // @addr $5E01E0
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5E0204
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXCastleSchemesItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    Schemes: TXCastleSchemeList; // @offset $10
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5E02D0
    destructor Destroy; override; // @addr $5E02A0
    constructor Create(Collection: TCollection); override; // @addr $5E0254
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property CastleSchemeList: TXCastleSchemeList read Schemes write Schemes;
  end;

  TXCastleSchemesCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $5E0364
    destructor Destroy; override; // @addr $5E03A0
    function AddCastleSchemesItem: TXCastleSchemesItem; // @addr $5E03C8
    function GetCastleSchemesItem(Index: Integer): TXCastleSchemesItem; // @addr $5E03D4
    function GetCastleSchemesItemByName(const Value: AnsiString): TXCastleSchemesItem; // @addr $5E03FC
    procedure LoadFromStream(Stream: TStream); // @addr $5E04AC
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5E044C
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

implementation

uses OSWApplicationFileIO;

{ @routine $5E0050 TXCastleScheme_Create }
constructor TXCastleScheme.Create;
begin
  inherited Create;
  FileName := '';
  PatternName := '';
  ResolvedPattern := nil;
  Green := 0;
  PlateauHeight := 0;
end;
{ @end $5E0050 }

{ @routine $5E00A4 TXCastleScheme_LoadFromStruct }
procedure TXCastleScheme.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    FileName := Node.ReadAsString('FileName', '');
    PatternName := Node.ReadAsString('Pattern', '');
    Green := Node.ReadAsInteger('Green', 0);
    PlateauHeight := Node.ReadAsSingle('PlateauHeight', 0);
  end;
end;
{ @end $5E00A4 }

procedure TXCastleScheme.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('FileName', FileName);
  Node.WriteAsString('Pattern', PatternName);
  Node.WriteAsInteger('Green', Green);
  Node.WriteAsSingle('PlateauHeight', PlateauHeight);
end;

{ @routine $5E0194 TXCastleSchemeList_Destroy }
destructor TXCastleSchemeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $5E0194 }

{ @routine $5E01C0 TXCastleSchemeList_AddCastleScheme }
function TXCastleSchemeList.AddCastleScheme: TXCastleScheme;
begin
  Result := TXCastleScheme.Create;
  Add(Result);
end;
{ @end $5E01C0 }

{ @routine $5E01E0 TXCastleSchemeList_GetCastleScheme }
function TXCastleSchemeList.GetCastleScheme(Index: Integer): TXCastleScheme;
begin
  if (Index > -1) and (Index < Count) then Result := TXCastleScheme(Items[Index])
  else Result := nil;
end;
{ @end $5E01E0 }

{ @routine $5E0204 TXCastleSchemeList_LoadFromStruct }
procedure TXCastleSchemeList.LoadFromStruct(Node: TOSWParserStruct);
var Item: TXCastleScheme; I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddCastleScheme;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $5E0204 }

procedure TXCastleSchemeList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
      GetCastleScheme(I).SaveToStruct(Node);
end;

{ @routine $5E0254 TXCastleSchemesItem_Create }
constructor TXCastleSchemesItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := '';
  Schemes := TXCastleSchemeList.Create;
end;
{ @end $5E0254 }

{ @routine $5E02A0 TXCastleSchemesItem_Destroy }
destructor TXCastleSchemesItem.Destroy;
begin
  Schemes.Destroy;
  inherited Destroy;
end;
{ @end $5E02A0 }

{ @routine $5E02D0 TXCastleSchemesItem_LoadFromStruct }
procedure TXCastleSchemesItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    Schemes.LoadFromStruct(Node.GetChild('Schemes'));
  end;
end;
{ @end $5E02D0 }

procedure TXCastleSchemesItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    Schemes.SaveToStruct(Node.AddChild('Schemes'));
  end;
end;

{ @routine $5E0364 TXCastleSchemesCollection_Create }
constructor TXCastleSchemesCollection.Create;
begin
  inherited Create(TXCastleSchemesItem);
end;
{ @end $5E0364 }

{ @routine $5E03A0 TXCastleSchemesCollection_Destroy }
destructor TXCastleSchemesCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5E03A0 }

{ @routine $5E03C8 TXCastleSchemesCollection_AddCastleSchemesItem }
function TXCastleSchemesCollection.AddCastleSchemesItem: TXCastleSchemesItem;
begin
  Result := TXCastleSchemesItem(Add);
end;
{ @end $5E03C8 }

{ @routine $5E03D4 TXCastleSchemesCollection_GetCastleSchemesItem }
function TXCastleSchemesCollection.GetCastleSchemesItem(Index: Integer): TXCastleSchemesItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXCastleSchemesItem(Items[Index])
  else Result := nil;
end;
{ @end $5E03D4 }
{ @routine $5E03FC TXCastleSchemesCollection_GetCastleSchemesItemByName }
function TXCastleSchemesCollection.GetCastleSchemesItemByName(const Value: AnsiString): TXCastleSchemesItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetCastleSchemesItem(I).Name = Value then
    begin
      Result := GetCastleSchemesItem(I);
      Break;
    end;
end;
{ @end $5E03FC }

{ @routine $5E044C TXCastleSchemesCollection_LoadFromFile }
procedure TXCastleSchemesCollection.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $5E044C }

{ @routine $5E04AC TXCastleSchemesCollection_LoadFromStream }
procedure TXCastleSchemesCollection.LoadFromStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXCastleSchemesItem;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node := Node.GetChild('CastleSchemeLists');
    if Assigned(Node) then
    begin
      Clear;
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Item := AddCastleSchemesItem;
        Item.LoadFromStruct(Child);
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $5E04AC }

procedure TXCastleSchemesCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCastleSchemesCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parent := Parser.AddSection(nil, '', '', '').AddChild('CastleSchemeLists');
  for I := 0 to Count - 1 do
  begin
    Child := Parent.AddChild('*');
    GetCastleSchemesItem(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

// @unit-initialization $5E0594
// @unit-finalization $5E0564
initialization
end.
