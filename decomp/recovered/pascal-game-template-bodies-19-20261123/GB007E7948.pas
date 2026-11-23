unit GB007E7948;
interface
type
TV007E7948 = class;
TV007E7948 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  constructor Create;
end;
implementation
constructor TV007E7948.Create;
begin
  F4 := 0;
  F8 := 0;
  FC := '';
end;
end.
