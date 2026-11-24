unit GB007C7D48I0;
interface
type
TV007C7D48 = class;
TW007C7D48_1 = class;
TW007C7D48_2 = class;
TV007C7D48 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007C7D48_1;
  procedure sub_007C7D48(var A: AnsiString);
end;
TW007C7D48_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007C7D48_2;
end;
TW007C7D48_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007C7D48.sub_007C7D48(var A: AnsiString);
begin
  if dep_00846754((FC8), (FC8).F8) then begin
A := FC8.F8.FC;
end else begin
A := '';
end;
end;
end.
