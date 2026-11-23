unit GB007CD170;
interface
type
TV007CD170 = class;
TW007CD170_1 = class;
TW007CD170_2 = class;
TV007CD170 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CD170_1;
  procedure sub_007CD170(A: Integer; B: Integer; S0: Integer);
end;
TW007CD170_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CD170_2;
end;
TW007CD170_2 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: Integer;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007CD170.sub_007CD170(A: Integer; B: Integer; S0: Integer);
var L0: TW007CD170_1;
begin
  L0 := FC8;
  if not dep_00846754(L0, L0.F1C) then Exit;
  FC8.F1C.F88 := S0;
end;
end.
