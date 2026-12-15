unit XTileSmooth;

interface

uses Classes, OSWSerializer, OSWPersistentClasses, XMapCover;

type
  TXTileMap = array of array of Byte;

  TXTileSmooth = class(TObject) // @size $0C
  public
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72D858
    constructor Create; // @addr $72D808
    destructor Destroy; reintroduce; // @unbound
  public
    Count: Integer; // @offset $04
    Tiles: array of TXTileCover; // @offset $08
  published
    property TilesCount: Integer read Count write Count;
  end;

  TXTileSmoothList = class(TPersistentObjectList) // @size $20
  public
    procedure SmoothTileMap(MinX, MinY, MaxX, MaxY: Integer; var Grid: TXTileMap; Passes: Integer); // @addr $72DD94
    procedure GetNeighbourTiles(A, B: Integer; var NewA, NewB: Integer); // @addr $72DB2C
    procedure FindTileIndicesByNames; // @addr $72DABC
    procedure LoadFromStream(Stream: TStream); // @addr $72DA28
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $72D9C8
    function AddTileSmooth: TXTileSmooth; // @addr $72D9A8
    function GetTileSmooth(Index: Integer): TXTileSmooth; // @addr $72D984
    destructor Destroy; override; // @addr $72D958
    constructor Create; override; // @addr $72D91C
  public
    FProject: TObject; // @offset $1C
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses XProject, SysUtils, XTile, OSWApplicationFileIO;

{ @routine $72D808 TXTileSmooth_Create }
constructor TXTileSmooth.Create;
begin
  inherited Create;
  SetLength(Tiles, 0);
end;
{ @end $72D808 }

destructor TXTileSmooth.Destroy;
begin
  SetLength(Tiles, 0);
  inherited Destroy;
end;

{ @routine $72D858 TXTileSmooth_LoadFromStruct }
procedure TXTileSmooth.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Count := Node.GetCount;
    SetLength(Tiles, Count);
    for I := 0 to Node.GetCount - 1 do
      Tiles[I].Name := Node.GetChildByIndex(I).ReadAsString('TileName', '');
  end;
end;
{ @end $72D858 }

procedure TXTileSmooth.SaveToStruct(Node: TOSWParserStruct);
var
  Index: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
    for Index := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      Child.WriteAsString('TileName', Tiles[Index].Name);
    end;
end;

{ @routine $72D91C TXTileSmoothList_Create }
constructor TXTileSmoothList.Create;
begin
  inherited Create;
  Project := nil;
end;
{ @end $72D91C }

{ @routine $72D958 TXTileSmoothList_Destroy }
destructor TXTileSmoothList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $72D958 }

{ @routine $72D984 TXTileSmoothList_GetTileSmooth }
function TXTileSmoothList.GetTileSmooth(Index: Integer): TXTileSmooth;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTileSmooth(Items[Index])
  else Result := nil;
end;
{ @end $72D984 }

{ @routine $72D9A8 TXTileSmoothList_AddTileSmooth }
function TXTileSmoothList.AddTileSmooth: TXTileSmooth;
begin
  Result := TXTileSmooth.Create;
  Add(Result);
end;
{ @end $72D9A8 }

{ @routine $72D9C8 TXTileSmoothList_LoadFromFile }
procedure TXTileSmoothList.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $72D9C8 }

{ @routine $72DA28 TXTileSmoothList_LoadFromStream }
procedure TXTileSmoothList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  TileSmooth: TXTileSmooth;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clean;
  for I := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(I);
    Node := Node.GetChild('SmoothTiles');
    TileSmooth := AddTileSmooth;
    TileSmooth.LoadFromStruct(Node);
  end;
  FindTileIndicesByNames;
  Parser.Free;
end;
{ @end $72DA28 }

procedure TXTileSmoothList.SaveToFile(const FileName: AnsiString);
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

procedure TXTileSmoothList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Index: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  for Index := 0 to Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Node := Node.AddChild('SmoothTiles');
    GetTileSmooth(Index).SaveToStruct(Node);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $72DABC TXTileSmoothList_FindTileIndicesByNames }
procedure TXTileSmoothList.FindTileIndicesByNames;
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to GetTileSmooth(I).Count - 1 do
      with GetTileSmooth(I).Tiles[J] do
        Index := TXProject(FProject).FMap.FSeasonSet.GetDefaultSeason.FindTileBlock(Name);
end;
{ @end $72DABC }

{ @routine $72DB2C TXTileSmoothList_GetNeighbourTiles }
procedure TXTileSmoothList.GetNeighbourTiles(A, B: Integer; var NewA, NewB: Integer);
var
  I, J, PosA, PosB, BestA, BestB, MinDistance, Best: Integer;
  NameA, NameB: AnsiString;
begin
  NameA := TXTileBlock(TXProject(FProject).FMap.FSeasonSet.GetDefaultSeason.GetTileBlock(A)).FTileBlockName;
  NameB := TXTileBlock(TXProject(FProject).FMap.FSeasonSet.GetDefaultSeason.GetTileBlock(B)).FTileBlockName;
  Best := -1;
  MinDistance := High(Integer);
  BestA := -1;
  BestB := -1;
  for I := 0 to Count - 1 do
  begin
    PosA := -1;
    PosB := -1;
    for J := 0 to GetTileSmooth(I).Count - 1 do
    begin
      if GetTileSmooth(I).Tiles[J].Name = NameA then PosA := J;
      if GetTileSmooth(I).Tiles[J].Name = NameB then PosB := J;
    end;
    if (PosA > -1) and (PosB > -1) then
      if Abs(PosA - PosB) < MinDistance then
    begin
      MinDistance := Abs(PosA - PosB);
      BestA := PosA;
      BestB := PosB;
      Best := I;
    end;
  end;
  if Best > -1 then
  begin
    if Abs(BestA - BestB) = 1 then
    begin
      NewA := -1;
      NewB := -1;
    end
    else if BestA - BestB = 2 then
    begin
      NewA := GetTileSmooth(Best).Tiles[(BestA + BestB) div 2].Index;
      NewB := -1;
    end
    else if BestB - BestA = 2 then
    begin
      NewA := -1;
      NewB := GetTileSmooth(Best).Tiles[(BestA + BestB) div 2].Index;
    end
    else if BestA < BestB then
    begin
      NewA := -1;
      NewB := GetTileSmooth(Best).Tiles[BestA + 1].Index;
    end
    else
    begin
      NewA := GetTileSmooth(Best).Tiles[BestB + 1].Index;
      NewB := -1;
    end;
  end
  else
  begin
    NewA := -1;
    NewB := -1;
  end;
end;
{ @end $72DB2C }

{ @routine $72DD94 TXTileSmoothList_SmoothTileMap }
procedure TXTileSmoothList.SmoothTileMap(MinX, MinY, MaxX, MaxY: Integer; var Grid: TXTileMap; Passes: Integer);
var
  Pass, X, Y, A, B, NewA, NewB: Integer;
  PreviousTiles: TXTileMap;
  UnreferencedTileLocal: array[0..3] of Byte;
begin
  for Pass := 0 to Passes - 1 do
  begin
    for X := MinX to MaxX - 1 do
      for Y := MinY to MaxY do
      begin
        A := Grid[X, Y];
        B := Grid[X + 1, Y];
        if A <> B then
        begin
          GetNeighbourTiles(A, B, NewA, NewB);
          if NewA > -1 then Grid[X, Y] := Byte(NewA);
          if NewB > -1 then Grid[X + 1, Y] := Byte(NewB);
        end;
      end;
    for Y := MinY to MaxY - 1 do
      for X := MinX to MaxX do
      begin
        A := Grid[X, Y];
        B := Grid[X, Y + 1];
        if A <> B then
        begin
          GetNeighbourTiles(A, B, NewA, NewB);
          if NewA > -1 then Grid[X, Y] := Byte(NewA);
          if NewB > -1 then Grid[X, Y + 1] := Byte(NewB);
        end;
      end;
  end;
end;
{ @end $72DD94 }

// @unit-initialization $72DF0C
// @unit-finalization $72DEDC
initialization
end.
