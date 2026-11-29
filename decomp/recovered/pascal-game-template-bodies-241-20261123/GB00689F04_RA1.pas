unit GB00689F04_RA1;
//VA 00689F04
//SYM sub_00689F04
//NOTE hand-written Pascal: script helper (stdcall) setting the level of the grid cells within a square or circle of the given radius around a world position, then refreshing that rectangle

interface

uses Types;

type
  TAffineVector = array[0..2] of Single;

  TXGridCell = class(TObject)
  end;

  TXGrid = class(TObject)
  private
    FWidth: Integer;
    FHeight: Integer;
    FCells: array of array of TXGridCell;
  public
    procedure dep_007D77BC(Row, Col, Level: Integer);
    procedure dep_007D9374(const V: TAffineVector; var Cell: TPoint);
    procedure dep_007D95B4(Left, Right, Top, Bottom: Integer);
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
procedure sub_00689F04(X, Z: Single; Level: Integer; Radius: Single; Circle: Boolean); stdcall;

implementation

procedure TXGrid.dep_007D77BC(Row, Col, Level: Integer);
begin
end;

procedure TXGrid.dep_007D9374(const V: TAffineVector; var Cell: TPoint);
begin
end;

procedure TXGrid.dep_007D95B4(Left, Right, Top, Bottom: Integer);
begin
end;

function dep_00705944: TXDMScript;
begin
  Result := nil;
end;

procedure sub_00689F04(X, Z: Single; Level: Integer; Radius: Single; Circle: Boolean); stdcall;
var
  V: TAffineVector;
  Cell: TPoint;
  R, DX, DY: Integer;
begin
  V[0] := X;
  V[1] := 0;
  V[2] := Z;
  dep_00705944.FGame.FWorld.FGrid.dep_007D9374(V, Cell);
  R := Round(Radius);
  if Circle then
  begin
    for DX := -R to R do
      for DY := -R to R do
        if (Cell.Y + DX >= 0) and (Cell.Y + DX < dep_00705944.FGame.FWorld.FGrid.FHeight) then
        if (Cell.X + DY >= 0) and (Cell.X + DY < dep_00705944.FGame.FWorld.FGrid.FWidth) then
        if DX * DX + DY * DY < Radius * Radius then
          dep_00705944.FGame.FWorld.FGrid.dep_007D77BC(Cell.Y + DX, Cell.X + DY, Level);
  end
  else
    for DX := -R to R do
      for DY := -R to R do
        if (Cell.Y + DX >= 0) and (Cell.Y + DX < dep_00705944.FGame.FWorld.FGrid.FHeight) then
        if (Cell.X + DY >= 0) and (Cell.X + DY < dep_00705944.FGame.FWorld.FGrid.FWidth) then
          dep_00705944.FGame.FWorld.FGrid.dep_007D77BC(Cell.Y + DX, Cell.X + DY, Level);
  dep_00705944.FGame.FWorld.FGrid.dep_007D95B4(Cell.X - R, Cell.X + R, Cell.Y - R, Cell.Y + R);
end;

end.
