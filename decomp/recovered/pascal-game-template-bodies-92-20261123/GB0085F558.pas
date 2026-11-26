//85F558 189 @Outer
unit GB0085F558;
interface
type
TPt = packed record
  X, Y: Integer;
end;
TL = class
  Pad: array[0..$1B] of Byte;
  F20: array of TPt;
end;
procedure Outer;
implementation
procedure Outer;
var L: TL;
  function sub_0085F558(A, B: Integer): Byte;
  var X1, Y1, X2, Y2: Integer;
  begin
    X1 := L.F20[A].X;
    Y1 := L.F20[A].Y;
    X2 := L.F20[B].X;
    Y2 := L.F20[B].Y;
    if (X1 = X2) and (Y2 = Y1 - 1) then Result := 0
    else if (X2 = X1 + 1) and (Y2 = Y1 - 1) then Result := 1
    else if (X2 = X1 + 1) and (Y1 = Y2) then Result := 2
    else if (X2 = X1 + 1) and (Y2 = Y1 + 1) then Result := 3
    else if (X1 = X2) and (Y2 = Y1 + 1) then Result := 4
    else if (X2 = X1 - 1) and (Y2 = Y1 + 1) then Result := 5
    else if (X2 = X1 - 1) and (Y1 = Y2) then Result := 6
    else if (X2 = X1 - 1) and (Y2 = Y1 - 1) then Result := 7
    else Result := 8;
  end;
begin
  L := nil;
  sub_0085F558(0, 0);
end;
end.
