unit GB007CD060;
interface
type
TV007CD060 = class;
TW007CD060_1 = class;
TW007CD060_2 = class;
TV007CD060 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CD060_1;
  function sub_007CD060: Boolean;
end;
TW007CD060_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CD060_2;
end;
TW007CD060_2 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Byte;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
function TV007CD060.sub_007CD060: Boolean;
var L0: TW007CD060_1;
begin
  L0 := FC8;
  if (not dep_00846754(L0, L0.F1C)) or (FC8.F1C.F44 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
