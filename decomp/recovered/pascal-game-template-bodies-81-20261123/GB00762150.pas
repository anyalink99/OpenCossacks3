unit GB00762150;
interface
type
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TD0089DD0C;
  F44: TD0089DD0C;
  Pad1: array[0..3] of Byte;
  F4C: Integer;
  Pad2: array[0..$60-$50-1] of Byte;
  F60: Integer;
  procedure dep_007622C4(A, B: Integer);
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TX.dep_007622C4(A, B: Integer); begin end;
constructor TX.Create;
begin
  F4C := 1;
  F40 := dep_0089D1DC.dep_0089DD0C;
  F40.F18 := False;
  F44 := dep_0089D1DC.dep_0089DD0C;
  F44.F18 := False;
  F60 := 1000;
  dep_007622C4(32, 32);
end;
end.
