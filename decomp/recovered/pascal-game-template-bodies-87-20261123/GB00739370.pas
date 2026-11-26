unit GB00739370;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..$1C-$15-1] of Byte;
  F1C: Single;
  procedure dep_0073988C(A, B: Integer; C: Byte; D: Single);
  procedure sub_00739370(Value: Integer);
end;
implementation
procedure TX.dep_0073988C(A, B: Integer; C: Byte; D: Single); begin end;
procedure TX.sub_00739370(Value: Integer);
begin
  F8 := Value;
  dep_0073988C(F8, FC, F14, F1C);
end;
end.
