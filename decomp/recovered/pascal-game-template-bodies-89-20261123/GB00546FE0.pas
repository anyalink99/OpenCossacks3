unit GB00546FE0;
interface
type
TX = class(TObject)
  F4, F8, FC, F10: Single;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  F4 := 0; F8 := 0; FC := 0; F10 := 0;
end;
end.
