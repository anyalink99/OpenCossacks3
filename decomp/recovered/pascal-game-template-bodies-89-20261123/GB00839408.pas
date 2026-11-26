unit GB00839408;
//SYM TX.Create
interface
type
TX = class(TObject)
  F4: Integer;
  constructor Create(A: Integer);
end;
implementation
constructor TX.Create(A: Integer);
begin
  F4 := A;
end;
end.
