unit GB007CD02C;
interface
type
TV007CD02C = class;
TW007CD02C_1 = class;
TW007CD02C_2 = class;
TV007CD02C = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CD02C_1;
  function sub_007CD02C: Boolean;
end;
TW007CD02C_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CD02C_2;
end;
TW007CD02C_2 = class(TObject)
  Pad0: array[0..127] of Byte;
  F84: Byte;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
function TV007CD02C.sub_007CD02C: Boolean;
var L0: TW007CD02C_1;
begin
  L0 := FC8;
  if (not dep_00846754(L0, L0.F1C)) or (FC8.F1C.F84 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
