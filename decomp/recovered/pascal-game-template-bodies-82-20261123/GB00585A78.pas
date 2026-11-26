unit GB00585A78;
interface
type
TD00404544 = class(TObject)
  constructor dep_00404544;
end;
TD00404544C = class of TD00404544;
TX = class(TObject)
  F4: Integer;
  F8: array[0..23] of TD00404544;
  constructor Create;
end;
var dep_005844E4: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
constructor TX.Create;
var I: Integer;
begin
  for I := 0 to 23 do
    F8[I] := dep_005844E4.dep_00404544;
end;
end.
