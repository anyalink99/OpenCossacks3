unit XGlobalCover;

interface

uses Classes, OSWPersistentClasses, OSWSerializer, XDecal, XPattern;

type
  TXGlobalPattern = class(TObject) // @size $18
  public
    FPatternName: AnsiString; // @offset $04
    FPattern: TXPattern; // @offset $08
    FDecalName: AnsiString; // @offset $0C
    FDecal: TXDecal; // @offset $10
    FFrequency: Single; // @offset $14
    constructor Create; // @unbound
    destructor Destroy; reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property PatternName: AnsiString read FPatternName write FPatternName;
    property Pattern: TXPattern read FPattern write FPattern;
    property DecalName: AnsiString read FDecalName write FDecalName;
    property Decal: TXDecal read FDecal write FDecal;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXGlobalPatternList = class(TPersistentObjectList) // @size $1C
  public
    function GetGlobalPattern(Index: Integer): TXGlobalPattern; // @unbound
    function AddGlobalPattern: TXGlobalPattern; // @unbound
    function GetRandomGlobalPattern: TXGlobalPattern; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    destructor Destroy; override; // @addr $72D55C
  end;

  TXAngleRange = class(TObject) // @size $10
  public
    FMinAngle: Single; // @offset $04
    FMaxAngle: Single; // @offset $08
    FGlobalPatternList: TXGlobalPatternList; // @offset $0C
    constructor Create; // @unbound
    destructor Destroy; reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property GlobalPatternList: TXGlobalPatternList read FGlobalPatternList write FGlobalPatternList;
  end;

  TXAngleRangeList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetAngleRange(Index: Integer): TXAngleRange; // @unbound
    function AddAngleRange: TXAngleRange; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXGlobalTile = class(TObject) // @size $10
  public
    FTileName: AnsiString; // @offset $04
    FTileIndex: Integer; // @offset $08
    FAngleRangeList: TXAngleRangeList; // @offset $0C
    constructor Create; // @unbound
    destructor Destroy; reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property TileName: AnsiString read FTileName write FTileName;
    property TileIndex: Integer read FTileIndex write FTileIndex;
    property AngleRangeList: TXAngleRangeList read FAngleRangeList write FAngleRangeList;
  end;

  TXGlobalTileList = class(TPersistentObjectList) // @size $20
  public
    function GetGlobalTile(Index: Integer): TXGlobalTile; // @unbound
    function AddGlobalTile: TXGlobalTile; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure AfterLoad; // @unbound
    destructor Destroy; override; // @addr $72D5C4
    constructor Create; override; // @addr $72D588
  public
    FProject: TObject; // @offset $1C
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses OSWApplicationFileIO, SysUtils, XProject;

constructor TXGlobalPattern.Create;
begin
  inherited Create;
  PatternName := '';
  Pattern := nil;
  DecalName := '';
  Decal := nil;
  Frequency := 0;
end;

destructor TXGlobalPattern.Destroy;
begin
  inherited Destroy;
end;

procedure TXGlobalPattern.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    PatternName := Node.ReadAsString('Pattern', PatternName);
    DecalName := Node.ReadAsString('Decal', DecalName);
    Frequency := Node.ReadAsSingle('Frequency', Frequency);
  end;
end;

procedure TXGlobalPattern.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsString('Pattern', PatternName);
  Node.WriteAsString('Decal', DecalName);
  Node.WriteAsSingle('Frequency', Frequency);
end;

{ @routine $72D55C TXGlobalPatternList_Destroy }
destructor TXGlobalPatternList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $72D55C }

function TXGlobalPatternList.GetGlobalPattern(Index: Integer): TXGlobalPattern;
begin
  if (Index > -1) and (Index < Count) then Result := TXGlobalPattern(Get(Index))
  else Result := nil;
end;

function TXGlobalPatternList.AddGlobalPattern: TXGlobalPattern;
begin
  Result := TXGlobalPattern.Create;
  Add(Result);
end;

function TXGlobalPatternList.GetRandomGlobalPattern: TXGlobalPattern;
var
  I: Integer;
  Pick, Weight: Single;
begin
  Weight := 0;
  for I := 0 to Count - 1 do
    Weight := Weight + GetGlobalPattern(I).Frequency;
  if Weight = 0 then
  begin
    Result := GetGlobalPattern(Random(Count));
    Exit;
  end;
  Pick := Random * Weight;
  Weight := 0;
  for I := 0 to Count - 1 do
  begin
    Weight := Weight + GetGlobalPattern(I).Frequency;
    if Weight >= Pick then Break;
  end;
  Result := GetGlobalPattern(I);
end;

procedure TXGlobalPatternList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXGlobalPattern;
  I: Integer;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddGlobalPattern;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXGlobalPatternList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetGlobalPattern(I).SaveToStruct(Child);
    end;
end;

constructor TXAngleRange.Create;
begin
  inherited Create;
  MinAngle := 0;
  MaxAngle := 0;
  GlobalPatternList := TXGlobalPatternList.Create;
end;

destructor TXAngleRange.Destroy;
begin
  GlobalPatternList.Destroy;
  inherited Destroy;
end;

procedure TXAngleRange.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    MinAngle := Node.ReadAsSingle('MinAngle', MinAngle);
    MaxAngle := Node.ReadAsSingle('MaxAngle', MaxAngle);
    GlobalPatternList.LoadFromStruct(Node.GetChild('Patterns'));
  end;
end;

procedure TXAngleRange.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.WriteAsSingle('MinAngle', MinAngle);
    Node.WriteAsSingle('MaxAngle', MaxAngle);
    GlobalPatternList.SaveToStruct(Node.AddChild('Patterns'));
  end;
end;

destructor TXAngleRangeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXAngleRangeList.GetAngleRange(Index: Integer): TXAngleRange;
begin
  if (Index > -1) and (Index < Count) then Result := TXAngleRange(Get(Index))
  else Result := nil;
end;

function TXAngleRangeList.AddAngleRange: TXAngleRange;
begin
  Result := TXAngleRange.Create;
  Add(Result);
end;

procedure TXAngleRangeList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXAngleRange;
  I: Integer;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddAngleRange;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXAngleRangeList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetAngleRange(I).SaveToStruct(Child);
    end;
end;

constructor TXGlobalTile.Create;
begin
  inherited Create;
  TileName := '';
  TileIndex := -1;
  AngleRangeList := TXAngleRangeList.Create;
end;

destructor TXGlobalTile.Destroy;
begin
  AngleRangeList.Destroy;
  inherited Destroy;
end;

procedure TXGlobalTile.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    TileName := Node.ReadAsString('TileName', TileName);
    AngleRangeList.LoadFromStruct(Node.GetChild('AngleRanges'));
  end;
end;

procedure TXGlobalTile.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.WriteAsString('TileName', TileName);
    AngleRangeList.SaveToStruct(Node.AddChild('AngleRanges'));
  end;
end;

{ @routine $72D588 TXGlobalTileList_Create }
constructor TXGlobalTileList.Create;
begin
  inherited Create;
  Project := nil;
end;
{ @end $72D588 }

{ @routine $72D5C4 TXGlobalTileList_Destroy }
destructor TXGlobalTileList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $72D5C4 }

function TXGlobalTileList.GetGlobalTile(Index: Integer): TXGlobalTile;
begin
  if (Index > -1) and (Index < Count) then Result := TXGlobalTile(Get(Index))
  else Result := nil;
end;

function TXGlobalTileList.AddGlobalTile: TXGlobalTile;
begin
  Result := TXGlobalTile.Create;
  Add(Result);
end;

procedure TXGlobalTileList.LoadFromFile(const FileName: AnsiString);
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

procedure TXGlobalTileList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Item: TXGlobalTile;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Node <> nil then Node := Node.GetChild('Tiles');
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := AddGlobalTile;
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  end;
  Parser.Free;
  AfterLoad;
end;

procedure TXGlobalTileList.SaveToFile(const FileName: AnsiString);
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

procedure TXGlobalTileList.SaveToStream(Stream: TStream);
var
  I: Integer;
  Node, Parent: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  with TOSWParserEx.Create do
  begin
    Parent := AddSection(nil, '', '', '').AddChild('Tiles');
    for I := 0 to Count - 1 do
    begin
      Node := Parent.AddChild('*');
      GetGlobalTile(I).SaveToStruct(Node);
    end;
    SaveToStream(Stream);
    Free;
  end;
end;

procedure TXGlobalTileList.AfterLoad;
var
  I, J, K: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    GetGlobalTile(I).TileIndex := TXProject(Project).Map.SeasonSet.GetDefaultSeason.FindTileBlock(GetGlobalTile(I).TileName);
    for J := 0 to GetGlobalTile(I).AngleRangeList.Count - 1 do
      for K := 0 to GetGlobalTile(I).AngleRangeList.GetAngleRange(J).GlobalPatternList.Count - 1 do
      begin
        with GetGlobalTile(I).AngleRangeList.GetAngleRange(J).GlobalPatternList.GetGlobalPattern(K) do
        begin
          Pattern := TXProject(Project).Resources.PatternCollection.GetPatternByName(PatternName);
          Decal := TXProject(Project).Resources.Decals.GetDecal(DecalName);
        end;
      end;
  end;
end;

// @unit-initialization $72D620
// @unit-finalization $72D5F0
initialization
end.
