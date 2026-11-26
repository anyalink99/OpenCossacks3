unit GB0088E3F8;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$8C-$C-1] of Byte;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  F9C: Integer;
  constructor Create(A: Integer);
end;
implementation
constructor TX.Create(A: Integer);
begin
  F4 := A;
  F94 := 0;
  F90 := 0;
  F8 := 0;
  F8C := 0;
  F98 := 0;
  F9C := 0;
end;
end.
