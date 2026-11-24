unit GB007CD094I0;
interface
type
TV007CD094 = class;
TW007CD094_1 = class;
TW007CD094_2 = class;
TV007CD094 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CD094_1;
  procedure sub_007CD094(var A: AnsiString);
end;
TW007CD094_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CD094_2;
end;
TW007CD094_2 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: AnsiString;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007CD094.sub_007CD094(var A: AnsiString);
begin
  if dep_00846754((FC8), (FC8).F1C) then begin
A := FC8.F1C.F48;
end else begin
A := '';
end;
end;
end.
