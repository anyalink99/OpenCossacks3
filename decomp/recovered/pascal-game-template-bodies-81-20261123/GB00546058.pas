unit GB00546058;
interface
type
TD00545F74 = class(TObject) constructor dep_00545F74; end;
TD00545F74C = class of TD00545F74;
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: TD00545F74;
  F8: TD00545F74;
  FC: TD0089DD0C;
  constructor Create;
end;
var dep_00545AB0: TD00545F74C; dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD00545F74.dep_00545F74; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.Create;
begin
  F4 := dep_00545AB0.dep_00545F74;
  F8 := dep_00545AB0.dep_00545F74;
  FC := dep_0089D1DC.dep_0089DD0C;
  FC.F18 := False;
end;
end.
