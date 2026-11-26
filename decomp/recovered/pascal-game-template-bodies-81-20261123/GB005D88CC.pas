unit GB005D88CC;
//sym TX.Create
interface
type
TF = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TF) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: TF;
  F8: Integer;
  FC: TObject;
  F10: Boolean;
  procedure dep_005D89C4;
  constructor Create(A: TObject; N: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TX.dep_005D89C4; begin end;
constructor TX.Create(A: TObject; N: Integer);
begin
  F8 := N;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
  FC := A;
  F10 := True;
  dep_005D89C4;
end;
end.
