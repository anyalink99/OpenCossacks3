// symbol=GB0085F740.sub_0085F740 keep=@Outer
unit GB0085F740;
interface
type
  TPt = record X, Y: Integer; end;
  TPtArr = array[0..65535] of TPt;
  PPtArr = ^TPtArr;
  TObj = class(TObject)
    Pad0: array[0..$34-4-1] of Byte;
    F34: PPtArr;
  end;
procedure Outer;
implementation
procedure Outer;
var O: TObj;
  function sub_0085F740(A, B: Integer): Byte;
  var X1, Y1, X2, Y2: Integer;
  begin
    X1 := O.F34^[A].X;
    Y1 := O.F34^[A].Y;
    X2 := O.F34^[B].X;
    Y2 := O.F34^[B].Y;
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
  sub_0085F740(0, 0);
end;
end.
