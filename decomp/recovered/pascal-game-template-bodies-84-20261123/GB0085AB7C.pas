unit GB0085AB7C;
interface
type
TX = class(TObject)
  Pad: array[4..$80] of Byte;
  F81: Byte;
  Pad2: array[$82..$83] of Byte;
  F84: Integer;
  procedure sub_0085AB7C(A: Byte);
end;
implementation
procedure TX.sub_0085AB7C(A: Byte);
begin
  F81 := A;
  if F81 <> 6 then
  case F81 of
    0: F84 := -3;
    1: F84 := -1;
    2: F84 := -7;
    3: F84 := -4;
    4: F84 := -5;
    5: F84 := -6;
  end;
end;
end.
