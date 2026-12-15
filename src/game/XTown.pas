unit XTown;

interface

uses Classes, XGlobalCover, OSWPersistentClasses, OSWGeometry, OSWSerializer;

type
  TXTownChildList = class;
  TXTownList = class;

  TXTownType = class(TCollectionItem) // @size $24
  public
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    destructor Destroy; override; // @addr $71BEEC
    constructor Create(Collection: TCollection); override; // @addr $71BE80
  public
    FName: AnsiString; // @offset $0C
    Patterns: TXGlobalPatternList; // @offset $10
    Enabled: Boolean; // @offset $14
    FSize: Single; // @offset $18
    FChildRadius: Single; // @offset $1C
    Children: TXTownChildList; // @offset $20
  published
    property Name: AnsiString read FName write FName;
    property GlobalPatterns: TXGlobalPatternList read Patterns write Patterns;
    property MakeRoad: Boolean read Enabled write Enabled;
    property Size: Single read FSize write FSize;
    property ChildRadius: Single read FChildRadius write FChildRadius;
    property Childs: TXTownChildList read Children write Children;
  end;

  TXTownTypeCollection = class(TCollection) // @size $1C
  public
    function GetTownType(Index: Integer): TXTownType; // @unbound
    function AddTownType: TXTownType; // @unbound
    function GetTownTypeByName(Value: AnsiString): TXTownType; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure AfterLoad; // @unbound
    constructor Create; // @addr $71BF28
    destructor Destroy; override; // @addr $71BF68
  public
    FProject: TObject; // @offset $18
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTownChild = class(TObject) // @size $14
  public
    FTownTypeName: AnsiString; // @offset $04
    FMinCount: Integer; // @offset $08
    FMaxCount: Integer; // @offset $0C
    FTownType: TXTownType; // @offset $10
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property TownTypeName: AnsiString read FTownTypeName write FTownTypeName;
    property MinCount: Integer read FMinCount write FMinCount;
    property MaxCount: Integer read FMaxCount write FMaxCount;
    property TownType: TXTownType read FTownType write FTownType;
  end;

  TXTownChildList = class(TPersistentObjectList) // @size $1C
  public
    function GetTownChild(Index: Integer): TXTownChild; // @unbound
    function AddTownChild: TXTownChild; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    destructor Destroy; override; // @addr $71BF90
  end;

  TXTown = class(TObject) // @size $48
  public
    FTownTypeName: AnsiString; // @offset $04
    FName: AnsiString; // @offset $08
    FLangKey: AnsiString; // @offset $0C
    FHint: AnsiString; // @offset $10
    FPlayerName: AnsiString; // @offset $14
    Position: TAffineVector; // @offset $18
    FTownType: TXTownType; // @offset $24
    FAddRoad: Boolean; // @offset $28
    FCustomVillages: TXTownList; // @offset $2C
    FCustomCastles: TXTownList; // @offset $30
    FChilds: TXTownList; // @offset $34
    FAddedChilds: Boolean; // @offset $38
    FParent: TXTown; // @offset $3C
    FRootTown: TXTown; // @offset $40
    FCustomName: AnsiString; // @offset $44
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure Assign(Source: TXTown); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property TownTypeName: AnsiString read FTownTypeName write FTownTypeName;
    property Name: AnsiString read FName write FName;
    property LangKey: AnsiString read FLangKey write FLangKey;
    property Hint: AnsiString read FHint write FHint;
    property PlayerName: AnsiString read FPlayerName write FPlayerName;
    property TownType: TXTownType read FTownType write FTownType;
    property AddRoad: Boolean read FAddRoad write FAddRoad;
    property CustomVillages: TXTownList read FCustomVillages write FCustomVillages;
    property CustomCastles: TXTownList read FCustomCastles write FCustomCastles;
    property Childs: TXTownList read FChilds write FChilds;
    property AddedChilds: Boolean read FAddedChilds write FAddedChilds;
    property Parent: TXTown read FParent write FParent;
    property RootTown: TXTown read FRootTown write FRootTown;
    property CustomName: AnsiString read FCustomName write FCustomName;
  end;

  TXTownList = class(TPersistentObjectList) // @size $1C
  public
    function GetTown(Index: Integer): TXTown; // @unbound
    function AddTown: TXTown; overload; // @unbound
    function AddTown(TownType: TXTownType): TXTown; overload; // @unbound @identity AddTownOfType
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    destructor Destroy; override; // @addr $71BFBC
  end;

  TXFraction = class(TObject) // @size $10
  public
    FPlayerName: AnsiString; // @offset $04
    FLangKey: AnsiString; // @offset $08
    FTowns: TXTownList; // @offset $0C
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property PlayerName: AnsiString read FPlayerName write FPlayerName;
    property LangKey: AnsiString read FLangKey write FLangKey;
    property Towns: TXTownList read FTowns write FTowns;
  end;

  TXFractionList = class(TPersistentObjectList) // @size $20
  public
    function GetFraction(Index: Integer): TXFraction; // @unbound
    function AddFraction: TXFraction; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure AfterLoad; // @unbound
    destructor Destroy; override; // @addr $71BFE8
  public
    FProject: TObject; // @offset $1C
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses SysUtils, OSWApplicationFileIO, XProject, XGlobalMap;

{ @routine $71BE80 TXTownType_Create }
constructor TXTownType.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := '';
  Patterns := TXGlobalPatternList.Create;
  Enabled := True;
  FSize := 0;
  FChildRadius := 0;
  Children := TXTownChildList.Create;
end;
{ @end $71BE80 }

{ @routine $71BEEC TXTownType_Destroy }
destructor TXTownType.Destroy;
begin
  Patterns.Destroy;
  Children.Destroy;
  inherited Destroy;
end;
{ @end $71BEEC }

procedure TXTownType.LoadFromStruct(Node: TOSWParserStruct);
var
  Section: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    MakeRoad := Node.ReadAsBoolean('MakeRoad', MakeRoad);
    Size := Node.ReadAsSingle('Size', Size);
    ChildRadius := Node.ReadAsSingle('ChildRadius', ChildRadius);
    Section := Node.GetChild('GlobalPatterns');
    GlobalPatterns.LoadFromStruct(Section);
    Section := Node.GetChild('Childs');
    if Assigned(Section) then Childs.LoadFromStruct(Section);
  end;
end;

procedure TXTownType.SaveToStruct(Node: TOSWParserStruct);
var
  Section: TOSWParserStruct;
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsBoolean('MakeRoad', MakeRoad);
  Node.WriteAsSingle('Size', Size);
  Node.WriteAsSingle('ChildRadius', ChildRadius);
  Section := Node.AddChild('GlobalPatterns');
  GlobalPatterns.SaveToStruct(Section);
  if Childs.Count > 0 then
  begin
    Section := Node.AddChild('Childs');
    Childs.SaveToStruct(Section);
  end;
end;

{ @routine $71BF28 TXTownTypeCollection_Create }
constructor TXTownTypeCollection.Create;
begin
  inherited Create(TXTownType);
  Project := nil;
end;
{ @end $71BF28 }

{ @routine $71BF68 TXTownTypeCollection_Destroy }
destructor TXTownTypeCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $71BF68 }

function TXTownTypeCollection.GetTownType(Index: Integer): TXTownType;
begin
  if (Index > -1) and (Index < Count) then Result := TXTownType(Items[Index])
  else Result := nil;
end;

function TXTownTypeCollection.AddTownType: TXTownType;
begin
  Result := TXTownType(Add);
end;

function TXTownTypeCollection.GetTownTypeByName(Value: AnsiString): TXTownType;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetTownType(I).Name = Value then
    begin
      Result := GetTownType(I);
      Break;
    end;
end;

procedure TXTownTypeCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXTownTypeCollection.LoadFromStream(Stream: TStream);
var
  Item: TXTownType;
  Parser: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then Node := Node.GetChild('TownTypes');
  if Assigned(Node) then
  begin
    Clear;
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := AddTownType;
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  end;
  Parser.Free;
  AfterLoad;
end;

procedure TXTownTypeCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXTownTypeCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Node, Child: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '').AddChild('TownTypes');
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetTownType(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXTownTypeCollection.AfterLoad;
var
  I, J, K: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to GetTownType(I).GlobalPatterns.Count - 1 do
    begin
      GetTownType(I).GlobalPatterns.GetGlobalPattern(J).Pattern := TXProject(Project).Resource.PatternCollection.GetPatternByName(
        GetTownType(I).GlobalPatterns.GetGlobalPattern(J).PatternName);
      GetTownType(I).GlobalPatterns.GetGlobalPattern(J).Decal := TXProject(Project).Resource.DecalCollection.GetDecal(
        GetTownType(I).GlobalPatterns.GetGlobalPattern(J).DecalName);
      for K := 0 to GetTownType(I).Childs.Count - 1 do
        with GetTownType(I).Childs.GetTownChild(K) do
          TownType := GetTownTypeByName(TownTypeName);
    end;
end;

constructor TXTownChild.Create;
begin
  inherited Create;
  TownTypeName := '';
  MinCount := 0;
  MaxCount := 0;
  TownType := nil;
end;

destructor TXTownChild.Destroy;
begin
  inherited Destroy;
end;

procedure TXTownChild.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    TownTypeName := Node.ReadAsString('TownType', TownTypeName);
    MinCount := Node.ReadAsInteger('MinCount', MinCount);
    MaxCount := Node.ReadAsInteger('MaxCount', MaxCount);
  end;
end;

procedure TXTownChild.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('TownType', TownTypeName);
  Node.WriteAsInteger('MinCount', MinCount);
  Node.WriteAsInteger('MaxCount', MaxCount);
end;

{ @routine $71BF90 TXTownChildList_Destroy }
destructor TXTownChildList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $71BF90 }

function TXTownChildList.GetTownChild(Index: Integer): TXTownChild;
begin
  if (Index > -1) and (Index < Count) then Result := TXTownChild(Get(Index))
  else Result := nil;
end;

function TXTownChildList.AddTownChild: TXTownChild;
begin
  Result := TXTownChild.Create;
  Add(Result);
end;

procedure TXTownChildList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXTownChild;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddTownChild;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXTownChildList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetTownChild(I).SaveToStruct(Child);
    end;
end;

constructor TXTown.Create;
begin
  inherited Create;
  TownTypeName := '';
  Name := '';
  LangKey := '';
  Hint := '';
  PlayerName := '';
  TownType := nil;
  AddRoad := True;
  Position := NullVector;
  CustomVillages := TXTownList.Create;
  CustomCastles := TXTownList.Create;
  Childs := TXTownList.Create;
  AddedChilds := False;
  Parent := nil;
  RootTown := nil;
  CustomName := '';
end;

destructor TXTown.Destroy;
begin
  CustomVillages.Destroy;
  CustomCastles.Destroy;
  Childs.Destroy;
  inherited Destroy;
end;

procedure TXTown.Assign(Source: TXTown);
begin
  if Assigned(Source) then
  begin
    TownTypeName := Source.TownTypeName;
    Name := Source.Name;
    LangKey := Source.LangKey;
    Hint := Source.Hint;
    Position := Source.Position;
    TownType := Source.TownType;
    AddRoad := Source.AddRoad;
    Childs.Assign(Source.Childs);
    AddedChilds := Source.AddedChilds;
  end;
end;

procedure TXTown.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
  Town: TXTown;
  Item: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    TownTypeName := Node.ReadAsString('TownType', TownTypeName);
    Name := Node.ReadAsString('Name', Name);
    LangKey := Node.ReadAsString('LangKey', LangKey);
    Hint := Node.ReadAsString('Hint', Hint);
    AddRoad := Node.ReadAsBoolean('AddRoad', AddRoad);
    Position := Node.ReadAsAffineVector('Position', Position, 3);
    Child := Node.GetChild('CustomVillages');
    if Assigned(Child) then
    begin
      CustomVillages.Clean;
      for I := 0 to Child.GetCount - 1 do
      begin
        Item := Child.GetChildByIndex(I);
        Town := CustomVillages.AddTown;
        Town.Name := Item.ReadAsString('Name', '');
        Town.TownTypeName := Item.ReadAsString('TownType', '');
        Town.LangKey := Item.ReadAsString('LangKey', '');
        Town.AddRoad := Item.ReadAsBoolean('AddRoad', True);
        Town.Position := Item.ReadAsAffineVector('Position', NullVector, 3);
      end;
    end;
    Child := Node.GetChild('CustomCastles');
    if Assigned(Child) then
    begin
      CustomCastles.Clean;
      for I := 0 to Child.GetCount - 1 do
      begin
        Item := Child.GetChildByIndex(I);
        Town := CustomCastles.AddTown;
        Town.Name := Item.ReadAsString('Name', '');
        Town.TownTypeName := Item.ReadAsString('TownType', '');
        Town.LangKey := Item.ReadAsString('LangKey', '');
        Town.AddRoad := Item.ReadAsBoolean('AddRoad', True);
        Town.Position := Item.ReadAsAffineVector('Position', NullVector, 3);
      end;
    end;
  end;
end;

procedure TXTown.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('TownType', TownTypeName);
  Node.WriteAsString('Name', Name);
  Node.WriteAsString('LangKey', LangKey);
  Node.WriteAsString('Hint', Hint);
  Node.WriteAsBoolean('AddRoad', AddRoad);
  Node.WriteAsAffineVector('Position', Position, 3);
end;

{ @routine $71BFBC TXTownList_Destroy }
destructor TXTownList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $71BFBC }

function TXTownList.GetTown(Index: Integer): TXTown;
begin
  if (Index > -1) and (Index < Count) then Result := TXTown(Get(Index))
  else Result := nil;
end;

procedure TXTownList.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXTownList then
  begin
    Clean;
    for I := 0 to TXTownList(Source).Count - 1 do
      AddTown.Assign(TXTownList(Source).GetTown(I));
  end;
end;

function TXTownList.AddTown: TXTown;
begin
  Result := TXTown.Create;
  Add(Result);
end;

function TXTownList.AddTown(TownType: TXTownType): TXTown; // @identity AddTownOfType
begin
  Result := TXTown.Create;
  if Assigned(TownType) then
  begin
    Result.TownTypeName := TownType.Name;
    Result.TownType := TownType;
  end;
  Add(Result);
end;

procedure TXTownList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXTown;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddTown;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXTownList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item: TOSWParserStruct;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
    begin
      Item := Node.AddChild('*');
      GetTown(I).SaveToStruct(Item);
    end;
end;

constructor TXFraction.Create;
begin
  inherited Create;
  PlayerName := '';
  LangKey := '';
  Towns := TXTownList.Create;
end;

destructor TXFraction.Destroy;
begin
  Towns.Destroy;
  inherited Destroy;
end;

procedure TXFraction.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    PlayerName := Node.ReadAsString('PlayerName', '');
    LangKey := Node.ReadAsString('LangKey', '');
    Child := Node.GetChild('Towns');
    if Assigned(Child) then
    begin
      Towns.LoadFromStruct(Child);
      for I := 0 to Towns.Count - 1 do Towns.GetTown(I).PlayerName := PlayerName;
    end;
  end;
end;

procedure TXFraction.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('PlayerName', PlayerName);
    Node.WriteAsString('LangKey', LangKey);
    Towns.SaveToStruct(Node.AddChild('Towns'));
  end;
end;

{ @routine $71BFE8 TXFractionList_Destroy }
destructor TXFractionList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $71BFE8 }

function TXFractionList.GetFraction(Index: Integer): TXFraction;
begin
  if (Index > -1) and (Index < Count) then Result := TXFraction(Get(Index))
  else Result := nil;
end;

function TXFractionList.AddFraction: TXFraction;
begin
  Result := TXFraction.Create;
  Add(Result);
end;

procedure TXFractionList.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXFractionList.LoadFromStream(Stream: TStream);
var
  Item: TXFraction;
  Parser: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then Node := Node.GetChild('Countries');
  if Assigned(Node) then
  begin
    Clean;
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := AddFraction;
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  end;
  Parser.Free;
  AfterLoad;
end;

procedure TXFractionList.SaveToFile(const FileName: AnsiString);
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

procedure TXFractionList.SaveToStream(Stream: TStream);
var
  I: Integer;
  Node, Child: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  with TOSWParserEx.Create do
  begin
    Node := AddSection(nil, '', '', '').AddChild('Countries');
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetFraction(I).SaveToStruct(Child);
    end;
    SaveToStream(Stream);
    Free;
  end;
end;

procedure TXFractionList.AfterLoad;
var
  I, J, K: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to GetFraction(I).Towns.Count - 1 do
      with GetFraction(I).Towns.GetTown(J) do
      begin
        TownType := TXGlobalMapGenerator(TXProject(Project).GlobalMapGen).TownTypes.GetTownTypeByName(TownTypeName);
        for K := 0 to CustomVillages.Count - 1 do
          CustomVillages.GetTown(K).TownType := TXGlobalMapGenerator(TXProject(Project).GlobalMapGen).TownTypes.GetTownTypeByName(
            CustomVillages.GetTown(K).TownTypeName);
        for K := 0 to CustomCastles.Count - 1 do
          CustomCastles.GetTown(K).TownType := TXGlobalMapGenerator(TXProject(Project).GlobalMapGen).TownTypes.GetTownTypeByName(
            CustomCastles.GetTown(K).TownTypeName);
      end;
end;

// @unit-initialization $71C044
// @unit-finalization $71C014
initialization
end.
