unit GB007D20A8;
interface
type
TV007D20A8 = class;
TW007D20A8_1 = class;
TW007D20A8_2 = class;
TW007D20A8_3 = class;
TW007D20A8_4 = class;
TV007D20A8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007D20A8_4;
  Pad1: array[0..79] of Byte;
  F5C: Integer;
  Pad2: array[0..11] of Byte;
  F6C: Integer;
  function sub_007D20A8: Integer;
end;
TW007D20A8_1 = class(TObject)
  function dep_00863C3C(P0: Integer): Integer;
end;
TW007D20A8_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007D20A8_1;
end;
TW007D20A8_3 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007D20A8_2;
end;
TW007D20A8_4 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007D20A8_3;
end;
implementation
function TW007D20A8_1.dep_00863C3C(P0: Integer): Integer;
begin Result := 0; end;
function TV007D20A8.sub_007D20A8: Integer;
begin
  if F6C < 0 then begin
F6C := F8.FC8.F28.F10.dep_00863C3C(F5C);
end;
  Result := F6C;
end;
end.
