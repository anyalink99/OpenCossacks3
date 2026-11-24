unit GB00852284;
interface
type
TV00852284 = class;
TV00852284 = class(TObject)
  F4: Byte;
  function sub_00852284: Boolean;
end;
implementation
function TV00852284.sub_00852284: Boolean;
begin
  if (F4 = 0) or (F4 = 1) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
