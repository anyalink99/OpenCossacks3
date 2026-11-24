unit GB007C7DF4I0;
interface
type
TV007C7DF4 = class;
TW007C7DF4_1 = class;
TW007C7DF4_2 = class;
TV007C7DF4 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007C7DF4_1;
  procedure sub_007C7DF4(var A: AnsiString);
end;
TW007C7DF4_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007C7DF4_2;
end;
TW007C7DF4_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007C7DF4.sub_007C7DF4(var A: AnsiString);
begin
  if dep_00846754((FC8), (FC8).F8) then begin
A := FC8.F8.F10;
end else begin
A := '';
end;
end;
end.
