unit GB005881F8;
//sym TX.Create
interface
type
TD00585A78 = class(TObject) constructor dep_00585A78; end;
TD00585A78C = class of TD00585A78;
TD005858FC = class(TObject) constructor dep_005858FC; end;
TD005858FCC = class of TD005858FC;
TX = class(TObject)
  F4: array[0..11] of TObject;
  F34: Integer;
  F38: TObject;
  F3C: Integer;
  F40: Integer;
  constructor Create;
end;
var dep_0058462C: TD00585A78C; dep_00584584: TD005858FCC;
implementation
constructor TD00585A78.dep_00585A78; begin end;
constructor TD005858FC.dep_005858FC; begin end;
constructor TX.Create;
var I: Integer;
begin
  for I := 0 to 11 do
    F4[I] := dep_0058462C.dep_00585A78;
  F38 := dep_00584584.dep_005858FC;
  F40 := -1;
  F3C := 0;
end;
end.
