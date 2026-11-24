unit GB008647A4;
interface
type
TV008647A4 = class;
TP008647A4 = class(TObject) constructor Create; end;
TV008647A4 = class(TP008647A4)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  Pad0: array[0..0] of Byte;
  F11: Byte;
  F12: Byte;
  Pad1: array[0..0] of Byte;
  F14: AnsiString;
  Pad2: array[0..3] of Byte;
  F1C: Integer;
  constructor Create;
end;
const dep_00864824: Byte = 0;
implementation
constructor TP008647A4.Create;
begin end;
constructor TV008647A4.Create;
begin
  inherited Create;
  F4 := 0;
  F8 := 'NewState';
  FC := '';
  F11 := 0;
  F12 := dep_00864824;
  F14 := '';
  F1C := -1;
end;
end.
