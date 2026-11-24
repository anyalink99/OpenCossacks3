unit GB007891DC;
interface
type
TV007891DC = class;
TW007891DC_1 = class;
TW007891DC_2 = class;
TV007891DC = class(TObject)
  Pad0: array[0..271] of Byte;
  F114: TW007891DC_1;
  function sub_007891DC: Byte;
end;
TW007891DC_1 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TW007891DC_2;
end;
TW007891DC_2 = class(TObject)
  Pad0: array[0..331] of Byte;
  F150: Byte;
end;
implementation
function TV007891DC.sub_007891DC: Byte;
begin
  if F114 <> nil then begin
Result := F114.FCC.F150;
Exit;
end;
  Result := 0;
end;
end.
