unit GB00517364;
//SYM TX.Create
interface
type
TV = class(TObject) procedure V0; virtual; end;
TX = class(TV)
  F4: AnsiString;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..7] of Byte;
  F18: TV;
  F1C: TV;
  F20: TV;
  constructor Create;
end;
implementation
procedure TV.V0; begin end;
constructor TX.Create;
var I: Integer;
begin
  F4 := '';
  I := 1;
  F8 := I;
  FC := I;
  V0;
  F18.V0;
  F1C.V0;
  F20.V0;
end;
end.
