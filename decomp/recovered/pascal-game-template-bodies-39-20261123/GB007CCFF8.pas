unit GB007CCFF8;
interface
type
TV007CCFF8 = class;
TW007CCFF8_1 = class;
TW007CCFF8_2 = class;
TV007CCFF8 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CCFF8_1;
  function sub_007CCFF8: Boolean;
end;
TW007CCFF8_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CCFF8_2;
end;
TW007CCFF8_2 = class(TObject)
  Pad0: array[0..8] of Byte;
  FD: Byte;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
function TV007CCFF8.sub_007CCFF8: Boolean;
var L0: TW007CCFF8_1;
begin
  L0 := FC8;
  if (not dep_00846754(L0, L0.F1C)) or (FC8.F1C.FD = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
