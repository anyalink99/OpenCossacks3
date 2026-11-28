unit GB007B55D0;
interface
uses Classes;
type
TAffineVector = array[0..2] of Single;
TPersistentObject = class(TPersistent) end;
TPersistentObjectList = class(TPersistentObject)
public
  Pad04: Integer;
  FList: Pointer;
  FCount: Integer;
end;
TXCell = class(TPersistentObjectList)
public
  Pad10: array[$10..$1B] of Byte;
  FKind: Integer;
end;
TXWorldCells = array of array of TXCell;
TXWorldMap = class(TObject)
  FWidth: Integer;
  FHeight: Integer;
  FCells: TXWorldCells;
end;
TXWorld = class(TObject)
  FMap: TXWorldMap;
  Pad08: array[$08..$13] of Byte;
  FLevel: Integer;
  Pad18: array[$18..$27] of Byte;
  FMode: Byte;
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
TXGroup = class;
TXGroupList = array[0..$FFFFFF] of TXGroup;
PXGroupList = ^TXGroupList;
TXGroup = class(TObject)
  Pad04: array[$04..$13] of Byte;
  FLevel: Integer;
  Pad18: array[$18..$10B] of Byte;
  FWorld: TXWorld;
  function CanPass(const A, B: TAffineVector; Step: Single): Boolean;
end;
function dep_0050FD4C(const A, B: TAffineVector): Boolean;
function dep_004A6AA0(X: Single): Integer;
function dep_004A6A5C(X: Single): Integer;
function dep_0051058C(const A, B: TAffineVector): TAffineVector;
function dep_004A368C(const V: TAffineVector; F: Single): TAffineVector;
function dep_004A2338(const A, B: TAffineVector): TAffineVector;
function dep_005103E0(const A, B: TAffineVector): Single;
function dep_004A2C00(const A, B: TAffineVector; T: Single): TAffineVector;
implementation
function TXWorld.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
function dep_0050FD4C(const A, B: TAffineVector): Boolean; begin Result := False; end;
function dep_004A6AA0(X: Single): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_0051058C(const A, B: TAffineVector): TAffineVector; begin end;
function dep_004A368C(const V: TAffineVector; F: Single): TAffineVector; begin end;
function dep_004A2338(const A, B: TAffineVector): TAffineVector; begin end;
function dep_005103E0(const A, B: TAffineVector): Single; begin Result := 0; end;
function dep_004A2C00(const A, B: TAffineVector; T: Single): TAffineVector; begin end;
function TXGroup.CanPass(const A, B: TAffineVector; Step: Single): Boolean;
var
  I, Steps, LastX, LastY: Integer;
  Map: TXWorldMap;
  HalfW, HalfH: Integer;
  Mode: Byte;
  Level: Integer;
  Cells: TXWorldCells;
  P, A1, B1: TAffineVector;
  Cell: TXCell;
  J, X, Y, V: Integer;
  List: PXGroupList;
begin
  Result := False;
  if dep_0050FD4C(B, A) then
  begin
    X := dep_004A6AA0(2 * A[0]) + HalfW;
    Y := dep_004A6AA0(2 * A[2]) + HalfH;
    Result := FWorld.dep_0084A7D8(X, Y);
    Exit;
  end;
  A1 := dep_004A2338(A, dep_004A368C(dep_0051058C(B, A), Step / 10));
  B1 := dep_004A2338(B, dep_004A368C(dep_0051058C(A, B), Step / 10));
  Steps := dep_004A6A5C(dep_005103E0(A1, B1) / Step);
  with FWorld do
  begin
    Map := FMap;
    while False and (@Map = nil) do ;
    HalfW := Map.FWidth div 2;
    HalfH := Map.FHeight div 2;
    Mode := FMode;
    Level := FLevel;
  end;
  Cells := Map.FCells;
  if Steps <> 0 then
  begin
    LastX := -1;
    LastY := -1;
    for I := 0 to Steps do
    begin
      P := dep_004A2C00(A1, B1, I / Steps);
      X := dep_004A6AA0(2 * P[0]) + HalfW;
      if (X < 0) or (X >= Map.FWidth) then Break;
      Y := dep_004A6AA0(2 * P[2]) + HalfH;
      if (Y < 0) or (Y >= Map.FHeight) then Break;
      if (X <> LastX) or (Y <> LastY) then
      begin
        Cell := Cells[Y][X];
        Cell := Cell;
        Cell := Cell;
        Cell := Cell;
        Cell := Cell;
        Cell := Cell;
        Cell := Cell;
        V := Cell.FKind;
        if V <> 1 then
        begin
          case Mode of
            2: if V <= Level then Exit;
            3: if V < Level then Exit;
            4: if V <> Level then Exit;
            5: if V > Level then Exit;
            6: if V >= Level then Exit;
            7: if V = Level then Exit;
          end;
          List := Cell.FList;
          for J := Cell.FCount - 1 downto 0 do
            if List[J] <> Self then
              case Mode of
                2: if List[J].FLevel <= Level then Exit;
                3: if List[J].FLevel < Level then Exit;
                4: if List[J].FLevel <> Level then Exit;
                5: if List[J].FLevel > Level then Exit;
                6: if List[J].FLevel >= Level then Exit;
                7: if List[J].FLevel = Level then Exit;
              end;
        end;
        LastX := X;
        LastY := Y;
      end;
    end;
    Result := True;
  end
  else
  begin
    P := dep_004A2C00(A1, B1, 0.5);
    X := dep_004A6AA0(2 * P[0]) + HalfW;
    Y := dep_004A6AA0(2 * P[2]) + HalfH;
    Result := FWorld.dep_0084A7D8(X, Y);
  end;
end;
end.
