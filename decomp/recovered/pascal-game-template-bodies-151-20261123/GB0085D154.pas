unit GB0085D154;
interface
type
TCell = record A, B, C: Integer; end;
TGrid = array of array of TCell;
PPRowArr = ^TGrid;
TMap = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$50-$C-1] of Byte;
  F50: Boolean;
  function dep_007D94A0: PPRowArr;
  function dep_007D95A0: Integer;
  function dep_007D958C: Integer;
end;
TX = class(TObject)
  F4: TMap;
  procedure dep_0085C838(A, B, C, D: Integer);
  procedure dep_0085D120(X, Y: Integer; var A, B, C, D: Integer);
  procedure sub_0085D154(X, Y: Integer; D: Integer; var OX, OY: Integer);
end;
function dep_004A6E54(V, A, B: Integer): Integer;
function dep_0050FBA0(V, A, B: Integer): Boolean;
implementation
function dep_004A6E54(V, A, B: Integer): Integer; begin Result := 0; end;
function dep_0050FBA0(V, A, B: Integer): Boolean; begin Result := False; end;
function TMap.dep_007D94A0: PPRowArr; begin Result := nil; end;
function TMap.dep_007D95A0: Integer; begin Result := 0; end;
function TMap.dep_007D958C: Integer; begin Result := 0; end;
procedure TX.dep_0085C838(A, B, C, D: Integer); begin end;
procedure TX.dep_0085D120(X, Y: Integer; var A, B, C, D: Integer); begin end;
procedure TX.sub_0085D154(X, Y: Integer; D: Integer; var OX, OY: Integer);
label L1, L2;
var
  W, H, W1, H1, K, MinX, MinY, MaxX, MaxY: Integer;
  Grid: record P: PPRowArr; end;
  I, J: Integer;
begin
  if False then goto L2;
  if F4.F50 then
  begin
  L2:
    dep_0085C838(0, 0, TX(Self).F4.F8, F4.F4);
    F4.F50 := False;
  end;
  OX := -1;
  OY := -1;
  MinX := $7FFFFFFF;
  MinY := $7FFFFFFF;
  MaxX := -$7FFFFFFF;
  MaxY := -$7FFFFFFF;
  Grid.P := F4.dep_007D94A0;
  if False then goto L1;
  L1:
  W := F4.dep_007D95A0;
  H := F4.dep_007D958C;
  W1 := W - 1;
  H1 := H - 1;
  X := dep_004A6E54(X, 0, W);
  Y := dep_004A6E54(Y, 0, H);
  if Grid.P^[X][Y].B = $7FFF then
  begin
    OX := X;
    OY := Y;
  end
  else
  begin
  Grid.P^[X][Y].B := 1;
  dep_0085D120(X, Y, MinX, MinY, MaxX, MaxY);
  K := 1;
  while K < D do
  begin
    for I := X - D to X + D do
      for J := Y - D to Y + D do
        if dep_0050FBA0(I, 0, W) and dep_0050FBA0(J, 0, H) and (Grid.P^[I][J].B = K) then
        begin
          if dep_0050FBA0(I + 1, 0, W1) and dep_0050FBA0(J, 0, H1) then
            if Grid.P^[I + 1][J].B = $7FFF then
            begin
              OX := I + 1;
              OY := J;
              dep_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if Grid.P^[I + 1][J].B = -2 then
            begin
              Grid.P^[I + 1][J].B := K + 1;
              dep_0085D120(I + 1, J, MinX, MinY, MaxX, MaxY);
            end;
          if dep_0050FBA0(I - 1, 0, W1) and dep_0050FBA0(J, 0, H1) then
            if Grid.P^[I - 1][J].B = $7FFF then
            begin
              OX := I - 1;
              OY := J;
              dep_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if Grid.P^[I - 1][J].B = -2 then
            begin
              Grid.P^[I - 1][J].B := K + 1;
              dep_0085D120(I - 1, J, MinX, MinY, MaxX, MaxY);
            end;
          if dep_0050FBA0(I, 0, W1) and dep_0050FBA0(J - 1, 0, H1) then
            if Grid.P^[I][J - 1].B = $7FFF then
            begin
              OX := I;
              OY := J - 1;
              dep_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if Grid.P^[I][J - 1].B = -2 then
            begin
              Grid.P^[I][J - 1].B := K + 1;
              dep_0085D120(I, J - 1, MinX, MinY, MaxX, MaxY);
            end;
          if dep_0050FBA0(I, 0, W1) and dep_0050FBA0(J + 1, 0, H1) then
            if Grid.P^[I][J + 1].B = $7FFF then
            begin
              OX := I;
              OY := J + 1;
              dep_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if Grid.P^[I][J + 1].B = -2 then
            begin
              Grid.P^[I][J + 1].B := K + 1;
              dep_0085D120(I, J + 1, MinX, MinY, MaxX, MaxY);
            end;
        end;
    Inc(K);
  end;
  dep_0085C838(MinX, MinY, MaxX, MaxY);
  end;
end;
end.
