unit GB007A2934;
interface
type
TV007A2934 = class;
TV007A2934 = class(TObject)
  F4: Byte;
  Pad0: array[0..2] of Byte;
  F8: Double;
  F10: Integer;
  F14: AnsiString;
  constructor Create(A: Integer);
end;
implementation
constructor TV007A2934.Create(A: Integer);
begin
  F8 := 0;
  F10 := A;
  F14 := '';
  F4 := 1;
end;
end.
