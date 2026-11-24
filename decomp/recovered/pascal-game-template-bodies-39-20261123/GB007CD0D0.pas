unit GB007CD0D0;
interface
type
TV007CD0D0 = class;
TW007CD0D0_1 = class;
TW007CD0D0_2 = class;
TV007CD0D0 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CD0D0_1;
  function sub_007CD0D0: Boolean;
end;
TW007CD0D0_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CD0D0_2;
end;
TW007CD0D0_2 = class(TObject)
  Pad0: array[0..129] of Byte;
  F86: Byte;
end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
function TV007CD0D0.sub_007CD0D0: Boolean;
var L0: TW007CD0D0_1;
begin
  L0 := FC8;
  if (not dep_00846754(L0, L0.F1C)) or (FC8.F1C.F86 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
