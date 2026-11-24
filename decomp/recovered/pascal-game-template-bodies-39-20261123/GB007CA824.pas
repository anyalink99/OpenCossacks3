unit GB007CA824;
interface
type
TV007CA824 = class;
TW007CA824_1 = class;
TV007CA824 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TW007CA824_1;
  Pad1: array[0..225] of Byte;
  F1B2: Word;
  function sub_007CA824: Boolean;
end;
TW007CA824_1 = class(TObject)
  Pad0: array[0..151] of Byte;
  F9C: Byte;
end;
implementation
function TV007CA824.sub_007CA824: Boolean;
begin
  if (F1B2 = 0) or (FCC.F9C <> 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
