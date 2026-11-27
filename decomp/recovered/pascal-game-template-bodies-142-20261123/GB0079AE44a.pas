unit GB0079AE44a;
interface
type
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  F0C: array of Integer;
  F10: Integer;
  F14: Byte;
  F15: Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Byte;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  procedure M(S: TX);
end;
implementation
procedure TX.M(S: TX);
begin
  F0C := S.F0C;
  F14 := S.F14;
  F15 := S.F15;
  F18 := S.F18;
  F1C := S.F1C;
  F20 := S.F20;
  F24 := S.F24;
  F28 := S.F28;
  F2C := S.F2C;
  F30 := S.F30;
  F34 := S.F34;
  F38 := S.F38;
  F3C := S.F3C;
end;
end.
