unit GB00815868_P9;

{ XHeightField: returns the terrain type under a point. A cell whose type is not
  known yet (-2) gets the type most of its four corners share; -1 marks a cell
  without a type. }

interface

type
  TSmallIntArray = array of SmallInt;

  { XTerrainData cell (24 bytes, copied by GetCell) }
  TXTerrainCell = record
    Types: array[0..1, 0..1] of Byte;
    Data: array[0..4] of Integer;
  end;

  { XTerrainData terrain grid (only the members used here) }
  TXTerrainData = class(TObject)
  private
    FWidth: Integer;
    FHeight: Integer;
  public
    procedure dep_0082EC5C(X, Y: Integer; var Cell: TXTerrainCell);  { GetCell }
    function dep_0082F214(X, Y: Integer): TObject;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

  { XTerrainData terrain type list (only the members used here) }
  TXTerrainTypes = class(TObject)
  public
    function dep_0082E2F4(Index: Integer): TObject;
  end;

  TXHeightField = class(TObject)
  private
    FUnknown04: array[$04..$9F] of Byte;
    FTerrain: TXTerrainData;
    FTerrainTypes: TXTerrainTypes;
    FUnknownA8: array[$A8..$13F] of Byte;
    FCellTypes: array of TSmallIntArray;
  public
    function sub_00815868(X, Z: Single): TObject;
  end;

function dep_004A6AA0(v: Single): Integer;  { Floor }

implementation

procedure TXTerrainData.dep_0082EC5C(X, Y: Integer; var Cell: TXTerrainCell);
begin
end;

function TXTerrainData.dep_0082F214(X, Y: Integer): TObject;
begin
  Result := nil;
end;

function TXTerrainTypes.dep_0082E2F4(Index: Integer): TObject;
begin
  Result := nil;
end;

function dep_004A6AA0(v: Single): Integer;
begin
  Result := 0;
end;

function TXHeightField.sub_00815868(X, Z: Single): TObject;
var
  K: Integer;
  Count: Integer;
  Found: Boolean;
  Unique: array[0..3] of Byte;
  HalfW, HalfH: Integer;
  BestCount: Integer;
  IX, IZ: Integer;
  Cell: TXTerrainCell;
  CellType: SmallInt;
  B: Byte;
  L, N: Integer;
begin
  Result := nil;
  HalfW := FTerrain.Width div 2;
  HalfH := FTerrain.Height div 2;
  IX := dep_004A6AA0(X);
  IZ := dep_004A6AA0(Z);
  if (Abs(IX) >= HalfW) or (Abs(IZ) >= HalfH) then
    Exit;
  if FTerrain.dep_0082F214(IX + HalfW, IZ + HalfH) <> nil then
    Exit;
  CellType := FCellTypes[IX + HalfW][IZ + HalfH];
  if CellType > -1 then
  begin
    Result := FTerrainTypes.dep_0082E2F4(CellType);
    Exit;
  end;
  if CellType = -1 then
    Exit;
  FCellTypes[IX + HalfW][IZ + HalfH] := -1;
  BestCount := 0;
  FTerrain.dep_0082EC5C(IX + HalfW, IZ + HalfH, Cell);
  // the distinct corner types
  Count := 0;
  for K := 0 to 3 do
  begin
    B := Cell.Types[K div 2, K mod 2];
    Found := False;
    for L := 0 to Count - 1 do
      if B = Unique[L] then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Unique[Count] := B;
      Inc(Count);
    end;
  end;
  // sorted ascending
  for K := 0 to Count - 1 do
    for L := K + 1 to Count - 1 do
      if Unique[K] > Unique[L] then
      begin
        B := Unique[K];
        Unique[K] := Unique[L];
        Unique[L] := B;
      end;
  // the type most corners share wins (the lowest one on a tie)
  for K := 0 to Count - 1 do
  begin
    N := 0;
    if Unique[K] = Cell.Types[0, 0] then Inc(N);
    if Unique[K] = Cell.Types[1, 0] then Inc(N);
    if Unique[K] = Cell.Types[0, 1] then Inc(N);
    if Unique[K] = Cell.Types[1, 1] then Inc(N);
    if N > BestCount then
    begin
      FCellTypes[IX + HalfW][IZ + HalfH] := Unique[K];
      Result := FTerrainTypes.dep_0082E2F4(Unique[K]);
      BestCount := N;
    end;
  end;
end;

end.
