unit GB00859958;
interface
type
TSet = set of 0..15;
TD004C05A4 = class(TObject) constructor dep_004C05A4; end; TD004C05A4C = class of TD004C05A4;
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
TD004AA4E4 = class(TObject) constructor dep_004AA4E4; end; TD004AA4E4C = class of TD004AA4E4;
TV00859958 = class(TObject)
  F4: TD004C05A4;
  F8: AnsiString;
  FC: AnsiString;
  F10: TSet;
  F14: TD0089DD0C;
  F18: TD004AA4E4;
  F1C: Boolean;
  F1D: Boolean;
  Pad0: array[0..$28-$1E-1] of Byte;
  F28: Boolean;
  F29: Boolean;
  F2C: Integer;
  F30: Boolean;
  F31: Boolean;
  F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C: Integer;
  constructor Create;
end;
var dep_004BF6B4: TD004C05A4C; dep_0089D1DC: TD0089DD0CC; dep_004A8D5C: TD004AA4E4C;
implementation
constructor TD004C05A4.dep_004C05A4; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004AA4E4.dep_004AA4E4; begin end;
constructor TV00859958.Create;
begin
  F4 := dep_004BF6B4.dep_004C05A4;
  F8 := '';
  FC := '';
  F10 := [];
  F14 := dep_0089D1DC.dep_0089DD0C;
  F18 := dep_004A8D5C.dep_004AA4E4;
  F1C := False;
  F1D := False;
  F31 := False;
  F28 := False;
  F29 := False;
  F2C := 0;
  F30 := False;
  F34 := -1; F38 := -1; F3C := -1; F40 := -1; F44 := -1; F48 := -1;
  F4C := -1; F50 := -1; F54 := -1; F58 := -1; F5C := -1;
end;
end.
