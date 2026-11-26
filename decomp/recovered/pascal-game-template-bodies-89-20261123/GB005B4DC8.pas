unit GB005B4DC8;
interface
type
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  F20 := 200002;
end;
end.
