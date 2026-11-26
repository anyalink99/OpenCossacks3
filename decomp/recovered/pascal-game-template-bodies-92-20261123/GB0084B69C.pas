//84B69C 118 @Outer
unit GB0084B69C;
interface
type
TL = class
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
procedure Outer;
implementation
function TL.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
procedure Outer;
var L: TL;
  function sub_0084B69C(X, Y: Integer): Boolean;
  begin
    Result := L.dep_0084A7D8(X, Y);
    if not Result then Result :=
      ((L.dep_0084A7D8(X + 1, Y) or L.dep_0084A7D8(X - 1, Y)) and
       (L.dep_0084A7D8(X, Y + 1) or L.dep_0084A7D8(X, Y - 1)));
  end;
begin
  L := nil;
  sub_0084B69C(0, 0);
end;
end.
