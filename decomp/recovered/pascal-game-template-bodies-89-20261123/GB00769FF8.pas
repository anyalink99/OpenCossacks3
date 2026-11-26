unit GB00769FF8;
interface
type
TX = class(TObject)
  F4, F8: Single;
  FC: Integer;
  F10: Integer;
  constructor Create(A: Integer);
end;
implementation
constructor TX.Create(A: Integer);
begin
  F4 := 0;
  F8 := 0;
  FC := 1;
  F10 := A;
end;
end.
