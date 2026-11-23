unit GB007CD140;
interface
type
TV007CD140 = class;
TW007CD140_1 = class;
TW007CD140_2 = class;
TV007CD140 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CD140_1;
  procedure sub_007CD140(A: Byte);
end;
TW007CD140_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CD140_2;
end;
TW007CD140_2 = class(TObject)
  Pad0: array[0..129] of Byte;
  F86: Byte;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007CD140.sub_007CD140(A: Byte);
var L0: TW007CD140_1;
begin
  L0 := FC8;
  if not dep_00846754(L0, L0.F1C) then Exit;
  FC8.F1C.F86 := A;
end;
end.
