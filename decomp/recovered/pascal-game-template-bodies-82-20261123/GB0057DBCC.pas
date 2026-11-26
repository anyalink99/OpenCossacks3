unit GB0057DBCC;
interface
type
TR16 = record A, B, C, D: Integer; end;
PR16 = ^TR16;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: TR16;
  procedure sub_0057DBCC;
end;
var dep_008FCE14: PR16;
implementation
procedure TX.sub_0057DBCC;
begin
  F8 := '';
  F20 := 0;
  FC := 0;
  F10 := 0;
  F18 := 0;
  F14 := 0;
  F24 := dep_008FCE14^;
  F1C := 0;
end;
end.
