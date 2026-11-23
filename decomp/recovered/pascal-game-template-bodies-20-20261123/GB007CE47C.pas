unit GB007CE47C;
interface
type
TV007CE47C = class;
TW007CE47C_1 = class;
TW007CE47C_2 = class;
TW007CE47C_3 = class;
TW007CE47C_4 = class;
TV007CE47C = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CE47C_1;
  Pad1: array[0..151] of Byte;
  F164: Integer;
  function sub_007CE47C: Integer;
end;
TW007CE47C_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007CE47C_2;
  Pad1: array[0..7] of Byte;
  F28: TW007CE47C_4;
end;
TW007CE47C_2 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
end;
TW007CE47C_3 = class(TObject)
  function dep_00863C3C(P0: Integer): Integer;
end;
TW007CE47C_4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007CE47C_3;
end;
implementation
function TW007CE47C_3.dep_00863C3C(P0: Integer): Integer;
begin Result := 0; end;
function TV007CE47C.sub_007CE47C: Integer;
var L0: TW007CE47C_1;
begin
  if F164 < 0 then begin
L0 := FC8;
F164 := L0.F28.F10.dep_00863C3C(L0.F1C.F38);
end;
  Result := F164;
end;
end.
