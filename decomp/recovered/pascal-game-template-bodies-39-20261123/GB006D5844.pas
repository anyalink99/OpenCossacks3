unit GB006D5844;
interface
type
TV006D5844 = class;
TV006D5844 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..6] of Byte;
  F18: Integer;
  function sub_006D5844: Boolean;
end;
implementation
function TV006D5844.sub_006D5844: Boolean;
begin
  if (F10 = 0) or (F18 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
