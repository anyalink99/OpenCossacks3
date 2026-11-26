//7B5CE0 148 @Outer
unit GB007B5CE0;
interface
type
TM = class
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
TL = class
  Pad: array[0..$107] of Byte;
  F10C: TM;
end;
procedure Outer;
implementation
function TM.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
procedure Outer;
var L: TL;
  function sub_007B5CE0(X, Y: Integer): Boolean;
  begin
    Result := L.F10C.dep_0084A7D8(X, Y);
    if not Result then Result :=
      ((L.F10C.dep_0084A7D8(X + 1, Y) or L.F10C.dep_0084A7D8(X - 1, Y)) and
       (L.F10C.dep_0084A7D8(X, Y + 1) or L.F10C.dep_0084A7D8(X, Y - 1)));
  end;
begin
  L := nil;
  sub_007B5CE0(0, 0);
end;
end.
