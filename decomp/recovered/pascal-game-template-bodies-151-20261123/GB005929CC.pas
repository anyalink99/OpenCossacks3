unit GB005929CC;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Boolean;
  constructor Create(A: Integer);
end;
implementation
constructor TX.Create(A: Integer);
begin
  F4 := A;
  FC := 0;
  F10 := 0;
  F14 := -1;
  F18 := -1;
  F1C := True;
end;
end.
