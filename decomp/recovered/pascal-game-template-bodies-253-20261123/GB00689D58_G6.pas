unit GB00689D58_G6;
//VA 00689D58
//BIND Math.Max=0043A1F4
//EXTRA GCOSWPersistentClasses_G6.pas
//BIND GCOSWPersistentClasses_G6.TPersistentObjectList.Get=0089DF30
//SYM sub_00689D58
//NOTE hand-written Pascal: script helper (stdcall) returning the highest cell level, and optionally the highest object level, in the square of grid cells of the given radius around a world position

interface

uses Types, GCOSWPersistentClasses_G6;

type
  TAffineVector = array[0..2] of Single;

  TXGridObject = class(TObject)
  private
    FFields04: array[$04..$13] of Byte;
    FLevel: Integer;
  end;

  TXGridCell = class(TPersistentObjectList)
  private
    FLevel: Integer;
  end;

  TXGrid = class(TObject)
  private
    FWidth: Integer;
    FHeight: Integer;
    FCells: array of array of TXGridCell;
  public
    procedure dep_007D9374(const V: TAffineVector; var Cell: TPoint);
  end;

  TXWorld = class(TObject)
  private
    FGrid: TXGrid;
  end;

  TXGame = class(TObject)
  private
    FFields04: array[$04..$5B] of Byte;
    FWorld: TXWorld;
  end;

  TXDMScript = class(TObject)
  private
    FFields04: array[$04..$4B] of Byte;
    FGame: TXGame;
  end;

function dep_00705944: TXDMScript;
function sub_00689D58(X, Z: Single; Radius: Integer; WithObjects: Boolean): Integer; stdcall;
function dep_0043A1F4(A, B: Integer): Integer;  { Math.Max }

implementation


procedure TXGrid.dep_007D9374(const V: TAffineVector; var Cell: TPoint);
begin
end;

function dep_0043A1F4(A, B: Integer): Integer;
begin
  Result := 0;
end;

function dep_00705944: TXDMScript;
begin
  Result := nil;
end;

function sub_00689D58(X, Z: Single; Radius: Integer; WithObjects: Boolean): Integer; stdcall;
var
  V: TAffineVector;
  Cell: TPoint;
  DX, DY, K: Integer;
begin
  V[0] := X;
  V[1] := 0;
  V[2] := Z;
  dep_00705944.FGame.FWorld.FGrid.dep_007D9374(V, Cell);
  Result := 0;
  for DX := -Radius to Radius do
    for DY := -Radius to Radius do
      if (Cell.Y + DX >= 0) and (Cell.Y + DX < dep_00705944.FGame.FWorld.FGrid.FHeight) then
      if (Cell.X + DY >= 0) and (Cell.X + DY < dep_00705944.FGame.FWorld.FGrid.FWidth) then
      begin
        Result := dep_0043A1F4(Result, dep_00705944.FGame.FWorld.FGrid.FCells[Cell.Y + DX][Cell.X + DY].FLevel);
        if WithObjects then
          for K := 0 to dep_00705944.FGame.FWorld.FGrid.FCells[Cell.Y + DX][Cell.X + DY].Count - 1 do
            if dep_00705944.FGame.FWorld.FGrid.FCells[Cell.Y + DX][Cell.X + DY][K] <> nil then
              Result := dep_0043A1F4(Result, TXGridObject(dep_00705944.FGame.FWorld.FGrid.FCells[Cell.Y + DX][Cell.X + DY][K]).FLevel);
      end;
end;

end.
