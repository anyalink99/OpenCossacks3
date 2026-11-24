unit GB004EE908;
interface
type
TV004EE908 = class;
TV004EE908 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..3] of Byte;
  F18: Double;
  F20: Double;
  F28: Integer;
  F2C: Byte;
  constructor Create(A: Integer);
end;
implementation
constructor TV004EE908.Create(A: Integer);
begin
  F4 := A;
  F8 := '';
  FC := 0;
  F10 := 0;
  F18 := 0;
  F20 := 0;
  F28 := 0;
  F2C := 0;
end;
end.
