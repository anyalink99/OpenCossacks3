unit GB00894334;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TV00894334 = class(TObject)
  F4: AnsiString;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Int64;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Boolean;
  F38: AnsiString;
  F3C: AnsiString;
  F40: AnsiString;
  F44: TD00404544;
  F48: AnsiString;
  F4C: Integer;
  F50: Integer;
  F54: AnsiString;
  F58: Integer;
  F5C: Boolean;
  constructor Create(S: AnsiString; A, B: Integer);
end;
function dep_00892598(const S: AnsiString): AnsiString;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
function dep_00892598(const S: AnsiString): AnsiString; begin Result := ''; end;
constructor TV00894334.Create(S: AnsiString; A, B: Integer);
begin
  F4 := 'Version 1.0';
  F8 := B;
  FC := A;
  F10 := 0;
  F14 := 0;
  F18 := S;
  F1C := '';
  F20 := 0;
  F28 := 0;
  F2C := 0;
  F30 := 2;
  F34 := False;
  F38 := dep_00892598(S);
  F3C := 'Description...';
  F40 := '';
  F44 := dep_004229D8.dep_00404544;
  F48 := '';
  F4C := 0;
  F50 := 0;
  F54 := '';
  F58 := 0;
  F5C := False;
end;
end.
