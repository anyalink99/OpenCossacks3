unit GB0072A700;
interface
type
TV0072A700 = class;
TP0072A700 = class(TObject) constructor Create; end;
TV0072A700 = class(TP0072A700)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  constructor Create;
end;
implementation
constructor TP0072A700.Create;
begin end;
constructor TV0072A700.Create;
begin
  inherited Create;
  FC := '';
  F10 := '';
  F14 := '';
  F18 := '';
  F1C := '';
  F20 := 0;
  F24 := 0;
  F28 := 0;
  F2C := 0;
end;
end.
