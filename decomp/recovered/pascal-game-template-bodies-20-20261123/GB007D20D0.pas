unit GB007D20D0;
interface
type
TV007D20D0 = class;
TW007D20D0_1 = class;
TW007D20D0_2 = class;
TW007D20D0_3 = class;
TW007D20D0_4 = class;
TV007D20D0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007D20D0_4;
  Pad1: array[0..99] of Byte;
  F70: Integer;
  F74: Integer;
  function sub_007D20D0: Integer;
end;
TW007D20D0_1 = class(TObject)
  function dep_00863C3C(P0: Integer): Integer;
end;
TW007D20D0_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007D20D0_1;
end;
TW007D20D0_3 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007D20D0_2;
end;
TW007D20D0_4 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007D20D0_3;
end;
implementation
function TW007D20D0_1.dep_00863C3C(P0: Integer): Integer;
begin Result := 0; end;
function TV007D20D0.sub_007D20D0: Integer;
begin
  if F70 < 0 then begin
F70 := F8.FC8.F28.F10.dep_00863C3C(F74);
end;
  Result := F70;
end;
end.
