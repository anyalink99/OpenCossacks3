//84C5A4 152 @Outer
unit GB0084C5A4;
interface
type
TElem = packed record
  F0, F4: Integer;
  F8: array of array of array of Integer;
end;
PElem = ^TElem;
TB = class
  Pad: array[0..$63] of Byte;
  F68: array of TElem;
end;
TL = class
  F4: TB;
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
procedure Outer;
implementation
function TL.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
procedure Outer;
var Pad: array[0..6] of Integer; PadA: Integer absolute Pad; L: TL; K: Integer;
  function sub_0084C5A4(A, B, C: Integer): Boolean;
  var P: PElem;
  begin
    if A = 0 then
      Result := not L.dep_0084A7D8(B, C)
    else
    begin
      P := @L.F4.F68[K];
      if (C >= 0) and (C <= High(P.F8[A - 1])) and (B >= 0) and (B <= High(P.F8[A - 1][C])) then
        Result := P.F8[A - 1][C][B] = 1 shl (A * 2)
      else
        Result := True;
    end;
  end;
begin
  PadA := 0; L := nil; K := 0;
  sub_0084C5A4(0, 0, 0);
  sub_0084C5A4(0, 0, 0);
end;
end.
