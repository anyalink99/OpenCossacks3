//7215B0 59 @Outer
unit GB007215B0;
interface
type
TB = class
  Pad: array[0..$17] of Byte;
  F1C: Integer;
end;
TL = class
  F4: TB;
end;
procedure Outer;
implementation
procedure Outer;
var L: TL;
  function sub_007215B0(A, B: Integer): Boolean;
  begin
    Result := (A >= L.F4.F1C) and (A < L.F4.F1C * 2) and (B >= L.F4.F1C) and (B < L.F4.F1C * 2);
  end;
begin
  L := nil;
  sub_007215B0(0, 0);
end;
end.
