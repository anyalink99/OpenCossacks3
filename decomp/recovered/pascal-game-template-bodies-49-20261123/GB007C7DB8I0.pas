unit GB007C7DB8I0;
interface
type
TV007C7DB8 = class;
TW007C7DB8_1 = class;
TW007C7DB8_2 = class;
TV007C7DB8 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007C7DB8_1;
  procedure sub_007C7DB8(var A: AnsiString);
end;
TW007C7DB8_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007C7DB8_2;
end;
TW007C7DB8_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007C7DB8.sub_007C7DB8(var A: AnsiString);
begin
  if dep_00846754((FC8), (FC8).F8) then begin
A := FC8.F8.F14;
end else begin
A := '';
end;
end;
end.
