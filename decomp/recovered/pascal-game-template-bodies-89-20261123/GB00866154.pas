unit GB00866154;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Single;
  FC: Single;
  constructor Create(A: Integer);
end;
implementation
constructor TX.Create(A: Integer);
begin
  F4 := A;
  F8 := 0;
  FC := 0;
end;
end.
