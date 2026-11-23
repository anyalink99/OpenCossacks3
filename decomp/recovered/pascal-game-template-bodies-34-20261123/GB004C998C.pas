unit GB004C998C;
interface
type
TV004C998C = class;
TW004C998C_1 = class;
TV004C998C = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW004C998C_1;
  Pad1: array[0..15] of Byte;
  F54: Byte;
  function sub_004C998C: Boolean;
end;
TW004C998C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV004C998C.sub_004C998C: Boolean;
begin
  if (F40 = nil) or (F40.F8 = 0) or ((F54 and 8) <> 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
