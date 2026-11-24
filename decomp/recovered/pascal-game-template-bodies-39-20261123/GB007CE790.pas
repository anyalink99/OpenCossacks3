unit GB007CE790;
interface
type
TV007CE790 = class;
TW007CE790_1 = class;
TV007CE790 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007CE790_1;
  Pad1: array[0..3] of Byte;
  FA0: Byte;
  function sub_007CE790: Boolean;
end;
TW007CE790_1 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
end;
implementation
function TV007CE790.sub_007CE790: Boolean;
begin
  if (FA0 = 0) or (F98.F58 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
