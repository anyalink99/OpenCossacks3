unit GB007CFEA4;
interface
type
TV007CFEA4 = class;
TW007CFEA4_1 = class;
TV007CFEA4 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007CFEA4_1;
  Pad1: array[0..3] of Byte;
  FA0: Boolean;
  function sub_007CFEA4: Integer;
end;
TW007CFEA4_1 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: Integer;
end;
implementation
function TV007CFEA4.sub_007CFEA4: Integer;
begin
  if FA0 then begin
Result := F98.F78;
Exit;
end;
  Result := 0;
end;
end.
